#' Wall Street Journal theme
#'
#' An editorial theme based on the Wall Street Journal's web graphics of
#' 2011--2014: a paper field, black type (dark gray but for the title on the
#' gray field of 2013--2014), a heavy serif title over a plain
#' subtitle, dotted horizontal reference rules, and a short tick under each x
#' label.
#'
#' Some of the style belongs to the plot, not the theme: draw the solid zero
#' line with `geom_hline(yintercept = 0)`, put the unit on the topmost y label
#' with [wsj_label()], abbreviate years with [wsj_year_label()], and use
#' [geom_wsj_bands()] for the alternating bands of 2011--2012, [geom_wsj_callout()]
#' for number callouts, and [geom_wsj_threshold()] with [geom_wsj_direction_bar()]
#' for indexes drawn above and below a threshold. Label series directly
#' where there is room; a legend is a fallback. Axis titles are not drawn: the
#' charts state the unit in the subtitle instead.
#'
#' The charts set titles in a heavy Ionic slab serif and everything else in a
#' narrow sans. Free faces close to them are Bitter, in its heaviest weight, for
#' `title_family`, and Source Sans 3 for `base_family`. Fetch and register them
#' with [systemfonts::require_font()].
#'
#' The defaults draw the charts of July 2012 to July 2013. The other periods
#' are a few arguments away:
#'
#' * October 2011 to June 2012: `subtitle_face = "bold"`, and `rules = "none"`
#'   with [geom_wsj_bands()].
#' * From August 2013: `paper = "gray"`, which also sets the gray ink.
#' * To September 2011: `paper = "pale_blue"` or `"white"`, a sans-serif
#'   `title_family` and `subtitle_face = "bold"`, with the title in a plain
#'   weight: `theme(plot.title = element_text(face = "plain"))`.
#'
#' @inheritParams ggplot2::theme_grey
#' @param paper A string, the plot field. Each is the median field of its
#'   charts, measured on published charts:
#'   * `"ivory"` (`#f8f2e4`), the default: the field from October 2011 to July
#'     2013.
#'   * `"gray"` (`#efefef`): the field from August 2013.
#'   * `"pale_blue"` (`#eff4f9`): a field before the October 2011 redesign, kept
#'     after it for some US-desk charts.
#'   * `"pale_green"` (`#f2f9f2`): the field of the China PMI charts on the Asia
#'     desks, and of an occasional US-desk chart.
#'   * `"white"` (`#ffffff`): the other field before the redesign.
#'
#'   The pre-8.0.0 values `"brown"`, `"green"` and `"blue"` are accepted with a
#'   deprecation warning; `"brown"` is the former name of `"ivory"`.
#' @param title_family A string, the font family of the plot title.
#' @param ink A string, the color of all the type but the title, which is
#'   always black: `"black"` or `"gray"` (`#444444`), the ink of the charts from
#'   July 2013. If `NULL`, the default, it is `"gray"` on the gray field and
#'   `"black"` on the others.
#' @param subtitle_face A string, the weight of the subtitle: `"plain"`, the
#'   default, as from July 2012, or `"bold"`, as before.
#' @param rules A string, the horizontal reference rules:
#'   * `"dotted"`, the default.
#'   * `"solid"`: the thin solid rules of some US-desk charts, such as page
#'     one's "Vitals", in the darker gray (`#6d6d6d`) measured on them.
#'   * `"none"`: for charts that mark the scale with [geom_wsj_bands()] instead.
#' @param color `r lifecycle::badge("deprecated")` Use `paper` instead. Supplying
#'   both is an error.
#' @family wsj
#' @returns A ggplot2 theme object (class `theme`).
#' @section Palettes:
#' The theme sets [wsj_pal()] for discrete color and fill scales as the default
#' palettes, so a plot draws in the theme's colors without a matching scale. A
#' `scale_*()` added to the plot still takes precedence.
#' @example inst/examples/ex-theme_wsj.R
#' @export
#' @importFrom ggplot2 element_blank element_line element_rect element_text rel
#' @importFrom lifecycle deprecate_soft
theme_wsj <- function(
  base_size = 12,
  paper = c("ivory", "gray", "pale_blue", "pale_green", "white"),
  base_family = "sans",
  title_family = "serif",
  ink = NULL,
  subtitle_face = c("plain", "bold"),
  rules = c("dotted", "solid", "none"),
  color = lifecycle::deprecated()
) {
  via_color <- lifecycle::is_present(color)
  if (via_color) {
    # `paper` still holds its default vector unless the caller set it too.
    if (!identical(paper, names(wsj_data()$paper))) {
      cli::cli_abort(c(
        "Can't supply both {.arg paper} and {.arg color}.",
        i = "{.arg color} is deprecated; use {.arg paper}."
      ))
    }
    deprecate_soft("8.0.0", "theme_wsj(color)", "theme_wsj(paper)")
    paper <- color
  }
  # `color` has already warned; don't warn twice for a single call.
  field <- wsj_paper_colour(paper, warn = !via_color, arg = if (via_color) "color" else "paper")
  paper_colour <- unname(field)
  subtitle_face <- rlang::arg_match(subtitle_face)
  rules <- rlang::arg_match(rules)
  # Black type until mid-2013; then dark gray everywhere but the title, which
  # arrived with the gray field.
  inks <- wsj_data()$ink
  if (is.null(ink)) {
    ink <- if (names(field) == "gray") "gray" else "black"
  }
  ink <- inks[[rlang::arg_match(ink, names(inks))]]
  rule <- if (rules == "none") {
    element_blank()
  } else {
    element_line(colour = wsj_data()$rules[[rules]], linewidth = 0.25, linetype = rules)
  }

  theme_foundation(base_size = base_size, base_family = base_family) +
    theme(
      line = element_line(colour = "#000000", linewidth = 0.35),
      rect = element_rect(fill = paper_colour, colour = NA),
      text = element_text(colour = ink),
      plot.background = element_rect(fill = paper_colour, colour = NA),
      panel.background = element_rect(fill = paper_colour, colour = NA),
      plot.title = element_text(
        colour = "#000000",
        family = title_family,
        face = "bold",
        size = rel(1.4),
        hjust = 0,
        margin = margin(b = base_size / 3)
      ),
      plot.subtitle = element_text(
        face = subtitle_face,
        size = rel(0.95),
        hjust = 0,
        margin = margin(b = base_size / 2)
      ),
      plot.caption = element_text(
        size = rel(0.7),
        hjust = 0,
        margin = margin(t = base_size / 2)
      ),
      # The charts carry no axis titles: the unit goes in the subtitle and on
      # the topmost y label.
      axis.title = element_blank(),
      # theme_foundation() grays the axis labels; the charts do not. Right
      # aligned, as published: wsj_label() hangs the unit past the column.
      axis.text = element_text(colour = ink, size = rel(0.8)),
      # Published WSJ charts carry a short tick per x label and none on y, where
      # the dotted reference lines already locate the value.
      axis.ticks.x = element_line(colour = "#000000", linewidth = 0.35),
      axis.ticks.y = element_blank(),
      axis.ticks.length = unit(base_size / 4, "pt"),
      # No axis rule on either side. The heavy horizontal line in WSJ charts is
      # the zero baseline drawn inside the panel, which is a `geom_hline()`
      # belonging to the plot, not an axis line belonging to the theme.
      axis.line = element_blank(),
      panel.grid.major.x = element_blank(),
      panel.grid.major.y = rule,
      panel.grid.minor = element_blank(),
      legend.position = "top",
      legend.direction = "horizontal",
      legend.background = element_rect(fill = paper_colour, colour = NA),
      legend.key = element_rect(fill = paper_colour, colour = NA),
      legend.title = element_text(face = "bold", size = rel(0.8)),
      legend.text = element_text(size = rel(0.8)),
      strip.background = element_rect(fill = paper_colour, colour = NA),
      # Panel headings sit flush left over their panel, as in multi-panel WSJ
      # charts, and the panels are set well apart: each carries its own y labels.
      strip.text = element_text(
        colour = ink,
        face = "bold",
        size = rel(0.85),
        hjust = 0,
        margin = margin(b = base_size / 3)
      ),
      panel.spacing = unit(2, "lines"),
      plot.margin = margin(base_size, base_size, base_size, base_size)
    ) +
    theme_palettes(wsj_pal())
}

# The theme's data. A package's own datasets are not in its namespace, so this needs the `ggthemes::`.
wsj_data <- function() {
  ggthemes::ggthemes_data$wsj
}

# Resolves a plot field to a hex color, named by the field it resolved to. `paper` holds the current
# fields; `bg` holds the pre-8.0.0 set, whose names reached here either through
# the deprecated `color` argument or positionally as `theme_wsj(12, "brown")`.
wsj_paper_colour <- function(
  paper,
  warn = TRUE,
  arg = "paper",
  user_env = rlang::caller_env(2),
  call = rlang::caller_env()
) {
  papers <- wsj_data()$paper
  bg <- wsj_data()$bg

  # The default of `paper` lists the fields; any other vector is an error.
  if (identical(paper, names(papers))) {
    paper <- paper[[1L]]
  }
  if (!rlang::is_string(paper)) {
    cli::cli_abort("{.arg {arg}} must be a single string, not {.obj_type_friendly {paper}}.", call = call)
  }

  if (paper %in% names(papers)) {
    return(papers[paper])
  }
  if (paper %in% names(bg)) {
    if (warn) {
      replacement <- if (paper == "brown") "\"ivory\"" else NULL
      deprecate_soft(
        when = "8.0.0",
        what = I(sprintf(
          "The %s plot field of `theme_wsj()`",
          encodeString(paper, quote = "\"")
        )),
        with = if (!is.null(replacement)) I(replacement),
        details = if (is.null(replacement)) {
          cli::format_inline("The current fields are {.val {names(papers)}}.")
        },
        user_env = user_env
      )
    }
    return(bg[paper])
  }

  cli::cli_abort(
    "{.arg {arg}} must be one of {.val {names(papers)}}, not {.val {paper}}.",
    call = call
  )
}

#' Wall Street Journal color palettes (discrete)
#'
#' Palettes measured on the Wall Street Journal's web graphics of 2010--2014,
#' named for the jobs they do in a chart.
#'
#' * `"categorical"` (the default): red, steel blue, green, black, gold and
#'   orange. Red is the usual color of a single series and the first of two;
#'   steel blue is the second. Black and gold follow, the order of the
#'   Asia desks' charts with three or more lines.
#' * `"categorical_us"`: red, navy, dark green, black, orange and gold, the
#'   order of the US desks' charts with three or more lines.
#' * `"direction"`: green for gains and red for losses.
#' * `"comparison"`: a highlighted bar and the rest. WSJ highlights with a
#'   darker shade of the same hue and a bold label, not by graying out the
#'   others. Use `"greens"`, `"reds"` or `"golds"` to highlight in another hue.
#' * `"actual_forecast"`: a steel-blue actual value and a pale forecast.
#' * `"blues"`, `"greens"`, `"reds"`, `"golds"` and `"oranges"`: sequential
#'   shades of one hue, darkest first, for stacks and highlights. The first
#'   three are the shades of the charts, except the lightest orange, which is
#'   not measured: it is a 55% tint of the mid orange, the tint that makes the
#'   light step of every other family. Up to seven are available, and those
#'   past the third are not measured either: the fourth is a 55% tint of the
#'   third, and the rest are midpoints in RGB between neighboring shades.
#' * `"bright"`: royal blue, red, green, black and yellow, the saturated
#'   colors of the US desks' charts before the October 2011 redesign.
#'   `"bright_light"` holds the pale shades of its first three colors.
#'
#' `"categorical_light"` holds the pale tint the charts pair with each
#' `"categorical"` color. It sits at roughly 1.2--2.2 contrast against the
#' ivory field, so it is a fill for forecasts, stack segments and context bars,
#' not a color for thin lines or text.
#'
#' # Deprecated palettes
#'
#' `r lifecycle::badge("deprecated")`
#'
#' The pre-8.0.0 palettes `"rgby"`, `"red_green"`, `"black_green"`,
#' `"dem_rep"` and `"colors6"` still resolve, with a deprecation warning, to
#' the colors they always returned, so existing plots are unchanged. None has
#' a like-for-like successor: `"direction"` and `"categorical"` serve the same
#' roles as `"red_green"` and `"colors6"` but with different colors, so
#' switching to them will change a plot.
#'
#' @param palette A string, the palette to use. One of
#'   `r ggthemes:::md_optlist(ggthemes:::wsj_current_palettes())`.
#' @family wsj
#' @returns A palette function. It takes the number of colors `n` and returns a
#'   character vector of `n` hex colors, and can be used as the `palette`
#'   argument of [ggplot2::discrete_scale()]. Asking for more colors than the
#'   palette holds (seven for the shade families) warns and fills the rest with
#'   `NA`.
#' @export
#' @example inst/examples/ex-wsj_pal.R
wsj_pal <- function(palette = "categorical") {
  wsj_discrete_pal(palette)
}

# The scales call this rather than wsj_pal(), so that a deprecation warning is attributed to the user's call of the
# scale, not to the package: lifecycle stays quiet about calls that come from inside a package.
wsj_discrete_pal <- function(palette, user_env = rlang::caller_env(2), call = rlang::caller_env()) {
  palettes <- wsj_data()$palettes
  check_wsj_palette_name(palette, wsj_current_palettes(), names(palettes), call = call)
  warn_deprecated_wsj_palette(palette, user_env = user_env)

  colors <- unname(palettes[[palette]]$value)
  if (palette %in% wsj_shade_families) {
    return(wsj_shade_pal(colors))
  }
  f <- manual_pal_checked(colors)
  attr(f, "max_n") <- length(colors)
  f
}

# The hue families that the charts draw in several shades.
wsj_shade_families <- c("blues", "greens", "reds", "golds", "oranges")

# Past seven shades of one hue, neighbors are too close to tell apart. A house limit, not a measurement.
wsj_shade_max_n <- 7L

wsj_shade_pal <- function(colors) {
  fun <- function(n) {
    check_pal_n(n, wsj_shade_max_n)
    shades <- wsj_shades(colors, min(n, wsj_shade_max_n))
    c(shades, rep(NA_character_, max(n - wsj_shade_max_n, 0L)))
  }
  f <- scales::new_discrete_palette(fun, "colour", wsj_shade_max_n)
  attr(f, "max_n") <- wsj_shade_max_n
  f
}

# The measured shades come first and are never altered. Past them, the shades follow the charts' own rule: RGB tints.
# A 55% tint of the lightest shade extrapolates the ramp, as each light shade is a 55% tint of its mid shade, and then
# each new shade is the RGB midpoint of the widest remaining gap. The ramp stops at the darkest shade: the charts have
# no rule for going darker, since navy and dark green are swatches of their own rather than tints.
wsj_shades <- function(colors, n) {
  if (n <= length(colors)) {
    return(colors[seq_len(n)])
  }
  steps <- t(grDevices::col2rgb(colors))
  steps <- rbind(steps, 255 - 0.55 * (255 - steps[nrow(steps), ]))
  while (nrow(steps) < n) {
    gap <- which.max(rowSums(diff(steps)^2))
    midpoint <- (steps[gap, ] + steps[gap + 1L, ]) / 2
    steps <- rbind(steps[seq_len(gap), , drop = FALSE], midpoint, steps[-seq_len(gap), , drop = FALSE])
  }
  # rgb() truncates at this maximum; the charts' tints round.
  tolower(grDevices::rgb(round(steps), maxColorValue = 255))
}

# Palettes carried over from before the 8.0.0 redesign. None has a replacement with the same colors.
wsj_deprecated_palettes <- c("rgby", "red_green", "black_green", "dem_rep", "colors6")

wsj_current_palettes <- function() {
  setdiff(names(wsj_data()$palettes), wsj_deprecated_palettes)
}

warn_deprecated_wsj_palette <- function(palette, user_env) {
  if (!palette %in% wsj_deprecated_palettes) {
    return(invisible())
  }
  deprecate_soft(
    when = "8.0.0",
    what = I(sprintf("The %s palette of `wsj_pal()`", encodeString(palette, quote = "\""))),
    details = c(
      "This palette has no like-for-like replacement.",
      i = paste0(
        "The current palettes are ",
        toString(encodeString(wsj_current_palettes(), quote = "\"")),
        "."
      ),
      i = "They use different colors, so switching will change the plot."
    ),
    user_env = user_env
  )
  invisible()
}

#' Wall Street Journal color and fill scales
#'
#' Discrete color and fill scales using [wsj_pal()]. These scales should be
#' used with [theme_wsj()].
#'
#' @inheritParams ggplot2::scale_colour_hue
#' @inheritParams wsj_pal
#' @family wsj
#' @rdname scale_wsj
#' @returns A ggplot2 scale object.
#' @export
#' @example inst/examples/ex-scale_wsj.R
scale_colour_wsj <- function(palette = "categorical", ...) {
  discrete_scale("colour", palette = wsj_discrete_pal(palette, rlang::caller_env(), rlang::current_env()), ...)
}

#' @rdname scale_wsj
#' @export
scale_color_wsj <- scale_colour_wsj

#' @rdname scale_wsj
#' @export
scale_fill_wsj <- function(palette = "categorical", ...) {
  discrete_scale("fill", palette = wsj_discrete_pal(palette, rlang::caller_env(), rlang::current_env()), ...)
}

# Checks that `palette` is one string naming a palette in `accepted`; the error lists only `listed`, so deprecated
# palettes still resolve without being advertised.
check_wsj_palette_name <- function(palette, listed, accepted = listed, call = rlang::caller_env()) {
  if (!rlang::is_string(palette)) {
    cli::cli_abort("{.arg palette} must be a string, not {.obj_type_friendly {palette}}.", call = call)
  }
  if (!palette %in% accepted) {
    cli::cli_abort("{.arg palette} must be one of {.val {listed}}, not {.val {palette}}.", call = call)
  }
  invisible()
}

#' Wall Street Journal axis labels
#'
#' Labels a continuous axis the way published Wall Street Journal charts do:
#' the unit symbol is printed once, on the topmost break, and every other break
#' is left bare. A y axis then reads `$120`, `110`, `100` rather than repeating
#' the symbol on every tick.
#'
#' The symbol goes on the largest break, whatever the order of `breaks`. That
#' is the topmost label on an ordinary y axis. A label function can't see the
#' scale's transformation, so on a reversed axis (`scale_y_reverse()`) use
#' `top = "smallest"` to keep the symbol on the topmost label.
#'
#' The charts right-align the y labels on their numbers and let the unit hang
#' outside the column: `8%` over `6` puts the `8` above the `6` and the `%`
#' out toward the plot, and `$120` over `100` hangs the `$` to the left.
#' [theme_wsj()] right-aligns the labels, which hangs a prefix by itself; with
#' `hang = TRUE` every other label carries an invisible copy of the suffix, so
#' the suffix hangs too.
#'
#' @param prefix A string, the symbol placed before the largest break's label,
#'   such as `"$"`.
#' @param suffix A string, the symbol placed after the largest break's label,
#'   such as `"%"`.
#' @param drop_lowest If `TRUE`, blanks the bottom break, the one at the
#'   other end of the axis from `top`. Some WSJ charts omit it where the axis
#'   meets the panel edge; most print it, so the default is `FALSE`.
#' @param hang If `TRUE` (the default), hangs the suffix past the right edge of
#'   the other labels. The labels are then returned as plotmath expressions, so
#'   use `hang = FALSE` for text that is not an axis label, or on an x axis.
#'   With no `suffix` there is nothing to hang, and the labels look the same
#'   either way.
#' @param top Which break is drawn at the top of the axis and gets the unit:
#'   `"largest"` (the default) for an ordinary axis, or `"smallest"` for a
#'   reversed one, such as `scale_y_reverse()`.
#' @param ... Passed to [scales::label_comma()], for example `accuracy`. They
#'   must be named, and an argument that `label_comma()` does not take is an
#'   error.
#' @returns A function suitable for a scale's `labels` argument. It returns an
#'   expression vector when `hang` is `TRUE` and a character vector when it is
#'   `FALSE`.
#' @family wsj
#' @examples
#' library("ggplot2")
#' p <- ggplot(economics, aes(date, psavert)) +
#'   geom_line() +
#'   theme_wsj()
#' p + scale_y_continuous(labels = wsj_label(suffix = "%"))
#' @export
wsj_label <- function(
  ...,
  prefix = "",
  suffix = "",
  drop_lowest = FALSE,
  hang = TRUE,
  top = c("largest", "smallest")
) {
  check_wsj_label_dots(...)
  rlang::check_string(prefix)
  rlang::check_string(suffix)
  rlang::check_bool(drop_lowest)
  rlang::check_bool(hang)
  top_end <- rlang::arg_match(top)
  format_break <- scales::label_comma(...)
  # Breaks ordered by how high they are drawn, so `which.max()` finds the top.
  height <- if (top_end == "largest") identity else function(x) -x

  function(breaks) {
    labels <- format_break(breaks)
    usable <- which(is.finite(breaks))
    at_top <- usable[which.max(height(breaks[usable]))]
    labels[at_top] <- paste0(prefix, labels[at_top], suffix)
    if (drop_lowest) {
      at_bottom <- usable[which.min(height(breaks[usable]))]
      if (!identical(at_bottom, at_top)) {
        labels[at_bottom] <- ""
      }
    }
    if (!hang) {
      return(labels)
    }
    wsj_hang_suffix(labels, suffix, at_top)
  }
}

# Always an expression, suffix or not and breaks or not, so the type of wsj_label()'s result depends on `hang` alone.
# phantom() takes the suffix's width without drawing it.
wsj_hang_suffix <- function(labels, suffix, top) {
  as.expression(lapply(seq_along(labels), function(i) {
    if (is.na(labels[i]) || i %in% top || !nzchar(suffix)) {
      return(labels[i])
    }
    bquote(.(labels[i]) * phantom(.(suffix)))
  }))
}

# label_comma() hands unknown arguments on to format(), which ignores them, so a misspelling of `suffix` would leave the
# axis without its unit and no error. `wsj_label()` takes `prefix` and `suffix` itself.
check_wsj_label_dots <- function(..., call = rlang::caller_env()) {
  dots <- list(...)
  if (!length(dots)) {
    return(invisible())
  }
  accepted <- setdiff(
    union(names(formals(scales::label_comma)), names(formals(scales::number))),
    c("x", "prefix", "suffix", "...")
  )
  check_dots_named(..., call = call)
  given <- names(dots)
  unknown <- setdiff(given, accepted)
  if (length(unknown)) {
    cli::cli_abort(
      c(
        "Arguments in {.arg ...} must be arguments of {.fn scales::label_comma}.",
        x = "Unknown: {.arg {unknown}}."
      ),
      call = call
    )
  }
  invisible()
}

#' Wall Street Journal year labels
#'
#' Labels a time axis the way Wall Street Journal charts do: the first year in
#' full and the rest abbreviated with an apostrophe, so an axis reads `2011`,
#' `'12`, `'13`.
#'
#' WSJ charts usually set each label just right of a tick that marks the start
#' of the year, rather than centered under it. Get that with
#' `theme(axis.text.x = element_text(hjust = 0))`.
#'
#' Each break is labeled with its year alone, so set the breaks at the starts
#' of years: breaks every month would repeat each year. Numeric breaks are
#' rounded to the nearest year, so `2010.4` is labeled as `2010`. Missing and
#' infinite breaks are labeled `NA`.
#'
#' @returns A function suitable for a scale's `labels` argument. It accepts
#'   `Date` and `POSIXt` breaks, or years as numbers, and returns a character
#'   vector of labels: the earliest year in full, the others abbreviated, and
#'   `NA` for a missing break.
#' @family wsj
#' @examples
#' library("ggplot2")
#' ggplot(economics, aes(date, unemploy / 1000)) +
#'   geom_line(colour = wsj_pal()(1)) +
#'   scale_x_date(
#'     breaks = as.Date(paste0(seq(1970, 2010, by = 10), "-01-01")),
#'     labels = wsj_year_label()
#'   ) +
#'   theme_wsj() +
#'   theme(axis.text.x = element_text(hjust = 0))
#' @export
wsj_year_label <- function() {
  function(x) {
    year <- if (inherits(x, c("Date", "POSIXt"))) {
      as.integer(format(x, "%Y"))
    } else {
      # as.integer() warns on Inf; an infinite break has no year.
      x[!is.finite(x)] <- NA
      as.integer(round(x))
    }
    labels <- ifelse(is.na(year), NA_character_, sprintf("'%02d", year %% 100L))
    if (!all(is.na(year))) {
      first <- which.min(year)
      labels[first] <- as.character(year[first])
    }
    labels
  }
}

#' Wall Street Journal alternating bands
#'
#' Shades every other interval between the y-axis breaks, starting from the
#' lowest, as Wall Street Journal charts of 2011 and 2012 did in place of
#' dotted reference rules. Add it before the data layers so it draws behind
#' them, and drop the rules with `theme_wsj(rules = "none")`.
#'
#' The bands follow the breaks of the y scale, so set the breaks on the scale
#' rather than on the layer. On a reversed scale they start from the lowest
#' break on the panel. Only Cartesian coordinates are supported, and not
#' flipped ones: under `coord_flip()` or `coord_polar()` the layer is an error.
#'
#' The charts shade a recession or another period behind the data in the same
#' tint. Draw such a band with `annotate("rect", ...)` and
#' `fill = ggthemes_data$wsj$bands[["ivory"]]`, or the band of another field.
#'
#' @param paper A string, the field the bands sit on, which sets the band
#'   color: `"ivory"` (`#efe4c9`), the default, `"gray"` (`#dddddd`) or
#'   `"pale_blue"` (`#d7e4ee`), all measured on published charts.
#' @param fill A color for the bands. If `NULL`, the default, `paper` sets it.
#' @returns A ggplot2 layer.
#' @family wsj
#' @examples
#' library("ggplot2")
#' ggplot(economics, aes(date, psavert)) +
#'   geom_wsj_bands() +
#'   geom_line(colour = wsj_pal()(1)) +
#'   scale_y_continuous(labels = wsj_label(suffix = "%")) +
#'   theme_wsj(rules = "none")
#' @export
geom_wsj_bands <- function(paper = c("ivory", "gray", "pale_blue"), fill = NULL) {
  paper <- rlang::arg_match(paper)
  if (is.null(fill)) {
    fill <- wsj_data()$bands[[paper]]
  }
  check_wsj_colours(fill, 1L)
  layer(
    data = data.frame(x = NA),
    mapping = NULL,
    stat = ggplot2::StatIdentity,
    geom = GeomWsjBands,
    position = ggplot2::PositionIdentity,
    show.legend = FALSE,
    inherit.aes = FALSE,
    params = list(fill = fill)
  )
}

# nolint start: object_name_linter
GeomWsjBands <- ggplot2::ggproto(
  "GeomWsjBands",
  ggplot2::Geom,
  draw_panel = function(data, panel_params, coord, fill = "#efe4c9") {
    if (!inherits(coord, "CoordCartesian") || inherits(coord, "CoordFlip")) {
      cli::cli_abort(
        "{.fn geom_wsj_bands} needs Cartesian coordinates that are not flipped, not {.cls {class(coord)[[1]]}}.",
        call = NULL
      )
    }
    y <- wsj_break_positions(panel_params)
    y <- sort(y[is.finite(y)])
    if (length(y) < 2L) {
      return(grid::nullGrob())
    }
    lower <- y[seq(1L, length(y) - 1L, by = 2L)]
    upper <- y[seq(2L, length(y), by = 2L)]
    grid::rectGrob(
      x = 0,
      width = 1,
      y = lower,
      height = upper - lower,
      just = c("left", "bottom"),
      gp = gpar(fill = fill, col = NA)
    )
  }
)
# nolint end: object_name_linter

# Positions of the major y breaks in [0, 1] panel units.
wsj_break_positions <- function(panel_params) {
  if (is.function(panel_params$y$break_positions)) {
    panel_params$y$break_positions()
  } else {
    panel_params$y.major
  }
}

#' Wall Street Journal number callouts
#'
#' Marks a value the way Wall Street Journal charts do: the value, often with
#' its date, in bold type inside a filled box or circle, with a triangular tail
#' pointing at the data point. Of 84 charts with callouts in 2011--2014, 83
#' marked the latest value and 83 had a tail; 48 were black with white type and
#' 29 yellow with black type. They are rare after mid-2013.
#'
#' The callout sits `nudge_x` and `nudge_y` points from the data point, so the
#' tail keeps its length whatever the scales. A callout near the edge of the
#' panel is clipped unless the coordinate system is set with
#' `coord_cartesian(clip = "off")`.
#'
#' @param x,y The position of the data point the tail points at, in data
#'   units. Give several to draw several callouts; `x`, `y` and `label` must
#'   have the same length, or length 1.
#' @param label A character vector, the text of each callout, with no missing
#'   values. Use `"\n"` for a second line, as in `"2Q:\n0.7%"`.
#' @param fill The fill of the callout. One of:
#'   * `"black"`, the default.
#'   * `"yellow"`: `#ffe03d`, measured on published charts.
#'   * Any other color. The few callouts that are neither black nor yellow take
#'     the color of the series they mark or another shade of the palette, such
#'     as the mid steel blue `wsj_pal("blues")(3)[2]`.
#' @param colour The color of the text. If `NULL`, the default, the text is
#'   white on a dark fill and black on a light one.
#' @param shape The shape of the callout. One of:
#'   * `"rectangle"`, the default.
#'   * `"rounded"`: a box with slightly rounded corners.
#'   * `"circle"`.
#' @param nudge_x,nudge_y Numbers, the offset of the callout's center from the
#'   data point, in points.
#' @param size A number, the text size in mm, as for [ggplot2::geom_text()].
#' @param family A string, the font family of the text.
#' @param padding A number, the space between the text and the edge of the
#'   shape, in points.
#' @param tail_width A number, half the width of the tail where it leaves the
#'   shape, in points.
#' @param facets A named list of faceting-variable values, to draw the layer in
#'   one panel only, as in `facets = list(panel = "Taiwan")`. If `NULL`, the
#'   default, the layer is drawn in every panel. The names must be faceting
#'   variables of the plot and the values must match its panels: a value no
#'   panel has adds a panel of its own. If the faceting variable is a factor,
#'   pass a factor with the same levels: a plain string makes ggplot2 sort the
#'   panels.
#' @returns A ggplot2 layer.
#' @family wsj
#' @examples
#' library("ggplot2")
#' d <- data.frame(quarter = 1:6, change = c(-7.9, -1.3, 6.8, 0.3, 5.2, 0.7))
#' ggplot(d, aes(quarter, change)) +
#'   geom_col(aes(fill = change >= 0), width = 0.95) +
#'   geom_hline(yintercept = 0) +
#'   geom_wsj_callout(
#'     6, 0.7, "2Q:\n0.7%",
#'     shape = "rounded", nudge_x = -6, nudge_y = 30
#'   ) +
#'   scale_fill_manual(values = rev(wsj_pal("direction")(2)), guide = "none") +
#'   scale_y_continuous(labels = wsj_label(suffix = "%")) +
#'   coord_cartesian(clip = "off") +
#'   theme_wsj()
#'
#' # A yellow circle on the last point of a line
#' rate <- data.frame(year = 2009:2012, value = c(2, 2, 3.25, 3))
#' ggplot(rate, aes(year, value)) +
#'   geom_step(colour = wsj_pal("blues")(1)) +
#'   geom_wsj_callout(
#'     2012, 3, "3.0%",
#'     fill = "yellow", shape = "circle", nudge_x = -14, nudge_y = -22
#'   ) +
#'   theme_wsj()
#' @export
geom_wsj_callout <- function(
  x,
  y,
  label,
  fill = "black",
  colour = NULL,
  shape = c("rectangle", "rounded", "circle"),
  nudge_x = -12,
  nudge_y = 16,
  size = 3.2,
  family = "",
  padding = 3,
  tail_width = 3,
  facets = NULL
) {
  shape <- rlang::arg_match(shape)
  check_wsj_colours(fill, 1L)
  if (!is.null(colour)) {
    check_wsj_colours(colour, 1L)
  }
  if (!is.character(label) || anyNA(label)) {
    cli::cli_abort("{.arg label} must be a character vector with no missing values, not {.obj_type_friendly {label}}.")
  }
  check_wsj_lengths(x = x, y = y, label = label)
  rlang::check_number_decimal(nudge_x)
  rlang::check_number_decimal(nudge_y)
  rlang::check_number_decimal(size, min = 0)
  rlang::check_number_decimal(padding, min = 0)
  rlang::check_number_decimal(tail_width, min = 0)
  rlang::check_string(family)
  data <- wsj_facet_data(data.frame(x = x, y = y, label = label, stringsAsFactors = FALSE), facets)
  fills <- wsj_data()$callout
  if (fill %in% names(fills)) {
    fill <- fills[[fill]]
  }
  if (is.null(colour)) {
    channels <- grDevices::col2rgb(fill)[, 1] / 255
    colour <- if (sum(c(0.299, 0.587, 0.114) * channels) > 0.5) "#000000" else "#ffffff"
  }
  layer(
    data = data,
    mapping = aes(x = .data$x, y = .data$y, label = .data$label),
    stat = ggplot2::StatIdentity,
    geom = GeomWsjCallout,
    position = ggplot2::PositionIdentity,
    show.legend = FALSE,
    inherit.aes = FALSE,
    params = list(
      fill = fill,
      colour = colour,
      shape = shape,
      nudge_x = nudge_x,
      nudge_y = nudge_y,
      size = size,
      family = family,
      padding = padding,
      tail_width = tail_width
    )
  )
}

# nolint start: object_name_linter
GeomWsjCallout <- ggplot2::ggproto(
  "GeomWsjCallout",
  ggplot2::Geom,
  required_aes = c("x", "y", "label"),
  draw_panel = function(
    data,
    panel_params,
    coord,
    fill = "#000000",
    colour = "#ffffff",
    shape = "rectangle",
    nudge_x = -12,
    nudge_y = 16,
    size = 3.2,
    family = "",
    padding = 3,
    tail_width = 3
  ) {
    coords <- coord$transform(data, panel_params)
    grobs <- lapply(seq_len(nrow(coords)), function(i) {
      wsj_callout_grob(
        coords$x[i],
        coords$y[i],
        coords$label[i],
        fill = fill,
        colour = colour,
        shape = shape,
        nudge_x = nudge_x,
        nudge_y = nudge_y,
        fontsize = size * ggplot2::.pt,
        family = family,
        padding = padding,
        tail_width = tail_width
      )
    })
    gTree(children = do.call(gList, grobs))
  }
)
# nolint end: object_name_linter

# One callout: the tail, then the shape over its base, then the text. Positions
# are the data point in npc plus offsets in points, so the callout keeps its
# size and distance when the plot is resized.
wsj_callout_grob <- function(
  x,
  y,
  label,
  fill,
  colour,
  shape,
  nudge_x,
  nudge_y,
  fontsize,
  family,
  padding,
  tail_width
) {
  ax <- unit(x, "npc")
  ay <- unit(y, "npc")
  cx <- ax + unit(nudge_x, "pt")
  cy <- ay + unit(nudge_y, "pt")
  gp_fill <- gpar(fill = fill, col = NA)
  label_grob <- grid::textGrob(
    label,
    x = cx,
    y = cy,
    gp = gpar(col = colour, fontsize = fontsize, fontface = "bold", fontfamily = family, lineheight = 0.9)
  )
  box_width <- grid::grobWidth(label_grob) + unit(2 * padding, "pt")
  box_height <- grid::grobHeight(label_grob) + unit(2 * padding, "pt")
  shape_grob <- switch(
    shape,
    rectangle = grid::rectGrob(cx, cy, box_width, box_height, gp = gp_fill),
    rounded = grid::roundrectGrob(cx, cy, box_width, box_height, r = unit(3, "pt"), just = "centre", gp = gp_fill),
    circle = grid::circleGrob(cx, cy, r = 0.5 * max(box_width, box_height), gp = gp_fill)
  )
  # The tail's base straddles the center of the shape, at right angles to the
  # line from the center to the data point; the shape covers all but its tip.
  len <- sqrt(nudge_x^2 + nudge_y^2)
  if (len == 0) {
    return(gTree(children = gList(shape_grob, label_grob)))
  }
  px <- unit(tail_width * nudge_y / len, "pt")
  py <- unit(-tail_width * nudge_x / len, "pt")
  tail_grob <- grid::polygonGrob(
    x = grid::unit.c(ax, cx + px, cx - px),
    y = grid::unit.c(ay, cy + py, cy - py),
    gp = gp_fill
  )
  gTree(children = gList(tail_grob, shape_grob, label_grob))
}

#' Wall Street Journal threshold areas
#'
#' Fills the area between a series and a threshold, in one color above it and
#' another below, as Wall Street Journal charts of purchasing managers' indexes
#' and business sentiment do: green above 50 for expansion and red below for
#' contraction. Where the series crosses the threshold between two
#' observations, the crossing is interpolated, so the two fills meet at the
#' threshold and do not overlap.
#'
#' The layer draws only the fills. Draw the series over it with
#' `geom_line(colour = "black")` and the threshold with `geom_hline()`, and
#' label the two directions with [geom_wsj_direction_bar()].
#'
#' A missing `y` breaks the fill: each run of observations between missing
#' values is filled on its own, and the gap is left empty. A row with a missing
#' `x` has no place on the axis, so it is dropped and the fill runs across it.
#'
#' The threshold is part of the layer's range, so the y scale always reaches
#' it, as it reaches the intercept of `geom_hline()`.
#'
#' # Aesthetics
#'
#' `geom_wsj_threshold()` requires `x` and `y`. Its stat computes `ymin`,
#' `ymax` and `threshold`; the fill colors are set with `fill`, not mapped.
#'
#' @param mapping Aesthetic mappings made with [ggplot2::aes()].
#' @param data The data for the layer. If `NULL`, the default, it is the plot's
#'   data.
#' @param threshold A number, the value that divides the two sides, in data
#'   units.
#' @param fill Two colors, for above the threshold and then below. If `NULL`,
#'   the default, these are the mid green and mid red that the charts used from
#'   2012.
#' @param alpha A number between 0 and 1, the opacity of the fills.
#' @param na.rm Not used: a missing `y` always breaks the fill. Kept for
#'   consistency with other geoms.
#' @param show.legend If `FALSE`, the default, the layer has no legend key. The
#'   fills are set on the layer, not mapped, so a key would be gray.
#' @param inherit.aes If `TRUE`, the default, the layer also uses the plot's
#'   aesthetics.
#' @returns A ggplot2 layer.
#' @family wsj
#' @example inst/examples/ex-geom_wsj_threshold.R
#' @export
geom_wsj_threshold <- function(
  mapping = NULL,
  data = NULL,
  threshold = 0,
  fill = NULL,
  alpha = 1,
  na.rm = FALSE, # nolint: object_name_linter
  show.legend = FALSE, # nolint: object_name_linter
  inherit.aes = TRUE # nolint: object_name_linter
) {
  rlang::check_number_decimal(threshold, allow_infinite = FALSE)
  fill <- fill %||% wsj_threshold_fill()
  check_wsj_colours(fill, 2L)
  layer(
    data = data,
    mapping = mapping,
    stat = StatWsjThreshold,
    geom = GeomWsjThreshold,
    position = ggplot2::PositionIdentity,
    show.legend = show.legend,
    inherit.aes = inherit.aes,
    params = list(threshold = threshold, fill = fill, alpha = alpha, na.rm = na.rm)
  )
}

# Puts the threshold on the y scale, as geom_hline() does its intercept: transformed with the data, so the fills are
# right on a log or reversed scale, and in the `ymin` and `ymax` the scale trains on, so the panel takes it in.
# nolint start: object_name_linter
StatWsjThreshold <- ggplot2::ggproto(
  "StatWsjThreshold",
  ggplot2::Stat,
  # No required aesthetics, so the stat keeps missing values for the geom to break its fills at.
  compute_panel = function(data, scales, threshold = 0) {
    threshold <- scales$y$transform(threshold)
    data$threshold <- threshold
    data$ymin <- pmin(data$y, threshold)
    data$ymax <- pmax(data$y, threshold)
    data
  }
)
# nolint end: object_name_linter

# nolint start: object_name_linter
GeomWsjThreshold <- ggplot2::ggproto(
  "GeomWsjThreshold",
  ggplot2::Geom,
  required_aes = c("x", "y"),
  draw_key = ggplot2::draw_key_rect,
  # Keep missing values until draw time, as geom_area() does, so the fills break at them.
  handle_na = function(self, data, params) {
    data
  },
  draw_group = function(data, panel_params, coord, fill, alpha = 1) {
    threshold <- data$threshold[[1L]]
    data <- data[order(data$x), , drop = FALSE]
    data <- data[is.finite(data$x), , drop = FALSE]
    # Each run of observations between missing values is filled on its own, not joined across the gap.
    present <- is.finite(data$y)
    runs <- split(data[present, , drop = FALSE], cumsum(!present)[present])
    grobs <- lapply(runs, function(run) {
      if (nrow(run) < 2L) {
        return(NULL)
      }
      xy <- wsj_threshold_crossings(run$x, run$y, threshold)
      side <- function(y, colour) {
        corners <- data.frame(x = c(xy$x, rev(xy$x)), y = c(y, rep(threshold, length(y))))
        corners <- coord$transform(corners, panel_params)
        grid::polygonGrob(
          corners$x,
          corners$y,
          default.units = "native",
          gp = gpar(fill = scales::alpha(colour, alpha), col = NA)
        )
      }
      gList(side(pmax(xy$y, threshold), fill[[1]]), side(pmin(xy$y, threshold), fill[[2]]))
    })
    grobs <- Filter(Negate(is.null), grobs)
    if (!length(grobs)) {
      return(grid::nullGrob())
    }
    do.call(gList, unlist(grobs, recursive = FALSE))
  }
)
# nolint end: object_name_linter

# The mid shades of the green and red families: the threshold fills are lighter than the "direction" palette's red.
wsj_threshold_fill <- function() {
  palettes <- wsj_data()$palettes
  c(palettes$greens$value[[2L]], palettes$reds$value[[2L]])
}

# Checks that `x` holds `n` valid colors. col2rgb()'s own error does not name the argument.
check_wsj_colours <- function(x, n, arg = rlang::caller_arg(x), call = rlang::caller_env()) {
  if (!is.character(x)) {
    cli::cli_abort("{.arg {arg}} must be {n} color{?s}, not {.obj_type_friendly {x}}.", call = call)
  }
  if (length(x) != n) {
    cli::cli_abort("{.arg {arg}} must be {n} color{?s}, not {length(x)}.", call = call)
  }
  valid <- vapply(
    x,
    function(colour) tryCatch(is.matrix(grDevices::col2rgb(colour)), error = function(e) FALSE),
    logical(1)
  )
  if (!all(valid)) {
    cli::cli_abort("{.arg {arg}} must hold color names or hex strings, not {.val {x[!valid]}}.", call = call)
  }
  invisible()
}

# Checks that the vectors passed as `...` have one common length, or length 1, so they make one data frame.
check_wsj_lengths <- function(..., call = rlang::caller_env()) {
  sizes <- lengths(list(...))
  n <- max(sizes)
  bad <- names(sizes)[!sizes %in% c(1L, n)]
  if (length(bad)) {
    cli::cli_abort(
      c(
        "{.arg {names(sizes)}} must have the same length, or length 1.",
        x = "{.arg {bad[[1]]}} has length {sizes[[bad[[1]]]]}; the longest has length {n}."
      ),
      call = call
    )
  }
  invisible()
}

# Adds a point at the threshold wherever the series crosses it between two observations.
wsj_threshold_crossings <- function(x, y, threshold) {
  d <- y - threshold
  i <- which(d[-length(d)] * d[-1L] < 0)
  xc <- x[i] + (threshold - y[i]) * (x[i + 1L] - x[i]) / (y[i + 1L] - y[i])
  out_x <- c(x, xc)
  out_y <- c(y, rep(threshold, length(xc)))
  o <- order(out_x)
  list(x = out_x[o], y = out_y[o])
}

#' Wall Street Journal direction bars
#'
#' Labels the two sides of a threshold with arrows beside the panel, as Wall
#' Street Journal charts do: a green arrow pointing up from the threshold,
#' "Expanding", and a red one pointing down, "Contracting", each word written
#' along its arrow. An optional title, such as "SENTIMENT", sits between them at
#' the threshold.
#'
#' The bar is drawn outside the panel, so the plot needs
#' `coord_cartesian(clip = "off")` and a wide enough margin on that side.
#' On the left it has to clear the y labels: raise `offset` until it does.
#' Multi-panel WSJ charts draw the bar once, beside the first panel; use
#' `facets` to do the same.
#'
#' The threshold is part of the layer's data, so the y scale always reaches
#' it, as it does for [geom_wsj_threshold()].
#'
#' @inheritParams geom_wsj_threshold
#' @inheritParams geom_wsj_callout
#' @param labels Two strings, the labels above the threshold and then below.
#' @param title A string set between the arrows at the threshold. If `NULL`,
#'   the default, there is none.
#' @param side A string, the side of the panel to draw the bar on: `"right"`,
#'   the default, or `"left"`.
#' @param fill Two colors, for the upper arrow and then the lower. If `NULL`,
#'   the default, these are the fills of [geom_wsj_threshold()].
#' @param width A number, the width of the bar, in points.
#' @param offset A number, the distance from the edge of the panel to the bar,
#'   in points.
#' @returns A ggplot2 layer.
#' @family wsj
#' @example inst/examples/ex-geom_wsj_threshold.R
#' @export
geom_wsj_direction_bar <- function(
  threshold = 0,
  labels = c("Expanding", "Contracting"),
  title = NULL,
  side = c("right", "left"),
  fill = NULL,
  width = 11,
  offset = 4,
  size = 2.8,
  family = "",
  facets = NULL
) {
  side <- rlang::arg_match(side)
  rlang::check_number_decimal(threshold, allow_infinite = FALSE)
  fill <- fill %||% wsj_threshold_fill()
  check_wsj_colours(fill, 2L)
  if (!is.character(labels) || length(labels) != 2L || anyNA(labels)) {
    cli::cli_abort("{.arg labels} must be 2 strings, above and then below, not {.obj_type_friendly {labels}}.")
  }
  rlang::check_string(title, allow_null = TRUE)
  rlang::check_number_decimal(width, min = 0)
  rlang::check_number_decimal(offset)
  rlang::check_number_decimal(size, min = 0)
  rlang::check_string(family)
  layer(
    data = wsj_facet_data(data.frame(y = threshold), facets),
    mapping = aes(y = .data$y),
    stat = ggplot2::StatIdentity,
    geom = GeomWsjDirectionBar,
    position = ggplot2::PositionIdentity,
    show.legend = FALSE,
    inherit.aes = FALSE,
    params = list(
      labels = labels,
      title = title,
      side = side,
      fill = fill,
      width = width,
      offset = offset,
      size = size,
      family = family
    )
  )
}

# nolint start: object_name_linter
GeomWsjDirectionBar <- ggplot2::ggproto(
  "GeomWsjDirectionBar",
  ggplot2::Geom,
  required_aes = "y",
  draw_panel = function(
    data,
    panel_params,
    coord,
    labels = c("Expanding", "Contracting"),
    title = NULL,
    side = "right",
    fill,
    width = 11,
    offset = 4,
    size = 2.8,
    family = ""
  ) {
    y0 <- coord$transform(data.frame(x = NA_real_, y = data$y[1]), panel_params)$y
    gTree(
      y0 = min(max(y0, 0), 1),
      labels = labels,
      title = title,
      side = side,
      fill = fill,
      width = width,
      offset = offset,
      fontsize = size * ggplot2::.pt,
      family = family,
      cl = "wsj_direction_bar"
    )
  }
)
# nolint end: object_name_linter

# The arrows are laid out at draw time, when the panel's height in points is known: an arrow whose body would run
# past its tip is cut back to the tip alone, one with no room at all is left out, and so is a label longer than its
# arrow.
#' @exportS3Method grid::makeContent
makeContent.wsj_direction_bar <- function(x) {
  pt <- function(v) unit(v, "pt")
  npc <- function(v) unit(v, "npc")
  height <- grid::convertHeight(npc(1), "pt", valueOnly = TRUE)
  width_pt <- function(grob) grid::convertWidth(grid::grobWidth(grob), "pt", valueOnly = TRUE)
  text_gp <- function(col) gpar(col = col, fontsize = x$fontsize, fontface = "bold", fontfamily = x$family)
  # The bar's left edge, in points from the panel edge.
  x0 <- if (x$side == "left") npc(0) - pt(x$offset + x$width) else npc(1) + pt(x$offset)
  x1 <- x0 + pt(x$width)
  xc <- x0 + pt(x$width / 2)
  tip <- x$width / 2
  y0 <- x$y0 * height
  # Half the gap at the threshold: the title's length, or a hairline.
  half_gap <- if (is.null(x$title)) 1 else 0.5 * width_pt(grid::textGrob(x$title, gp = text_gp("black"))) + 3

  arrow_grobs <- function(from, to, up, colour, label) {
    direction <- if (up) 1 else -1
    if ((to - from) * direction <= 0) {
      return(NULL)
    }
    tip_base <- to - direction * tip
    # Too little room for a body: draw the tip from where the arrow starts.
    if ((tip_base - from) * direction < 0) {
      tip_base <- from
    }
    arrow_grob <- grid::polygonGrob(
      x = grid::unit.c(x0, x1, x1, xc, x0),
      y = pt(c(from, from, tip_base, to, tip_base)),
      gp = gpar(fill = colour, col = NA)
    )
    # Measured unrotated: a rotated grob's width is the text's height.
    if (width_pt(grid::textGrob(label, gp = text_gp("#ffffff"))) + 4 > abs(tip_base - from)) {
      return(gList(arrow_grob))
    }
    label_grob <- grid::textGrob(label, x = xc, y = pt(0.5 * (from + tip_base)), rot = 90, gp = text_gp("#ffffff"))
    gList(arrow_grob, label_grob)
  }

  grobs <- c(
    arrow_grobs(y0 + half_gap, height, TRUE, x$fill[[1]], x$labels[[1]]),
    arrow_grobs(y0 - half_gap, 0, FALSE, x$fill[[2]], x$labels[[2]])
  )
  if (!is.null(x$title)) {
    grobs <- c(grobs, list(grid::textGrob(x$title, x = xc, y = pt(y0), rot = 90, gp = text_gp("#000000"))))
  }
  grid::setChildren(x, do.call(gList, grobs))
}

# Adds the values of faceting variables, passed as a named list, to an annotation layer's data, so that ggplot2
# draws the layer in the matching panel only.
wsj_facet_data <- function(data, facets = NULL, call = rlang::caller_env()) {
  if (!length(facets)) {
    return(data)
  }
  if (!is.list(facets) || !rlang::is_named(facets)) {
    cli::cli_abort(
      "{.arg facets} must be a list named by faceting variable, as in {.code facets = list(panel = \"A\")}.",
      call = call
    )
  }
  for (name in names(facets)) {
    value <- facets[[name]]
    if (!length(value) %in% c(1L, nrow(data))) {
      cli::cli_abort(
        "{.code facets${name}} must have length {.or {unique(c(1L, nrow(data)))}}, not {length(value)}.",
        call = call
      )
    }
    data[[name]] <- value
  }
  data
}
