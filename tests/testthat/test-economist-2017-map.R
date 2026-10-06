# theme_economist_2017_map() and its palettes implement The Economist maps
# styleguide, v1.2 (5 May 2017). The expected values below are the guide's own,
# with the page they come from, so a failure says which rule changed.

# Columns are referenced through the `.data` pronoun; the local binding lets
# lintr's object_usage_linter see where the name comes from.
.data <- rlang::.data

map_spec <- function() ggthemes::ggthemes_data$economist_2017_map

# A linewidth in ggplot2 units, converted back to points.
map_linewidth_pt <- function(linewidth) linewidth * ggplot2::.pt * 0.75

unit_pt <- function(x) grid::convertUnit(x, "pt", valueOnly = TRUE)

# The states of the US, with a number to class, for the maps drawn below.
map_test_plot <- function() {
  states <- ggplot2::map_data("state")
  murder <- data.frame(region = tolower(rownames(USArrests)), murder = USArrests$Murder)
  states <- merge(states, murder, by = "region")
  states <- states[order(states$order), ]
  ggplot2::ggplot(states, ggplot2::aes(.data$long, .data$lat, group = .data$group, fill = .data$murder)) +
    ggplot2::geom_polygon(colour = "white", linewidth = 0.2) +
    ggplot2::coord_quickmap() +
    ggplot2::labs(title = "Title", subtitle = "Subtitle", caption = "Caption", fill = "Murders")
}

# Colours ----------------------------------------------------------------------

test_that("the map swatches are valid, uniquely named, and carry their CMYK", {
  swatches <- map_spec()$swatches
  expect_match(swatches$value, "^#[0-9A-F]{6}$")
  expect_equal(anyDuplicated(swatches$name), 0)
  expect_true(all(unlist(swatches[c("c", "m", "y", "k")]) >= 0))
  expect_true(all(unlist(swatches[c("c", "m", "y", "k")]) <= 100))
})

test_that("economist_2017_map_colour has the guide's standard colours", {
  # p.4, STANDARD, converted from CMYK through ISO Coated v2, as the chart
  # guide's colours are.
  expect_equal(
    economist_2017_map_colour(c("sea", "land", "land text", "sea text", "river text")),
    c(
      sea = "#EEF8FE",
      land = "#DDDED5",
      `land text` = "#8A8B78",
      `sea text` = "#3DBCD2",
      `river text` = "#00A3C2"
    )
  )
})

test_that("map colours that are also chart colours match the chart guide's", {
  # The sea text and river text are the chart guide's blue2 and its text
  # colour; the highlight blue is its blue1; and so on (C67 Y18, C82 Y18 K8,
  # C90 M50 Y15 K5). The maps guide is converted the same way.
  chart <- ggthemes::ggthemes_data$economist_2017$print$swatches
  chart <- stats::setNames(chart$value, chart$name)
  map <- economist_2017_map_colour()
  expect_equal(unname(map["sea text"]), unname(chart["blue2"]))
  expect_equal(unname(map["river text"]), unname(chart["blue2 text"]))
  expect_equal(unname(map["blue"]), unname(chart["blue1"]))
  expect_equal(unname(map["orange"]), unname(chart["orange"]))
  expect_equal(unname(map["purple"]), unname(chart["purple"]))
  expect_equal(unname(map["focus 2.3"]), unname(chart["gold"]))
  expect_equal(unname(map["focus 1 text"]), unname(chart["dark teal"]))
})

test_that("economist_2017_map_colour selects by group and name", {
  expect_named(economist_2017_map_colour(group = "highlight"), c("blue", "orange", "red", "lime", "purple", "green"))
  expect_named(economist_2017_map_colour(group = "focus_green"), c(paste0("focus 1.", 1:4), "focus 1 text"))
  expect_equal(economist_2017_map_colour("sea"), economist_2017_map_colour()["sea"])
  expect_identical(economist_2017_map_color, economist_2017_map_colour)
})

test_that("economist_2017_map_colour rejects unknown names and groups", {
  expect_snapshot(economist_2017_map_colour(c("sea", "ocean")), error = TRUE)
  expect_snapshot(economist_2017_map_colour(group = "pink"), error = TRUE)
  expect_snapshot(economist_2017_map_colour(1), error = TRUE)
})

# Palettes ---------------------------------------------------------------------

test_that("economist_2017_map_pal returns the guide's palettes", {
  expect_equal(
    economist_2017_map_pal("highlight")(6),
    unname(economist_2017_map_colour(c("blue", "orange", "red", "lime", "purple", "green")))
  )
  # Set 1's four fills, light to dark, without the text colour (p.4).
  expect_equal(economist_2017_map_pal("focus_green")(4), unname(economist_2017_map_colour(paste0("focus 1.", 1:4))))
  expect_equal(economist_2017_map_pal("focus_orange")(4), unname(economist_2017_map_colour(paste0("focus 2.", 1:4))))
  expect_equal(economist_2017_map_pal("focus_red")(4), unname(economist_2017_map_colour(paste0("focus 3.", 1:4))))
  expect_length(economist_2017_map_pal("grey")(5), 5)
  expect_length(economist_2017_map_pal("black")(4), 4)
})

test_that("economist_2017_map_pal reports its maximum", {
  expect_equal(attr(economist_2017_map_pal("highlight"), "max_n"), 6)
  expect_equal(attr(economist_2017_map_pal("focus_red"), "max_n"), 4)
  expect_warning(economist_2017_map_pal("focus_red")(5), "maximum of 4")
  expect_error(economist_2017_map_pal("pink"), "must be one of")
})

test_that("economist_2017_map_pal takes a prefix of the palette", {
  expect_equal(economist_2017_map_pal("highlight")(2), unname(economist_2017_map_colour(c("blue", "orange"))))
})

test_that("economist_2017_map_steps_pal gives the ramp's own steps at full length", {
  # p.5: the red ramp's steps, lightest first, are the CMYK steps below.
  red <- economist_2017_map_steps_pal("red")(6)
  expect_equal(red, map_spec()$sequential$red$value)
  expect_equal(red[5], unname(economist_2017_map_colour("red")))
  expect_equal(economist_2017_map_steps_pal("stone")(6)[5], unname(economist_2017_map_colour("land text")))
  expect_equal(economist_2017_map_steps_pal("blue")(6)[5], unname(economist_2017_map_colour("blue")))
})

test_that("economist_2017_map_steps_pal picks steps evenly", {
  green <- map_spec()$sequential$green$value
  pal <- economist_2017_map_steps_pal("green")
  expect_equal(pal(2), green[c(1, 6)])
  expect_equal(pal(3), green[c(1, 4, 6)])
  expect_equal(pal(4), green[c(1, 3, 4, 6)])
  expect_equal(pal(1), green[3])
  expect_equal(pal(0), character(0))
  expect_equal(attr(pal, "max_n"), 6)
  expect_warning(pal(7), "maximum of 6")
})

test_that("the guide's two combinations join two ramps through their lightest steps", {
  # p.6: stone dark to light then green light to dark, and blue dark to light
  # then red light to dark.
  seq <- map_spec()$sequential
  expect_equal(
    economist_2017_map_steps_pal("stone_green")(12),
    c(rev(seq$stone$value), seq$green$value)
  )
  expect_equal(
    economist_2017_map_steps_pal("blue_red")(12),
    c(rev(seq$blue$value), seq$red$value)
  )
  expect_equal(attr(economist_2017_map_steps_pal("blue_red"), "max_n"), 12)
})

test_that("economist_2017_map_steps_pal reverses with direction", {
  expect_equal(
    economist_2017_map_steps_pal("purple", direction = -1)(6),
    rev(economist_2017_map_steps_pal("purple")(6))
  )
  expect_snapshot(economist_2017_map_steps_pal("purple", direction = 2), error = TRUE)
  expect_snapshot(economist_2017_map_steps_pal("pink"), error = TRUE)
})

test_that("economist_2017_map_gradient_pal runs from the first to the last step", {
  pal <- economist_2017_map_gradient_pal("yellow_blue")
  ramp <- map_spec()$sequential$yellow_blue$value
  expect_equal(toupper(pal(c(0, 1))), ramp[c(1, 6)])
  expect_equal(toupper(economist_2017_map_gradient_pal("yellow_blue", -1)(c(0, 1))), ramp[c(6, 1)])
})

# Palette properties -----------------------------------------------------------

test_that("every map ramp is six steps of one family, lightest to darkest", {
  skip_if_not_installed("farver")
  for (hue in names(map_spec()$sequential)) {
    ramp <- map_spec()$sequential[[hue]]$value
    expect_length(ramp, 6)
    expect_match(ramp, "^#[0-9A-F]{6}$")
    expect_equal(anyDuplicated(ramp), 0, info = hue)
    # Strictly darker at each step: the guide's scales are for ordered data.
    expect_true(all(diff(lab_values(ramp)[, "l"]) < 0), info = hue)
    # No step is an outlier among the others (see test-palettes.R).
    expect_lt(step_outlier_ratio(ramp), 4)
  }
})

test_that("the map ramps' CMYK and hex agree on order", {
  # The CMYK is lightest first too: its ink coverage rises, so each step's
  # total ink is at least the last's.
  for (hue in names(map_spec()$sequential)) {
    ramp <- map_spec()$sequential[[hue]]
    ink <- ramp$c + ramp$m + ramp$y + ramp$k
    expect_true(all(diff(ink) > 0), info = hue)
  }
})

test_that("each focus set's fills are lighter than their text colours", {
  skip_if_not_installed("farver")
  lightness <- function(x) lab_values(unname(economist_2017_map_colour(x)))[, "l"]
  expect_lt(lightness("focus 1 text"), min(lightness(paste0("focus 1.", 1:4))))
  expect_lt(lightness("focus 2 text 2"), min(lightness(paste0("focus 2.", 1:4))))
  expect_lt(lightness("focus 3 text 2"), min(lightness(paste0("focus 3.", 1:4))))
  # And each set's fills get darker.
  for (set in 1:3) {
    expect_true(all(diff(lightness(paste0("focus ", set, ".", 1:4))) < 0), info = set)
  }
})

# Scales -----------------------------------------------------------------------

test_that("the discrete map scales fill with the palette", {
  df <- data.frame(x = 1:3, g = c("a", "b", "c"))
  p <- ggplot2::ggplot(df, ggplot2::aes(.data$x, 1, fill = .data$g)) +
    ggplot2::geom_col() +
    scale_fill_economist_2017_map("focus_orange")
  built <- ggplot2::ggplot_build(p)
  expect_equal(built$data[[1]]$fill, economist_2017_map_pal("focus_orange")(3))
  p <- ggplot2::ggplot(df, ggplot2::aes(.data$x, 1, colour = .data$g)) +
    ggplot2::geom_point() +
    scale_colour_economist_2017_map()
  expect_equal(ggplot2::ggplot_build(p)$data[[1]]$colour, economist_2017_map_pal("highlight")(3))
  expect_identical(scale_color_economist_2017_map, scale_colour_economist_2017_map)
})

test_that("the stepped map scales classify an ordered factor into the ramp", {
  df <- data.frame(x = 1:6, g = factor(1:6, ordered = TRUE))
  p <- ggplot2::ggplot(df, ggplot2::aes(.data$x, 1, fill = .data$g)) +
    ggplot2::geom_col() +
    scale_fill_economist_2017_map_d("green")
  expect_equal(ggplot2::ggplot_build(p)$data[[1]]$fill, map_spec()$sequential$green$value)
  # Three classes take every other step, from the ends.
  df3 <- data.frame(x = 1:3, g = factor(1:3, ordered = TRUE))
  p3 <- ggplot2::ggplot(df3, ggplot2::aes(.data$x, 1, colour = .data$g)) +
    ggplot2::geom_point() +
    scale_colour_economist_2017_map_d("green")
  expect_equal(ggplot2::ggplot_build(p3)$data[[1]]$colour, map_spec()$sequential$green$value[c(1, 4, 6)])
})

test_that("the continuous map scales run along the ramp", {
  df <- data.frame(x = c(0, 1), y = 1)
  p <- ggplot2::ggplot(df, ggplot2::aes(.data$x, .data$y, fill = .data$x)) +
    ggplot2::geom_tile() +
    scale_fill_economist_2017_map_c("blue")
  expect_equal(toupper(ggplot2::ggplot_build(p)$data[[1]]$fill), map_spec()$sequential$blue$value[c(1, 6)])
  expect_identical(scale_color_economist_2017_map_c, scale_colour_economist_2017_map_c)
})

# Lines ------------------------------------------------------------------------

test_that("economist_2017_map_line has the guide's weights, in points", {
  # p.3, 7.
  weights <- c(
    national_border = 0.75,
    regional_border = 0.5,
    area_border = 1,
    disputed_border = 0.75,
    river = 0.5,
    lake = 0.3,
    road = 2,
    coastline = 0.5,
    naval_boundary = 0.5,
    scale = 0.5,
    key_box = 0.5,
    label = 0.5,
    arrow = 0.5,
    locator_box = 0.3,
    locator_focus_box = 0.3
  )
  for (type in names(weights)) {
    expect_equal(map_linewidth_pt(economist_2017_map_line(type)$linewidth), unname(weights[type]), info = type)
  }
})

test_that("economist_2017_map_line has the guide's colours", {
  line <- function(type) economist_2017_map_line(type)$colour
  expect_equal(line("national_border"), "#FFFFFF")
  expect_equal(line("regional_border"), "#FFFFFF")
  expect_equal(line("disputed_border"), "#485155") # C20 K80
  expect_equal(line("river"), "#3DBCD2") # C67 Y18
  expect_equal(line("naval_boundary"), "#00A3C2") # C82 Y18 K8
  expect_equal(line("label"), "#000000")
  expect_equal(line("scale"), "#404040") # K75
  expect_equal(line("key_box"), "#748D99") # C30 K50
  # The road is white at 50% opacity.
  expect_equal(line("road"), "#FFFFFF80")
  # A lake has a fill, C12.
  expect_equal(economist_2017_map_line("lake")$fill, "#E6F5FE")
  expect_null(economist_2017_map_line("river")$fill)
  expect_equal(economist_2017_map_line("locator_focus_box")$fill, unname(economist_2017_map_colour("focus 1.1")))
})

test_that("economist_2017_map_line dashes the guide's dashed lines", {
  # 0.5pt regional border, dashed 3pt,1pt: R draws a dash in units of 1/96in
  # (0.75pt) for a line this thin, so 4 and 1.
  expect_equal(economist_2017_map_line("regional_border")$linetype, "41")
  # The dotted lines, "0pt,2pt": a unit-long dash with round ends. A 1pt line
  # is 1.33 lwd, so a unit is 1pt: a gap of 2 units.
  area <- economist_2017_map_line("area_border")
  expect_equal(area$linetype, "12")
  expect_equal(area$lineend, "round")
  expect_equal(economist_2017_map_line("disputed_border")$lineend, "round")
  expect_equal(economist_2017_map_line("regional_border")$lineend, "butt")
  # Solid lines are solid.
  expect_equal(economist_2017_map_line("national_border")$linetype, 1)
  expect_equal(economist_2017_map_line("national_border")$lineend, "butt")
})

test_that("every line's dash pattern is a valid R linetype", {
  for (type in map_spec()$lines$name) {
    lt <- economist_2017_map_line(type)$linetype
    expect_true(is.numeric(lt) || grepl("^[1-9a-f]{2}$", lt), info = type)
  }
})

test_that("economist_2017_map_line scales with base_size", {
  expect_equal(
    economist_2017_map_line("national_border", 20)$linewidth,
    2 * economist_2017_map_line("national_border", 10)$linewidth
  )
  expect_snapshot(economist_2017_map_line("pink"), error = TRUE)
  expect_snapshot(economist_2017_map_line("river", base_size = -1), error = TRUE)
})

test_that("the lines can be spliced into a layer", {
  skip_if_not_installed("maps")
  p <- ggplot2::ggplot(ggplot2::map_data("usa"), ggplot2::aes(.data$long, .data$lat, group = .data$group)) +
    rlang::inject(ggplot2::geom_path(!!!economist_2017_map_line("regional_border")))
  expect_no_error(ggplot2::ggplot_build(p))
  layer <- ggplot2::ggplot_build(p)$data[[1]]
  expect_equal(unique(layer$linetype), "41")
  expect_equal(unique(layer$colour), "#FFFFFF")
})

# Icons ------------------------------------------------------------------------

test_that("economist_2017_map_icon has the guide's city and capital icons", {
  # p.3: a 3pt black circle and a 3.5pt black square, each with a 0.5pt white
  # stroke aligned to the outside.
  city <- economist_2017_map_icon("city")
  capital <- economist_2017_map_icon("capital")
  expect_equal(city$shape, 21)
  expect_equal(capital$shape, 22)
  expect_equal(c(city$fill, capital$fill), c("#000000", "#000000"))
  expect_equal(c(city$colour, capital$colour), c("#FFFFFF", "#FFFFFF"))
  expect_equal(city$stroke, capital$stroke)
})

test_that("an icon's drawn size is its size and stroke, in points", {
  # A circle's diameter is 0.75 of the point's font size, and a square's side
  # 2 * 0.375 * 0.886. The stroke is centred on the edge, so the outer size
  # is the icon plus its stroke: 3 + 0.5 and 3.5 + 0.5.
  fontsize <- function(icon) icon$size * ggplot2::.pt + icon$stroke * ggplot2::.stroke / 2
  stroke_pt <- function(icon) icon$stroke * ggplot2::.stroke / 2 * 0.75
  city <- economist_2017_map_icon("city")
  capital <- economist_2017_map_icon("capital")
  expect_equal(stroke_pt(city), 0.5)
  expect_equal(fontsize(city) * 0.75, 3.5)
  expect_equal(fontsize(capital) * 2 * 0.375 * 0.88622692545276, 4)
})

test_that("economist_2017_map_icon scales with base_size", {
  fontsize <- function(icon) icon$size * ggplot2::.pt + icon$stroke * ggplot2::.stroke / 2
  expect_equal(fontsize(economist_2017_map_icon("city", 20)), 2 * fontsize(economist_2017_map_icon("city", 10)))
  expect_equal(fontsize(economist_2017_map_icon("capital", 5)), fontsize(economist_2017_map_icon("capital", 10)) / 2)
  expect_snapshot(economist_2017_map_icon("town"), error = TRUE)
})

# Text -------------------------------------------------------------------------

test_that("economist_2017_map_text has the guide's sizes, in points", {
  # p.2.
  sizes <- c(
    city = 7,
    capital = 7,
    nation = 6.5,
    nation_focus = 9,
    area = 6.5,
    area_focus = 7,
    province = 6.5,
    province_focus = 7,
    river = 6.5,
    sea = 6.5,
    ocean = 6.5,
    road = 6.5,
    scale = 6.5,
    key_title = 7.5,
    key_subtitle = 7,
    highlight_box = 8
  )
  for (type in names(sizes)) {
    text <- economist_2017_map_text(type, family = "sans")
    expect_equal(text$size * ggplot2::.pt, unname(sizes[type]), info = type)
  }
})

test_that("economist_2017_map_text has the guide's faces and colours", {
  text <- function(type, ...) economist_2017_map_text(type, family = "sans", ...)
  expect_equal(text("nation_focus")$fontface, "bold")
  expect_equal(text("river")$fontface, "italic")
  expect_equal(text("sea")$fontface, "italic")
  expect_equal(text("city")$fontface, "plain")
  expect_equal(text("area")$colour, "#125B55") # focus 1 text
  expect_equal(text("area_2")$colour, "#AC4D18") # focus 2 text 2
  expect_equal(text("river")$colour, "#00A3C2")
  expect_equal(text("sea")$colour, "#3DBCD2")
  expect_equal(text("nation")$colour, "#8A8B78") # land text
  expect_equal(text("highlight_box")$colour, "#FFFFFF")
  # The scale and source lines are K75 on land and K50 on the sea.
  expect_equal(text("scale")$colour, "#404040")
  expect_equal(text("scale", on_sea = TRUE)$colour, "#808080")
  expect_equal(text("city", on_sea = TRUE)$colour, text("city")$colour)
})

test_that("economist_2017_map_text takes its family from the argument", {
  expect_equal(economist_2017_map_text("city", family = "mono")$family, "mono")
  expect_equal(economist_2017_map_text("city")$family, economist_2017_font())
})

test_that("economist_2017_map_text scales with base_size", {
  expect_equal(
    economist_2017_map_text("city", 20, "sans")$size,
    2 * economist_2017_map_text("city", 10, "sans")$size
  )
  expect_snapshot(economist_2017_map_text("town"), error = TRUE)
})

test_that("economist_2017_map_label sets capitals and tracking", {
  expect_equal(economist_2017_map_label("Black Sea", "ocean"), "BLACK SEA")
  expect_equal(economist_2017_map_label("Black Sea", "nation"), "BLACK SEA")
  expect_equal(economist_2017_map_label("Black Sea", "city"), "Black Sea")
  # Tracked to 400: two thin spaces between letters.
  expect_equal(economist_2017_map_label("UK", "nation_focus"), "U  K")
  expect_equal(economist_2017_map_label(c("UK", "Iraq"), "nation_focus")[2], "I  R  A  Q")
  expect_equal(economist_2017_map_label(character(), "nation"), character())
  expect_snapshot(economist_2017_map_label("x", "town"), error = TRUE)
})

# Projections ------------------------------------------------------------------

test_that("economist_2017_map_crs has the guide's projections", {
  # p.12.
  expect_equal(economist_2017_map_crs("world"), "ESRI:54030")
  expect_equal(economist_2017_map_crs("north_america"), "ESRI:102008")
  expect_equal(economist_2017_map_crs("united_states"), "ESRI:102003")
  expect_equal(economist_2017_map_crs("canada"), "ESRI:102001")
  expect_equal(economist_2017_map_crs("south_america"), "ESRI:102033")
  expect_equal(economist_2017_map_crs("britain"), "EPSG:27700")
  expect_equal(economist_2017_map_crs("europe"), "ESRI:102014")
  expect_equal(economist_2017_map_crs("russia"), "ESRI:102027")
  expect_equal(economist_2017_map_crs("china"), "ESRI:102012")
  expect_equal(economist_2017_map_crs("australia"), "EPSG:3577")
})

test_that("economist_2017_map_crs gives a PROJ string for every region", {
  projections <- map_spec()$projections
  expect_equal(nrow(projections), 10)
  expect_match(projections$proj, "^\\+proj=(robin|aea|tmerc|lcc) ")
  expect_equal(economist_2017_map_crs("britain", as = "proj"), projections$proj[projections$region == "britain"])
  # The standard parallels the Esri definitions name.
  expect_match(economist_2017_map_crs("united_states", as = "proj"), "+lat_1=29.5 +lat_2=45.5", fixed = TRUE)
  expect_match(economist_2017_map_crs("europe", as = "proj"), "+lat_1=43 +lat_2=62", fixed = TRUE)
  expect_snapshot(economist_2017_map_crs("mars"), error = TRUE)
})

# Theme ------------------------------------------------------------------------

test_that("theme_economist_2017_map is a complete theme without axes or grid", {
  for (background in c("sea", "white")) {
    thm <- theme_economist_2017_map(background, base_family = "sans")
    expect_s3_class(thm, "theme")
    expect_true(attr(thm, "complete"), info = background)
    for (element in c("axis.text", "axis.ticks", "axis.line", "axis.title", "panel.grid")) {
      expect_s3_class(ggplot2::calc_element(element, thm), "element_blank")
    }
  }
})

test_that("the sea theme is the guide's sea colour", {
  thm <- theme_economist_2017_map("sea", base_family = "sans")
  expect_equal(thm$panel.background$fill, "#EEF8FE")
  expect_equal(thm$plot.background$fill, "#EEF8FE")
  expect_equal(unit_pt(thm$plot.margin), c(0, 0, 0, 0))
})

test_that("the sea theme's legend is a key box", {
  # p.3: 0.5pt, C30 K50, around a white box.
  thm <- theme_economist_2017_map("sea", base_family = "sans")
  expect_equal(thm$legend.background$fill, "white")
  expect_equal(thm$legend.background$colour, "#748D99")
  expect_equal(map_linewidth_pt(thm$legend.background$linewidth), 0.5)
  expect_equal(thm$legend.position, "inside")
})

test_that("the white theme has no sea and the chart guide's web type", {
  thm <- theme_economist_2017_map("white", base_family = "sans")
  web <- theme_economist_2017("web", base_family = "sans")
  expect_s3_class(ggplot2::calc_element("panel.background", thm), "element_blank")
  expect_equal(thm$plot.background$fill, "#FFFFFF")
  expect_equal(thm$plot.title, web$plot.title)
  expect_equal(thm$legend.position, web$legend.position)
})

test_that("the map theme takes its font and size", {
  thm <- theme_economist_2017_map(base_size = 20, base_family = "mono")
  expect_equal(thm$text$family, "mono")
  expect_equal(thm$text$size, 20)
})

test_that("a map with the theme builds and draws", {
  skip_if_not_installed("maps")
  for (background in c("sea", "white")) {
    p <- map_test_plot() + theme_economist_2017_map(background, base_family = "sans")
    expect_no_error(ggplot2::ggplotGrob(p))
    expect_no_error(ggplot2::ggplotGrob(
      map_test_plot() +
        scale_fill_economist_2017_map_c("red") +
        theme_economist_2017_map(background, base_family = "sans")
    ))
  }
  p <- map_test_plot() + theme_economist_2017_map("white", base_family = "sans")
  expect_s3_class(economist_2017_chart(p, "web"), "ggthemes_economist_chart")
})

# Highlight blocks -------------------------------------------------------------

test_that("the highlight blocks have the guide's heights and padding", {
  # p.3: 12pt and 6pt for one line, 23pt and 6pt for two, 34pt and 8pt for
  # three.
  expect_equal(economist_2017_map_block(1), list(height = 12, padding = 6))
  expect_equal(economist_2017_map_block(2), list(height = 23, padding = 6))
  expect_equal(economist_2017_map_block(3), list(height = 34, padding = 8))
  expect_equal(map_spec()$blocks$lines, 1:3)
})

test_that("a highlight block of more than three lines warns", {
  expect_snapshot(economist_2017_map_block(4))
  expect_equal(suppressWarnings(economist_2017_map_block(4))$height, 45)
})

test_that("geom_label_economist_2017_map checks its arguments", {
  expect_snapshot(geom_label_economist_2017_map(stem = -1), error = TRUE)
  expect_snapshot(geom_label_economist_2017_map(dot = "a"), error = TRUE)
  expect_snapshot(geom_label_economist_2017_map(side = "middle"), error = TRUE)
})

test_that("geom_label_economist_2017_map draws a box on a stem", {
  df <- data.frame(x = 1, y = 1, label = "ECB announces QE")
  for (side in c("top", "bottom", "left", "right")) {
    p <- ggplot2::ggplot(df, ggplot2::aes(.data$x, .data$y, label = .data$label)) +
      geom_label_economist_2017_map(side = side) +
      ggplot2::theme_void()
    expect_no_error(grid::grid.force(ggplot2::ggplotGrob(p)), message = side)
  }
  p <- ggplot2::ggplot(df, ggplot2::aes(.data$x, .data$y, label = .data$label)) +
    geom_label_economist_2017_map(dot = 0) +
    ggplot2::theme_void()
  expect_no_error(ggplot2::ggplotGrob(p))
})

test_that("a highlight block's box is the guide's height", {
  df <- data.frame(x = 0.5, y = 0.5, label = c("one"))
  # The box is measured on the device it is drawn on.
  grDevices::pdf(NULL)
  on.exit(grDevices::dev.off())
  for (label in c("one", "one\ntwo", "one\ntwo\nthree")) {
    block <- grid::gTree(
      x = 0.5,
      y = 0.5,
      label = label,
      side = "top",
      stem = 12,
      dot = 2,
      hjust = 0.5,
      vjust = 0.5,
      fill = "red",
      text_gp = grid::gpar(fontsize = 8, lineheight = 11 / 8),
      cl = "ggthemes_label_economist_2017_map"
    )
    drawn <- grid::makeContent(block)
    box <- drawn$children[[3]]
    expected <- c(12, 23, 34)[lengths(strsplit(label, "\n"))]
    expect_equal(grid::convertHeight(box$height, "pt", valueOnly = TRUE), expected, info = label)
  }
})

# Locators ---------------------------------------------------------------------

locator_land <- function() {
  data.frame(
    long = c(0, 10, 10, 0, 20, 30, 30, 20),
    lat = c(0, 0, 10, 10, 5, 5, 15, 15),
    group = rep(1:2, each = 4)
  )
}

test_that("the locator is the guide's standard size, portrait or landscape", {
  # p.7: 50 x 35pt.
  expect_equal(economist_2017_map_locator_size("landscape"), c(width = 50, height = 35))
  expect_equal(economist_2017_map_locator_size("portrait"), c(width = 35, height = 50))
})

test_that("economist_2017_map_locator draws the land, focus and box", {
  land <- locator_land()
  p <- economist_2017_map_locator(land, focus = land[land$group == 2, ], box = c(5, 25, 2, 12))
  expect_s3_class(p, "ggplot2::ggplot")
  expect_no_error(ggplot2::ggplotGrob(p))
  built <- ggplot2::ggplot_build(p)
  fills <- vapply(built$data, function(x) x$fill[1], character(1))
  # C6.4 K12 land, C15 K25 focus, and the box in focus colour 1.1.
  expect_equal(fills[1:2], c("#DDE4E8", "#B6C6CF"))
  expect_equal(fills[3], unname(economist_2017_map_colour("focus 1.1")))
  # The frame is the guide's 0.3pt C30 K50.
  frame <- p$theme$plot.background
  expect_equal(frame$colour, "#748D99")
  expect_equal(map_linewidth_pt(frame$linewidth), 0.3)
})

test_that("economist_2017_map_locator draws sf objects", {
  skip_if_not_installed("sf")
  square <- function(x0, x1, y0, y1) {
    sf::st_polygon(list(rbind(c(x0, y0), c(x1, y0), c(x1, y1), c(x0, y1), c(x0, y0))))
  }
  land <- sf::st_sf(geometry = sf::st_sfc(square(0, 10, 0, 10), square(20, 30, 5, 15), crs = 4326))
  p <- economist_2017_map_locator(land, focus = land[2, ], box = c(5, 25, 2, 12))
  expect_s3_class(p, "ggplot2::ggplot")
  expect_no_error(ggplot2::ggplotGrob(p))
  expect_s3_class(p$coordinates, "CoordSf")
  # An sf land needs an sf focus.
  expect_error(economist_2017_map_locator(land, focus = locator_land()), "both be sf")
})

test_that("economist_2017_map_locator without a focus or box draws only the land", {
  p <- economist_2017_map_locator(locator_land())
  expect_length(ggplot2::ggplot_build(p)$data, 1)
})

test_that("economist_2017_map_locator checks its data", {
  expect_snapshot(economist_2017_map_locator(data.frame(x = 1)), error = TRUE)
  expect_snapshot(economist_2017_map_locator(locator_land(), focus = 1), error = TRUE)
  expect_snapshot(economist_2017_map_locator(locator_land(), box = 1:3), error = TRUE)
})

test_that("annotation_economist_2017_map_locator places a locator in a corner", {
  land <- locator_land()
  for (corner in c("bottomleft", "bottomright", "topleft", "topright")) {
    p <- ggplot2::ggplot(land, ggplot2::aes(.data$long, .data$lat, group = .data$group)) +
      ggplot2::geom_polygon() +
      annotation_economist_2017_map_locator(land, corner = corner, orientation = "portrait")
    expect_no_error(ggplot2::ggplotGrob(p))
  }
  expect_snapshot(annotation_economist_2017_map_locator(land, margin = -1), error = TRUE)
})

# Visual regression --------------------------------------------------------------

test_that("theme_economist_2017_map draws correctly", {
  skip_if_not_installed("maps")
  for (background in c("sea", "white")) {
    p <- map_test_plot() +
      scale_fill_economist_2017_map_c("red") +
      theme_economist_2017_map(background, base_family = "sans")
    expect_doppelganger(paste0("theme_economist_2017_map-", background), p)
  }
})

test_that("the map scales draw correctly", {
  skip_if_not_installed("maps")
  p <- map_test_plot() +
    ggplot2::aes(fill = ggplot2::cut_number(.data$murder, 6)) +
    scale_fill_economist_2017_map_d("green") +
    theme_economist_2017_map("white", base_family = "sans")
  expect_doppelganger("scale_fill_economist_2017_map_d", p)
})

test_that("economist_2017 map palettes draw correctly", {
  seq <- map_spec()$sequential
  expect_doppelganger(
    "economist_2017_map_steps_pal",
    swatch_plot(
      c(
        lapply(seq, function(x) x$value),
        list(
          stone_green = economist_2017_map_steps_pal("stone_green")(12),
          blue_red = economist_2017_map_steps_pal("blue_red")(12)
        )
      ),
      "economist_2017_map_steps_pal()"
    )
  )
  expect_doppelganger(
    "economist_2017_map_pal",
    swatch_plot(
      list(
        highlight = economist_2017_map_pal("highlight")(6),
        focus_green = economist_2017_map_pal("focus_green")(4),
        focus_orange = economist_2017_map_pal("focus_orange")(4),
        focus_red = economist_2017_map_pal("focus_red")(4),
        grey = economist_2017_map_pal("grey")(5),
        black = economist_2017_map_pal("black")(4),
        standard = unname(economist_2017_map_colour(group = "standard"))
      ),
      "economist_2017_map_pal()"
    )
  )
})

test_that("the map locator and highlight blocks draw correctly", {
  land <- locator_land()
  expect_doppelganger(
    "economist_2017_map_locator",
    economist_2017_map_locator(land, focus = land[land$group == 2, ], box = c(5, 25, 2, 12))
  )
  df <- data.frame(
    x = 1:3,
    y = 1,
    label = c("ECB announces QE", "ECB announces\nQE beginning", "European Central\nBank announces\nQE programme")
  )
  expect_doppelganger(
    "geom_label_economist_2017_map",
    ggplot2::ggplot(df, ggplot2::aes(.data$x, .data$y, label = .data$label)) +
      geom_label_economist_2017_map(fill = economist_2017_map_colour("orange"), stem = 24) +
      ggplot2::xlim(0.5, 3.5) +
      ggplot2::ylim(0.5, 2) +
      theme_economist_2017_map("white", base_family = "sans")
  )
})
