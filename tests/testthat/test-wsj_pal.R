test_that("theme_wsj() returns a theme object", {
  expect_s3_class(theme_wsj(), "theme")
})

test_that("wsj_pal() returns a palette function with max_n", {
  p <- wsj_pal()
  expect_type(p, "closure")
  expect_type(attr(p, "max_n"), "integer")
  expect_hexcolor(p(3))
  # Measured on the 2010-2014 corpus, in the order of charts with three or more
  # lines: red, steel, green, black, gold, orange.
  expect_equal(p(6), c("#c72e29", "#5d8ca8", "#65a479", "#000000", "#be9c2e", "#fb832d"))
})

test_that("wsj palettes use semantic roles", {
  # A highlight is a darker shade of the same hue, not a color against gray.
  expect_equal(wsj_pal("comparison")(2), c("#016392", "#5d8ca8"))
  expect_equal(wsj_pal("direction")(2), c("#65a479", "#c72e29"))
  expect_equal(wsj_pal("actual_forecast")(2), c("#5d8ca8", "#abbdcb"))
})

test_that("categorical_us follows the US desks' line order, navy and dark green second", {
  expect_equal(
    wsj_pal("categorical_us")(6),
    c("#c72e29", "#016392", "#098154", "#000000", "#fb832d", "#be9c2e")
  )
})

test_that("bright palettes hold the 2011 colors, royal blue first", {
  expect_equal(wsj_pal("bright")(5), c("#005ccb", "#fe0e11", "#5ac422", "#000000", "#ffff0f"))
  # Each pale shade is lighter than the bright color of the same hue.
  lightness <- function(x) farver::decode_colour(x, to = "lab")[, "l"]
  expect_true(all(lightness(wsj_pal("bright_light")(3)) > lightness(wsj_pal("bright")(3))))
})

test_that("theme_wsj() sets the field and rejects an unknown one", {
  expect_s3_class(theme_wsj(), "theme")
  expect_equal(theme_wsj(paper = "gray")$plot.background$fill, "#efefef")
  # "brown" is the pre-8.0.0 name for "ivory": deprecated, not an error.
  expect_error(theme_wsj(paper = "chartreuse"), regexp = "must be one of")
})

test_that("theme_wsj() takes one field, and names the argument that was used", {
  expect_error(theme_wsj(paper = c("white", "gray")), regexp = "single string")
  expect_error(theme_wsj(paper = 1), regexp = "single string")
  withr::local_options(lifecycle_verbosity = "quiet")
  expect_error(theme_wsj(color = "purple"), regexp = "`color` must be one of")
  expect_equal(theme_wsj(color = "brown")$plot.background$fill, "#f8f2e4")
})

test_that("wsj_pal() rejects an unknown palette", {
  expect_snapshot(wsj_pal("asdgasa"), error = TRUE)
})

test_that("theme_wsj() rejects an unknown paper", {
  expect_snapshot(theme_wsj(paper = "purple"), error = TRUE)
})

test_that("scale_colour_wsj works", {
  expect_s3_class(scale_colour_wsj(), "ScaleDiscrete")
})

test_that("scale_fill_wsj works", {
  expect_s3_class(scale_fill_wsj(), "ScaleDiscrete")
})

test_that("theme_wsj draws correctly", {
  expect_doppelganger("theme_wsj", theme_test_plot() + theme_wsj())
})

test_that("pre-8.0.0 palette names still resolve to their original colors", {
  withr::local_options(lifecycle_verbosity = "quiet")
  expect_equal(wsj_pal("rgby")(4), c("#d3ba68", "#d5695d", "#5d8ca8", "#65a479"))
  expect_equal(wsj_pal("red_green")(2), c("#088158", "#ba2f2a"))
  expect_equal(
    wsj_pal("black_green")(4),
    c("#000000", "#595959", "#59a77f", "#008856")
  )
  expect_equal(wsj_pal("dem_rep")(3), c("#006a8e", "#b1283a", "#a8a6a7"))
  expect_equal(
    wsj_pal("colors6")(6),
    c("#c72e29", "#016392", "#be9c2e", "#098154", "#fb832d", "#000000")
  )
})

test_that("pre-8.0.0 palette names are deprecated", {
  withr::local_options(lifecycle_verbosity = "warning")
  expect_snapshot({
    x <- wsj_pal("rgby")(2)
    x <- wsj_pal("red_green")(2)
    x <- wsj_pal("black_green")(2)
    x <- wsj_pal("dem_rep")(2)
    x <- wsj_pal("colors6")(2)
  })
})

test_that("the scales attribute a palette's deprecation to the user's call", {
  # lifecycle only warns about calls from the user's code, so the scales must pass the user's frame, not their own.
  user_env <- NULL
  local_mocked_bindings(deprecate_soft = function(..., user_env) user_env <<- user_env)
  caller <- environment()
  scale_colour_wsj("colors6")
  expect_identical(user_env, caller)
  user_env <- NULL
  scale_fill_wsj("rgby")
  expect_identical(user_env, caller)
  user_env <- NULL
  wsj_pal("dem_rep")
  expect_identical(user_env, caller)
})

test_that("scale errors name the scale that was called", {
  expect_error(scale_fill_wsj("nope"), class = "rlang_error", regexp = "palette")
  expect_identical(
    tryCatch(scale_fill_wsj("nope"), error = function(e) deparse(conditionCall(e)[[1]])),
    "scale_fill_wsj"
  )
})

test_that("current palettes are not deprecated", {
  withr::local_options(lifecycle_verbosity = "warning")
  for (pal in wsj_current_palettes()) {
    expect_no_warning(wsj_pal(pal)(2))
  }
})

test_that("wsj_pal() error lists only current palettes", {
  expect_error(wsj_pal("nope"), regexp = "comparison")
  expect_error(wsj_pal("nope"), regexp = "^(?!.*colors6).*$", perl = TRUE)
})

test_that("theme_wsj(color=) is deprecated but still works", {
  withr::local_options(lifecycle_verbosity = "quiet")
  expect_equal(theme_wsj(color = "brown")$plot.background$fill, "#f8f2e4")
  expect_equal(theme_wsj(color = "gray")$plot.background$fill, "#efefef")
  expect_equal(theme_wsj(color = "green")$plot.background$fill, "#e9f3ea")
  expect_equal(theme_wsj(color = "blue")$plot.background$fill, "#d4dee7")
})

test_that("theme_wsj(color=) warns once, not twice", {
  withr::local_options(lifecycle_verbosity = "warning")
  expect_snapshot(thm <- theme_wsj(color = "brown"))
})

test_that("pre-8.0.0 field names still work positionally", {
  withr::local_options(lifecycle_verbosity = "quiet")
  # theme_wsj(12, "brown") was a valid call before `color` was renamed.
  expect_equal(theme_wsj(12, "brown")$plot.background$fill, "#f8f2e4")
  expect_equal(theme_wsj(12, "blue")$plot.background$fill, "#d4dee7")
})

test_that("current paper values do not warn", {
  withr::local_options(lifecycle_verbosity = "warning")
  for (pp in names(ggthemes_data$wsj$paper)) {
    expect_no_warning(theme_wsj(paper = pp))
  }
  expect_no_warning(theme_wsj())
})

test_that("theme_wsj draws x ticks but not y ticks", {
  thm <- theme_wsj()
  expect_s3_class(thm$axis.ticks.x, "element_line")
  expect_equal(thm$axis.ticks.x$colour, "#000000")
  expect_s3_class(thm$axis.ticks.y, "element_blank")
  expect_gt(as.numeric(thm$axis.ticks.length), 0)
})

test_that("theme_wsj draws no axis rule", {
  # The heavy horizontal line in WSJ charts is the zero baseline, drawn by the
  # plot, not an axis line drawn by the theme.
  expect_s3_class(theme_wsj()$axis.line, "element_blank")
})

test_that("theme_wsj() offers the five measured fields", {
  expect_equal(
    ggthemes_data$wsj$paper,
    c(ivory = "#f8f2e4", gray = "#efefef", pale_blue = "#eff4f9", pale_green = "#f2f9f2", white = "#ffffff")
  )
  for (pp in names(ggthemes_data$wsj$paper)) {
    thm <- theme_wsj(paper = pp)
    expect_equal(thm$plot.background$fill, ggthemes_data$wsj$paper[[pp]], info = pp)
    expect_equal(thm$legend.key$fill, ggthemes_data$wsj$paper[[pp]], info = pp)
  }
})

test_that("theme_wsj() inks the type gray on the gray field unless told otherwise", {
  type_colours <- function(thm) c(thm$text$colour, thm$axis.text$colour, thm$strip.text$colour)
  expect_equal(type_colours(theme_wsj()), rep("#000000", 3))
  expect_equal(type_colours(theme_wsj(paper = "gray")), rep("#444444", 3))
  expect_equal(type_colours(theme_wsj(paper = "pale_blue")), rep("#000000", 3))
  expect_equal(type_colours(theme_wsj(ink = "gray")), rep("#444444", 3))
  expect_equal(type_colours(theme_wsj(paper = "gray", ink = "black")), rep("#000000", 3))
  # The title stays black whatever the ink.
  expect_equal(theme_wsj(ink = "gray")$plot.title$colour, "#000000")
  expect_error(theme_wsj(ink = "blue"), regexp = "must be one of")
})

test_that("theme_wsj() sets the subtitle weight", {
  expect_equal(theme_wsj()$plot.subtitle$face, "plain")
  expect_equal(theme_wsj(subtitle_face = "bold")$plot.subtitle$face, "bold")
  expect_error(theme_wsj(subtitle_face = "heavy"), regexp = "must be one of")
})

test_that("theme_wsj() draws dotted, solid or no rules", {
  expect_equal(theme_wsj()$panel.grid.major.y$linetype, "dotted")
  expect_equal(theme_wsj(rules = "solid")$panel.grid.major.y$linetype, "solid")
  # Measured on the page-one "Vitals" charts, darker than the dotted rules.
  expect_equal(theme_wsj(rules = "solid")$panel.grid.major.y$colour, "#6d6d6d")
  expect_equal(theme_wsj()$panel.grid.major.y$colour, "#8a8a8a")
  expect_s3_class(theme_wsj(rules = "none")$panel.grid.major.y, "element_blank")
  # There are never vertical rules.
  expect_s3_class(theme_wsj(rules = "solid")$panel.grid.major.x, "element_blank")
  expect_error(theme_wsj(rules = "dashed"), regexp = "must be one of")
})

test_that("palette errors name the input and the function called", {
  expect_snapshot(error = TRUE, {
    wsj_pal(NULL)
    scale_fill_wsj("x")
    geom_wsj_callout(1, 1, "x", facets = list("b"))
    geom_wsj_callout(1, 1, "x", facets = list(f = 1:3))
    geom_wsj_callout(1:2, 1:2, c("x", "y"), facets = list(f = 1:3))
  })
})

test_that("palette names must be single strings", {
  expect_error(wsj_pal(c("reds", "blues")), regexp = "must be a string")
  expect_error(wsj_pal(NULL), regexp = "must be a string")
  expect_error(scale_fill_wsj(c("reds", "blues")), regexp = "must be a string")
})

test_that("the categorical light variant holds hue order and is lighter", {
  base <- wsj_pal("categorical")(6)
  light <- wsj_pal("categorical_light")(6)
  expect_hexcolor(light)
  expect_length(light, length(base))
  lum <- function(x) {
    rgb <- grDevices::col2rgb(x) / 255
    rgb <- ifelse(rgb <= 0.03928, rgb / 12.92, ((rgb + 0.055) / 1.055)^2.4)
    as.vector(c(0.2126, 0.7152, 0.0722) %*% rgb)
  }
  expect_true(all(lum(light) > lum(base)))
})

test_that("wsj_label prints the unit on the topmost break only", {
  expect_equal(wsj_label(suffix = "%", hang = FALSE)(c(-5, 0, 5, 10)), c("-5", "0", "5", "10%"))
  expect_equal(wsj_label(prefix = "$", hang = FALSE)(c(0, 100, 200)), c("0", "100", "$200"))
})

test_that("wsj_label(top = \"smallest\") puts the unit on the top of a reversed axis", {
  expect_equal(
    wsj_label(suffix = "%", hang = FALSE, top = "smallest")(c(0, 10, 20, 30, 40)),
    c("0%", "10", "20", "30", "40")
  )
  expect_equal(
    wsj_label(suffix = "%", hang = FALSE, drop_lowest = TRUE, top = "smallest")(c(0, 10, 20)),
    c("0%", "10", "")
  )
  built <- ggplot2::ggplot_build(
    ggplot2::ggplot(data.frame(x = 1:5, y = c(0, 10, 20, 30, 40)), ggplot2::aes(x, y)) +
      ggplot2::geom_point() +
      ggplot2::scale_y_reverse(labels = wsj_label(suffix = "%", hang = FALSE, top = "smallest"))
  )
  y <- built$layout$panel_params[[1]]$y
  expect_equal(y$get_labels()[which.max(y$break_positions())], "0%")
  expect_error(wsj_label(top = "highest"), "top")
})

test_that("wsj_label formats the topmost break like the others", {
  # a plain paste() would render 200000 as "$2e+05"
  expect_equal(
    wsj_label(prefix = "$", hang = FALSE)(c(0, 100000, 200000)),
    c("0", "100,000", "$200,000")
  )
})

test_that("wsj_label marks the largest break, not the last", {
  expect_equal(wsj_label(suffix = "%", hang = FALSE)(c(10, 5, 0)), c("10%", "5", "0"))
})

test_that("wsj_label handles NA and non-finite breaks", {
  expect_equal(wsj_label(suffix = "%", hang = FALSE)(c(0, 5, NA, 10))[3], NA_character_)
  expect_true(is.na(wsj_label(suffix = "%")(c(0, 5, NA, 10))[[3]]))
  expect_length(wsj_label()(c(NA_real_, NA_real_)), 2L)
})

test_that("wsj_label can drop the lowest break", {
  expect_equal(
    wsj_label(suffix = "%", drop_lowest = TRUE, hang = FALSE)(c(0, 5, 10)),
    c("", "5", "10%")
  )
})

test_that("wsj_label hangs the suffix past the other labels", {
  labels <- wsj_label(suffix = "%")(c(-5, 0, 5, 10))
  expect_type(labels, "expression")
  expect_equal(labels[[4]], "10%")
  expect_equal(labels[[1]], quote("-5" * phantom("%")))
  # A prefix hangs by right alignment alone, so it needs no phantom; the labels are still an expression, since the
  # type follows `hang` alone.
  expect_equal(wsj_label(prefix = "$")(c(0, 100, 200)), as.expression(list("0", "100", "$200")))
  expect_type(wsj_label()(c(0, 5)), "expression")
  expect_type(wsj_label(hang = FALSE)(c(0, 5)), "character")
})

test_that("wsj_label rejects arguments label_comma() does not take", {
  expect_error(wsj_label(sufix = "%"), regexp = "Unknown") # spellchecker:disable-line
  expect_error(wsj_label("%"), regexp = "must be named")
  expect_equal(wsj_label(accuracy = 0.1, hang = FALSE)(c(0, 0.5)), c("0.0", "0.5"))
})

test_that("theme_wsj sets the late gray type on the gray field, the title in black", {
  ink <- function(thm, element) ggplot2::calc_element(element, ggplot2::theme_grey() + thm)$colour
  for (el in c("axis.text.y.left", "plot.subtitle", "plot.caption", "strip.text.x.top")) {
    expect_equal(ink(theme_wsj(), el), "#000000", label = el)
    expect_equal(ink(theme_wsj(paper = "gray"), el), "#444444", label = el)
  }
  expect_equal(ink(theme_wsj(paper = "gray"), "plot.title"), "#000000")
})

test_that("theme_wsj prints black type and no axis titles", {
  thm <- theme_wsj()
  expect_equal(thm$text$colour, "#000000")
  expect_s3_class(thm$axis.title, "element_blank")
  # Regular-weight subtitles, as from July 2012.
  expect_equal(thm$plot.subtitle$face, "plain")
})

test_that("shade palettes run darkest first", {
  lightness <- function(x) farver::decode_colour(x, to = "lab")[, "l"]
  for (pal in c("blues", "greens", "reds", "golds", "oranges")) {
    cols <- wsj_pal(pal)(attr(wsj_pal(pal), "max_n"))
    expect_true(all(diff(lightness(cols)) > 0), label = pal)
  }
  expect_equal(wsj_pal("comparison")(2), wsj_pal("blues")(2))
  expect_equal(wsj_pal("oranges")(3), c("#fb832d", "#fcac67", "#fdd1ab"))
})

test_that("shade palettes keep the measured shades and extend them to seven", {
  for (pal in c("blues", "greens", "reds", "golds", "oranges")) {
    f <- wsj_pal(pal)
    measured <- ggthemes_data$wsj$palettes[[pal]]$value
    expect_equal(attr(f, "max_n"), 7L, label = pal)
    expect_equal(f(3), measured, label = pal)
    for (n in 4:7) {
      shades <- f(n)
      expect_length(unique(shades), n)
      # The measured shades survive every extension, in order.
      expect_equal(shades[shades %in% measured], measured, label = pal)
    }
  }
  # The fourth blue is a 55% tint of the third.
  third <- grDevices::col2rgb("#abbdcb")[, 1]
  fourth <- grDevices::col2rgb(wsj_pal("blues")(4)[4])[, 1]
  expect_equal(unname(fourth), unname(round(255 - 0.55 * (255 - third))))
})

test_that("shade palettes warn past seven shades and reject a negative n", {
  expect_warning(shades <- wsj_pal("blues")(8), regexp = "maximum of 7")
  expect_length(shades, 8L)
  expect_true(is.na(shades[[8]]))
  expect_error(wsj_pal("blues")(-1))
  expect_length(wsj_pal("blues")(0), 0L)
})

test_that("a discrete scale can use more shades than were measured", {
  sc <- scale_fill_wsj("greens")
  sc$train(letters[1:5])
  expect_equal(unname(sc$map(letters[1:5])), wsj_pal("greens")(5))
})

test_that("wsj_label() returns an expression when hanging, whatever the breaks", {
  f <- wsj_label(suffix = "%")
  expect_type(f(c(1, 2)), "expression")
  expect_type(f(numeric()), "expression")
  expect_type(f(NA_real_), "expression")
  expect_type(wsj_label(suffix = "%", hang = FALSE)(numeric()), "character")
})

test_that("geom_wsj_bands() checks `paper` even when `fill` is given", {
  expect_error(geom_wsj_bands(paper = "zzz", fill = "red"), regexp = "must be one of")
})

test_that("WSJ annotation layers name a bad argument", {
  expect_error(geom_wsj_callout(1, 1, "a", fill = "notacolor"), regexp = "`fill` must hold color names")
  expect_error(geom_wsj_callout(1, 1, "a", fill = c("red", "blue")), regexp = "`fill` must be 1 color")
  expect_error(geom_wsj_threshold(fill = "red"), regexp = "`fill` must be 2 colors")
  expect_error(geom_wsj_threshold(threshold = c(1, 2)), regexp = "`threshold` must be a number")
  expect_error(geom_wsj_threshold(threshold = Inf), regexp = "`threshold` must be a number, not `Inf`")
  expect_error(geom_wsj_direction_bar(c(1, 2)), regexp = "`threshold` must be a number")
  expect_error(geom_wsj_direction_bar(fill = "red"), regexp = "`fill` must be 2 colors")
  expect_error(geom_wsj_direction_bar(labels = "up"), regexp = "`labels` must be 2 strings")
  expect_error(geom_wsj_direction_bar(title = 1), regexp = "`title` must be a single string")
  expect_error(geom_wsj_direction_bar(labels = c("up", NA)), regexp = "`labels` must be 2 strings")
  expect_error(geom_wsj_direction_bar(width = -1), regexp = "`width` must be a number larger than or equal to 0")
  expect_error(geom_wsj_direction_bar(family = 1), regexp = "`family` must be a single string")
})

test_that("the threshold fills are the mid green and salmon, not the direction red", {
  expect_equal(wsj_threshold_fill(), c("#65a479", "#d5695d"))
})

test_that("wsj_year_label writes the first year in full", {
  f <- wsj_year_label()
  expect_equal(f(c(2011, 2012, 2013)), c("2011", "'12", "'13"))
  expect_equal(f(as.Date(c("2011-01-01", "2012-01-01"))), c("2011", "'12"))
  expect_equal(f(c(1999, 2000, 2001)), c("1999", "'00", "'01"))
})

test_that("wsj_year_label marks the earliest year, not the first element", {
  expect_equal(wsj_year_label()(c(2013, 2012, 2011)), c("'13", "'12", "2011"))
})

test_that("wsj_year_label keeps NA breaks", {
  expect_equal(wsj_year_label()(c(NA, 2011, 2012)), c(NA, "2011", "'12"))
  expect_equal(wsj_year_label()(c(NA_real_, NA_real_)), c(NA_character_, NA_character_))
})

test_that("geom_wsj_bands takes its fill from the paper", {
  expect_s3_class(geom_wsj_bands(), "LayerInstance")
  expect_equal(geom_wsj_bands()$geom_params$fill, "#efe4c9")
  expect_equal(geom_wsj_bands("gray")$geom_params$fill, "#dddddd")
  expect_equal(geom_wsj_bands("pale_blue")$geom_params$fill, "#d7e4ee")
  # No band was measured on the pale green or white fields, so none is offered.
  expect_error(geom_wsj_bands("white"), regexp = "must be one of")
  expect_error(geom_wsj_bands("pale_green"), regexp = "must be one of")
  expect_equal(geom_wsj_bands(fill = "red")$geom_params$fill, "red")
  expect_error(geom_wsj_bands("chartreuse"), regexp = "must be one of")
})

test_that("geom_wsj_bands shades every other interval from the lowest break", {
  # The bands read the breaks of the y scale, which a data layer has to train.
  p <- ggplot2::ggplot(data.frame(x = 1:2, y = c(0, 10)), ggplot2::aes(x, y)) +
    geom_wsj_bands() +
    ggplot2::geom_blank() +
    ggplot2::scale_y_continuous(breaks = seq(0, 10, 2), expand = c(0, 0))
  grob <- ggplot2::layer_grob(p, 1)[[1]]
  expect_s3_class(grob, "rect")
  # Breaks at 0, 2, ..., 10 give bands over [0, 2], [4, 6] and [8, 10].
  expect_equal(as.numeric(grob$y), c(0, 0.4, 0.8))
  expect_equal(as.numeric(grob$height), rep(0.2, 3))
})

test_that("geom_wsj_bands draws correctly", {
  p <- theme_test_plot() + theme_wsj() + ggplot2::theme(panel.grid.major.y = ggplot2::element_blank())
  p$layers <- c(geom_wsj_bands(), p$layers)
  expect_doppelganger("wsj-bands", p)
})

test_that("the gray field sets gray type and wsj_label hangs the suffix", {
  p <- theme_test_plot() +
    ggplot2::scale_y_continuous(labels = wsj_label(suffix = "%"), breaks = c(2, 4, 6, 8, 10), limits = c(2, 10)) +
    theme_wsj(paper = "gray")
  expect_doppelganger("wsj-gray-hang", p)
})

test_that("geom_wsj_callout resolves the measured fills and picks a readable text colour", {
  black <- geom_wsj_callout(1, 1, "July 4.6%")
  expect_s3_class(black, "LayerInstance")
  expect_equal(black$geom_params$fill, "#000000")
  expect_equal(black$geom_params$colour, "#ffffff")
  yellow <- geom_wsj_callout(1, 1, "3.0%", fill = "yellow")
  expect_equal(yellow$geom_params$fill, "#ffe03d")
  expect_equal(yellow$geom_params$colour, "#000000")
  expect_equal(geom_wsj_callout(1, 1, "x", fill = "#5d8ca8", colour = "red")$geom_params$colour, "red")
  expect_error(geom_wsj_callout(1, 1, "x", shape = "star"), regexp = "must be one of")
})

test_that("geom_wsj_callout draws a tail from the shape to the data point", {
  p <- ggplot2::ggplot(data.frame(x = 1:2, y = 1:2), ggplot2::aes(x, y)) +
    ggplot2::geom_blank() +
    geom_wsj_callout(2, 2, "2Q:\n0.7%") +
    ggplot2::scale_x_continuous(expand = c(0, 0)) +
    ggplot2::scale_y_continuous(expand = c(0, 0))
  grob <- ggplot2::layer_grob(p, 2)[[1]]
  callout <- grob$children[[1]]
  expect_s3_class(callout$children[[1]], "polygon")
  expect_s3_class(callout$children[[2]], "rect")
  expect_equal(callout$children[[3]]$label, "2Q:\n0.7%")
  # The tail's tip is the data point, the top right corner of the panel.
  tail <- callout$children[[1]]
  expect_equal(grid::convertX(tail$x[1], "npc", valueOnly = TRUE), 1)
  expect_equal(grid::convertY(tail$y[1], "npc", valueOnly = TRUE), 1)
})

test_that("geom_wsj_callout draws one callout per point", {
  p <- ggplot2::ggplot(data.frame(x = 1:3, y = 1:3), ggplot2::aes(x, y)) +
    ggplot2::geom_blank() +
    geom_wsj_callout(c(1, 3), c(1, 3), c("a", "b"), shape = "circle")
  grob <- ggplot2::layer_grob(p, 2)[[1]]
  expect_length(grob$children, 2)
  expect_s3_class(grob$children[[1]]$children[[2]], "circle")
})

test_that("geom_wsj_callout draws correctly", {
  d <- data.frame(quarter = 1:6, change = c(-7.9, -1.3, 6.8, 0.3, 5.2, 0.7))
  p <- ggplot2::ggplot(d, ggplot2::aes(quarter, change)) +
    ggplot2::geom_col() +
    geom_wsj_callout(6, 0.7, "2Q:\n0.7%", shape = "rounded", nudge_x = -6, nudge_y = 30) +
    geom_wsj_callout(3, 6.8, "3Q 6.8%", fill = "yellow", nudge_x = -20, nudge_y = -20) +
    geom_wsj_callout(1, -7.9, "-7.9%", fill = "yellow", shape = "circle", nudge_x = 20, nudge_y = 10) +
    theme_wsj()
  expect_doppelganger("wsj-callout", p)
})

test_that("wsj_threshold_crossings interpolates where the series crosses", {
  xy <- wsj_threshold_crossings(c(0, 1, 2), c(-1, 1, 3), threshold = 0)
  expect_equal(xy$x, c(0, 0.5, 1, 2))
  expect_equal(xy$y, c(-1, 0, 1, 3))
  # A series that touches the threshold without crossing it adds nothing.
  expect_equal(wsj_threshold_crossings(1:3, c(1, 0, 1), 0)$x, 1:3)
})

test_that("geom_wsj_threshold draws one fill above and one below", {
  d <- data.frame(x = 1:4, y = c(52, 48, 49, 51))
  p <- ggplot2::ggplot(d, ggplot2::aes(x, y)) + geom_wsj_threshold(threshold = 50)
  grob <- ggplot2::layer_grob(p, 1)[[1]]
  polys <- grob$children
  expect_length(polys, 2L)
  expect_equal(polys[[1]]$gp$fill, "#65A479FF")
  expect_equal(polys[[2]]$gp$fill, "#D5695DFF")
  expect_error(geom_wsj_threshold(fill = "red"), regexp = "2 colors")
})

# The arrows are laid out at draw time, so lay the bar out in a panel of a known height.
lay_out_bar <- function(grob, height = 300) {
  grDevices::pdf(NULL)
  withr::defer(grDevices::dev.off())
  grid::pushViewport(grid::viewport(width = grid::unit(200, "pt"), height = grid::unit(height, "pt")))
  grid::makeContent(grob)
}

test_that("geom_wsj_direction_bar draws two arrows and an optional title", {
  p <- ggplot2::ggplot(data.frame(x = 1:2, y = c(-1, 1)), ggplot2::aes(x, y)) + ggplot2::geom_blank()
  plain <- lay_out_bar(ggplot2::layer_grob(p + geom_wsj_direction_bar(0), 2)[[1]])
  # Two arrows, each a body and a label.
  expect_length(plain$children, 4L)
  titled <- lay_out_bar(ggplot2::layer_grob(p + geom_wsj_direction_bar(0, title = "SENTIMENT"), 2)[[1]])
  expect_length(titled$children, 5L)
  expect_equal(titled$children[[5]]$label, "SENTIMENT")
  expect_error(geom_wsj_direction_bar(labels = "Up"), regexp = "2 strings")
  expect_error(geom_wsj_direction_bar(side = "top"), regexp = "must be one of")
})

test_that("threshold charts draw correctly", {
  d <- data.frame(
    x = 1:12,
    y = c(54.5, 51.7, 51.8, 51.6, 50.1, 49.3, 49.9, 51, 47.7, 48.7, 49.3, 47.8)
  )
  p <- ggplot2::ggplot(d, ggplot2::aes(x, y)) +
    geom_wsj_threshold(threshold = 50) +
    ggplot2::geom_hline(yintercept = 50) +
    ggplot2::geom_line() +
    geom_wsj_direction_bar(50, title = "PMI") +
    ggplot2::coord_cartesian(clip = "off") +
    theme_wsj() +
    ggplot2::theme(plot.margin = ggplot2::margin(12, 30, 12, 12))
  expect_doppelganger("wsj-threshold", p)
})

test_that("theme_wsj sets panel headings flush left with wide gutters", {
  thm <- theme_wsj()
  expect_equal(thm$strip.text$hjust, 0)
  expect_equal(thm$strip.text$face, "bold")
  expect_equal(as.numeric(thm$panel.spacing), 2)
})

test_that("geom_wsj_callout and geom_wsj_direction_bar can target one panel", {
  d <- data.frame(x = rep(1:3, 2), y = c(49, 51, 52, 48, 50, 53), f = rep(c("a", "b"), each = 3))
  p <- ggplot2::ggplot(d, ggplot2::aes(x, y)) +
    ggplot2::geom_line() +
    ggplot2::facet_wrap(~f)
  callout <- ggplot2::layer_data(p + geom_wsj_callout(3, 53, "x", facets = list(f = "b")), 2)
  expect_equal(as.integer(callout$PANEL), 2L)
  bar <- ggplot2::layer_data(p + geom_wsj_direction_bar(50, facets = list(f = "a")), 2)
  expect_equal(as.integer(bar$PANEL), 1L)
  # Without facet values they are drawn in every panel, as annotate() is.
  expect_equal(nrow(ggplot2::layer_data(p + geom_wsj_callout(3, 53, "x"), 2)), 2L)
})

test_that("facet values must be named and fit the data", {
  expect_error(geom_wsj_callout(1, 1, "x", facets = list("b")), regexp = "named")
  expect_error(geom_wsj_callout(1, 1, "x", facets = "b"), regexp = "named")
  expect_error(geom_wsj_callout(1:2, 1:2, c("x", "y"), facets = list(f = c("a", "b", "c"))), regexp = "length 1 or 2")
})

test_that("geom_wsj_direction_bar cuts back an arrow with no room for a body rather than folding it", {
  # With no expansion, 98.5 sits 4.5 pt below the top of a 300 pt panel: room for the upper arrow's tip but not its
  # body or its label.
  p <- ggplot2::ggplot(data.frame(x = 1:2, y = c(0, 100)), ggplot2::aes(x, y)) +
    ggplot2::geom_blank() +
    ggplot2::scale_y_continuous(expand = ggplot2::expansion(0))
  bar <- lay_out_bar(ggplot2::layer_grob(p + geom_wsj_direction_bar(98.5), 2)[[1]])
  polys <- Filter(function(g) inherits(g, "polygon"), bar$children)
  expect_length(polys, 2L)
  # Laid out in points: from the start (y[1]) to the tip's base (y[3]) to the tip (y[4]).
  upper <- as.numeric(polys[[1]]$y)
  expect_equal(upper[[1]], upper[[3]])
  expect_gt(upper[[4]], upper[[3]])
  labels <- vapply(Filter(function(g) inherits(g, "text"), bar$children), function(g) g$label, character(1))
  expect_equal(unname(labels), "Contracting")
})

test_that("geom_wsj_direction_bar leaves out an arrow with no room at all", {
  # The title's gap reaches past the top of the panel.
  p <- ggplot2::ggplot(data.frame(x = 1:2, y = c(0, 100)), ggplot2::aes(x, y)) + ggplot2::geom_blank()
  bar <- lay_out_bar(ggplot2::layer_grob(p + geom_wsj_direction_bar(98, title = "SENTIMENT"), 2)[[1]])
  polys <- Filter(function(g) inherits(g, "polygon"), bar$children)
  expect_length(polys, 1L)
  expect_equal(polys[[1]]$gp$fill, "#d5695d")
})

test_that("misspelled arguments are errors, not facet values", {
  expect_error(geom_wsj_callout(1, 1, "x", nudgex = 5), regexp = "unused argument")
  expect_error(geom_wsj_direction_bar(0, lables = c("a", "b")), regexp = "unused argument") # spellchecker:disable-line
})

test_that("geom_wsj_threshold transforms the threshold with the y scale", {
  d <- data.frame(x = 1:20, y = exp(seq(log(10), log(200), length.out = 20)))
  p <- ggplot2::ggplot(d, ggplot2::aes(x, y)) + geom_wsj_threshold(threshold = 50)
  expect_equal(ggplot2::layer_data(p + ggplot2::scale_y_log10())$threshold[[1]], log10(50))
  expect_equal(ggplot2::layer_data(p + ggplot2::scale_y_reverse())$threshold[[1]], -50)
})

test_that("geom_wsj_threshold widens the y scale to take in the threshold", {
  d <- data.frame(x = 1:5, y = c(52, 55, 58, 53, 56))
  p <- ggplot2::ggplot(d, ggplot2::aes(x, y)) + geom_wsj_threshold(threshold = 50)
  range <- ggplot2::ggplot_build(p)$layout$panel_params[[1]]$y.range
  expect_lt(range[[1]], 50)
})

test_that("geom_wsj_threshold breaks its fills at missing values", {
  d <- data.frame(x = 1:7, y = c(1, -1, 1, NA, 2, -2, 1))
  p <- ggplot2::ggplot(d, ggplot2::aes(x, y)) + geom_wsj_threshold()
  fills <- ggplot2::layer_grob(p)[[1]]$children
  # Two runs, each an above and a below polygon.
  expect_length(fills, 4L)
  # No polygon spans the gap at x = 4.
  r <- ggplot2::ggplot_build(p)$layout$panel_params[[1]]$x.range
  gap <- (4 - r[1]) / diff(r)
  spans_gap <- vapply(fills, function(g) min(as.numeric(g$x)) < gap && max(as.numeric(g$x)) > gap, logical(1))
  expect_false(any(spans_gap))
})

test_that("multi-panel WSJ charts draw correctly", {
  d <- data.frame(
    x = rep(1:12, 2),
    panel = rep(c("China's official PMI", "Taiwan's HSBC PMI"), each = 12),
    y = c(
      50.5,
      51,
      49.5,
      50.2,
      50.8,
      49.6,
      49.2,
      50.1,
      50.6,
      51.2,
      50.4,
      51,
      55,
      53,
      51,
      48,
      47,
      49.5,
      52,
      49,
      46,
      45,
      47,
      51
    )
  )
  p <- ggplot2::ggplot(d, ggplot2::aes(x, y)) +
    geom_wsj_threshold(threshold = 50) +
    ggplot2::geom_hline(yintercept = 50) +
    ggplot2::geom_line() +
    geom_wsj_callout(12, 51, "Dec. 51", facets = list(panel = "Taiwan's HSBC PMI")) +
    geom_wsj_direction_bar(50, side = "left", offset = 30, facets = list(panel = "China's official PMI")) +
    ggplot2::facet_wrap(~panel, scales = "free_y") +
    ggplot2::coord_cartesian(clip = "off") +
    theme_wsj() +
    ggplot2::theme(plot.margin = ggplot2::margin(12, 12, 12, 44))
  expect_doppelganger("wsj-panels", p)
})

test_that("the light partner of black is a neutral gray", {
  light <- wsj_pal("categorical_light")(6)
  expect_equal(light[4], "#bdbdbd")
})

test_that("wsj_label puts the unit on the largest break, the bottom label of a reversed axis", {
  p <- ggplot2::ggplot(data.frame(x = 1:3, y = c(0, 5, 10)), ggplot2::aes(x, y)) +
    ggplot2::geom_point() +
    ggplot2::scale_y_reverse(labels = wsj_label(suffix = "%", hang = FALSE))
  y <- ggplot2::ggplot_build(p)$layout$panel_params[[1]]$y
  labels <- y$get_labels()
  marked <- grep("%", labels, fixed = TRUE)
  expect_equal(labels[marked], "10.0%")
  # On a reversed axis the largest break is drawn lowest.
  expect_equal(which.min(y$break_positions()), marked)
})

test_that("wsj_label checks its arguments when it is called", {
  expect_error(wsj_label(suffix = c("%", "x")), regexp = "`suffix` must be a single string")
  expect_error(wsj_label(prefix = 1), regexp = "`prefix` must be a single string")
  expect_error(wsj_label(hang = NA), regexp = "`hang` must be `TRUE` or `FALSE`")
  expect_error(wsj_label(drop_lowest = "yes"), regexp = "`drop_lowest` must be `TRUE` or `FALSE`")
})

test_that("wsj_year_label takes POSIXt breaks and labels infinite ones NA without a warning", {
  times <- as.POSIXct(c("2011-01-01", "2012-01-01", "2013-01-01"), tz = "UTC")
  expect_equal(wsj_year_label()(times), c("2011", "'12", "'13"))
  expect_no_warning(labels <- wsj_year_label()(c(2010, 2011, Inf, -Inf, NA)))
  expect_equal(labels, c("2010", "'11", NA, NA, NA))
})

test_that("theme_wsj() takes paper or the deprecated color, not both", {
  expect_error(theme_wsj(paper = "white", color = "gray"), regexp = "Can't supply both")
  withr::local_options(lifecycle_verbosity = "quiet")
  expect_equal(theme_wsj(color = "gray")$plot.background$fill, "#efefef")
})

test_that("theme_wsj() chooses the ink by field, including the pre-8.0.0 gray", {
  gray_ink <- unname(ggthemes_data$wsj$ink[["gray"]])
  withr::local_options(lifecycle_verbosity = "quiet")
  expect_equal(theme_wsj(color = "gray")$text$colour, gray_ink)
  expect_equal(theme_wsj(paper = "white")$text$colour, unname(ggthemes_data$wsj$ink[["black"]]))
})

test_that("geom_wsj_bands checks its fill and refuses flipped or polar coordinates", {
  expect_error(geom_wsj_bands(fill = "notacolor"), regexp = "`fill` must hold color names")
  expect_error(geom_wsj_bands(fill = c("red", "blue")), regexp = "`fill` must be 1 color, not 2")
  p <- ggplot2::ggplot(data.frame(x = 1:2, y = c(0, 10)), ggplot2::aes(x, y)) +
    geom_wsj_bands() +
    ggplot2::geom_blank()
  expect_error(ggplot2::layer_grob(p + ggplot2::coord_flip(), 1), regexp = "Cartesian coordinates that are not flipped")
  expect_error(
    ggplot2::layer_grob(p + ggplot2::coord_polar(), 1),
    regexp = "Cartesian coordinates that are not flipped"
  )
})

test_that("geom_wsj_bands starts from the lowest break on the panel of a reversed scale", {
  p <- ggplot2::ggplot(data.frame(x = 1:2, y = c(0, 10)), ggplot2::aes(x, y)) +
    geom_wsj_bands() +
    ggplot2::geom_blank() +
    ggplot2::scale_y_reverse(breaks = seq(0, 10, 2), expand = c(0, 0))
  grob <- ggplot2::layer_grob(p, 1)[[1]]
  expect_equal(as.numeric(grob$y), c(0, 0.4, 0.8))
  expect_equal(as.numeric(grob$height), rep(0.2, 3))
})

test_that("geom_wsj_callout checks its arguments", {
  expect_error(geom_wsj_callout(1, 1, NA_character_), regexp = "`label` must be a character vector with no missing")
  expect_error(geom_wsj_callout(1, 1, 5), regexp = "`label` must be a character vector")
  expect_error(geom_wsj_callout(1:2, 1:3, "x"), regexp = "must have the same length, or length 1")
  expect_error(geom_wsj_callout(1, 1, "x", colour = "notacolor"), regexp = "`colour` must hold color names")
  expect_error(geom_wsj_callout(1, 1, "x", nudge_x = "a"), regexp = "`nudge_x` must be a number")
  expect_error(geom_wsj_callout(1, 1, "x", size = -1), regexp = "`size` must be a number larger than or equal to 0")
  expect_error(geom_wsj_callout(1, 1, "x", family = NULL), regexp = "`family` must be a single string")
  # Length-1 inputs recycle.
  expect_equal(nrow(geom_wsj_callout(1:3, 2, "x")$data), 3L)
})

test_that("geom_wsj_callout with no nudge draws no tail", {
  p <- ggplot2::ggplot(data.frame(x = 1:2, y = 1:2), ggplot2::aes(x, y)) +
    ggplot2::geom_blank() +
    geom_wsj_callout(2, 2, "x", nudge_x = 0, nudge_y = 0)
  callout <- ggplot2::layer_grob(p, 2)[[1]]$children[[1]]
  expect_length(callout$children, 2L)
  expect_s3_class(callout$children[[1]], "rect")
  expect_equal(callout$children[[2]]$label, "x")
})

test_that("geom_wsj_threshold handles a series on one side, all missing or a single point", {
  fills <- function(d) {
    p <- ggplot2::ggplot(d, ggplot2::aes(x, y)) + geom_wsj_threshold(threshold = 50)
    ggplot2::layer_grob(p, 1)[[1]]
  }
  above <- fills(data.frame(x = 1:4, y = c(52, 55, 51, 53)))
  expect_length(above$children, 2L)
  # The lower fill has no area: it lies on the threshold.
  expect_equal(diff(range(as.numeric(above$children[[2]]$y))), 0)
  draws_nothing <- function(grob) all(vapply(grob$children, inherits, logical(1), "null"))
  expect_true(draws_nothing(suppressWarnings(fills(data.frame(x = 1:3, y = NA_real_)))))
  expect_true(draws_nothing(fills(data.frame(x = 1, y = 52))))
})

test_that("geom_wsj_threshold fills each group on its own", {
  d <- data.frame(x = rep(1:4, 2), y = c(52, 48, 49, 51, 45, 55, 47, 53), g = rep(c("a", "b"), each = 4))
  p <- ggplot2::ggplot(d, ggplot2::aes(x, y, group = g)) + geom_wsj_threshold(threshold = 50)
  grob <- ggplot2::layer_grob(p, 1)[[1]]
  # Each group has an above and a below polygon.
  expect_length(grob$children, 4L)
})

test_that("geom_wsj_threshold drops a row with a missing x and fills across it", {
  d <- data.frame(x = c(1, 2, NA, 4), y = c(52, 48, 60, 51))
  p <- ggplot2::ggplot(d, ggplot2::aes(x, y)) + geom_wsj_threshold(threshold = 50)
  fills <- suppressWarnings(ggplot2::layer_grob(p, 1))[[1]]$children
  # One run, so one above and one below polygon.
  expect_length(fills, 2L)
})

test_that("geom_wsj_direction_bar widens the y scale to take in the threshold", {
  p <- ggplot2::ggplot(data.frame(x = 1:3, y = c(52, 55, 58)), ggplot2::aes(x, y)) +
    ggplot2::geom_point() +
    geom_wsj_direction_bar(50)
  expect_lt(ggplot2::ggplot_build(p)$layout$panel_params[[1]]$y.range[[1]], 50)
})

test_that("geom_wsj_direction_bar on the left draws outside the left edge of the panel", {
  p <- ggplot2::ggplot(data.frame(x = 1:2, y = c(-1, 1)), ggplot2::aes(x, y)) + ggplot2::geom_blank()
  in_pt <- function(side) {
    bar <- lay_out_bar(ggplot2::layer_grob(p + geom_wsj_direction_bar(0, side = side, offset = 4, width = 11), 2)[[1]])
    grDevices::pdf(NULL)
    withr::defer(grDevices::dev.off())
    grid::pushViewport(grid::viewport(width = grid::unit(200, "pt"), height = grid::unit(300, "pt")))
    range(grid::convertX(bar$children[[1]]$x, "pt", valueOnly = TRUE))
  }
  expect_equal(in_pt("left"), c(-15, -4))
  expect_equal(in_pt("right"), c(204, 215))
})
