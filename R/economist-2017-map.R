# Columns are referenced through the `.data` pronoun, which ggplot2 resolves
# from the data mask. The local binding exists only so that lintr's
# object_usage_linter can see where those names come from.
.data <- rlang::.data

#' Economist 2017 map colors
#'
#' The colors of *The Economist maps styleguide* (v1.2, 5 May 2017, p.4
#' and pp.7, 10-11) by the guide's own names. The guide specifies them in
#' CMYK; `ggthemes_data$economist_2017_map$swatches` has each one's CMYK and
#' its sRGB through ISO Coated v2 (FOGRA39), the same conversion as the chart
#' guide's colors.
#'
#' The groups, with the names they have in the guide:
#'
#' * `"standard"`: `"sea"`, `"land"`, `"land text"`, `"sea text"` and
#'   `"river text"`.
#' * `"focus_green"`, `"focus_orange"` and `"focus_red"`: the three sets of
#'   focus colors, "to highlight or differentiate countries and
#'   geographical areas". `"focus 1.1"` to `"focus 1.4"` are set 1's four
#'   fills, light to dark, and `"focus 1 text"` its text color; `"focus 2.1"`
#'   and the rest are set 2's, with two text colors, and set 3's likewise.
#' * `"highlight"`: `"blue"`, `"orange"`, `"red"`, `"lime"`, `"purple"` and
#'   `"green"`, "for pulling out important details and non-geographic
#'   areas".
#' * `"data_map"` and `"white_map"`: the land colors of a data-led map, and of
#'   one on a white background with no sea (p.2).
#' * `"grey"` and `"black"`: the guide's gray and black palettes.
#' * `"street"`: the background and detail colors of street-level maps
#'   (p.10).
#' * `"locator"`: the locator squares' colors (p.7).
#' * `"line"`: the colors of a few lines of p.3 and p.11.
#'
#' @param name Color names, or `NULL` for every color.
#' @param group A group of colors to choose from, or `NULL` for all.
#'
#' @return A named character vector of hex colors.
#'
#' @references
#' *The Economist maps styleguide*, v1.2, 5 May 2017 (internal; Matt McLean),
#' pp.2-4, 7, 10-11.
#'
#' @family economist 2017 maps
#' @export
#' @example inst/examples/ex-economist_2017_map_colour.R
economist_2017_map_colour <- function(name = NULL, group = NULL) {
  swatches <- ggthemes::ggthemes_data[["economist_2017_map"]][["swatches"]]
  if (!is.null(group)) {
    group <- rlang::arg_match(group, unique(swatches[["group"]]))
    swatches <- swatches[swatches[["group"]] == group, ]
  }
  colours <- stats::setNames(swatches[["value"]], swatches[["name"]])
  if (is.null(name)) {
    return(colours)
  }
  if (!is.character(name)) {
    cli::cli_abort("{.arg name} must be a character vector or {.code NULL}.")
  }
  unknown <- setdiff(name, names(colours))
  if (length(unknown)) {
    cli::cli_abort(c(
      "Unknown map {cli::qty(unknown)}colo{?u/u}r{?s} {.val {unknown}}.",
      i = "See {.code economist_2017_map_colour()} for the names."
    ))
  }
  colours[name]
}

#' @rdname economist_2017_map_colour
#' @export
economist_2017_map_color <- economist_2017_map_colour

# A colour that is either a hex or a name in the guide's swatches.
economist_2017_map_resolve <- function(x) {
  named <- !grepl("^#", x)
  x[named] <- unname(economist_2017_map_colour(x[named]))
  x
}

#' Economist 2017 map color palettes
#'
#' The categorical palettes of *The Economist maps styleguide* (v1.2, 5 May
#' 2017, p.4): the six highlight colors "for pulling out important details
#' and non-geographic areas", the three sets of four focus colors "for
#' highlighting or differentiating countries and geographical areas", and the
#' guide's gray and black palettes.
#'
#' @param set Which palette. `"highlight"` is the six highlight colors;
#'   `"focus_green"`, `"focus_orange"` and `"focus_red"` are the four fills of
#'   focus sets 1, 2 and 3, light to dark; `"grey"` and `"black"` are the
#'   guide's gray and black palettes, light to dark. See
#'   [economist_2017_map_colour()] for every color by name, including the
#'   text colors that go with each focus set.
#'
#' @return A palette function. It takes the number of colors `n` and returns
#'   a character vector of `n` hex colors, and can be used as the `palette`
#'   argument of [ggplot2::discrete_scale()].
#'
#' @references
#' *The Economist maps styleguide*, v1.2, 5 May 2017 (internal; Matt McLean),
#' p.4.
#'
#' @family economist 2017 maps
#' @export
#' @example inst/examples/ex-economist_2017_map_pal.R
economist_2017_map_pal <- function(
  set = c("highlight", "focus_green", "focus_orange", "focus_red", "grey", "black")
) {
  set <- rlang::arg_match(set)
  swatches <- ggthemes::ggthemes_data[["economist_2017_map"]][["swatches"]]
  swatches <- swatches[swatches[["group"]] == set, ]
  # A focus set's text colours are in the group, but are not fills.
  if (startsWith(set, "focus_")) {
    swatches <- swatches[grepl("^focus [0-9]\\.[0-9]$", swatches[["name"]]), ]
  }
  colors <- swatches[["value"]]
  max_n <- length(colors)
  f <- function(n) {
    check_pal_n(n, max_n)
    colors[seq_len(n)]
  }
  attr(f, "max_n") <- max_n
  f
}

# The ramp of one hue, lightest first. The guide's two combinations (p.6) join
# two ramps through their lightest steps: the first hue runs dark to light,
# the second light to dark.
economist_2017_map_ramp <- function(hue, direction = 1) {
  ramps <- lapply(
    ggthemes::ggthemes_data[["economist_2017_map"]][["sequential"]],
    function(x) x[["value"]]
  )
  ramps[["stone_green"]] <- c(rev(ramps[["stone"]]), ramps[["green"]])
  ramps[["blue_red"]] <- c(rev(ramps[["blue"]]), ramps[["red"]])
  hue <- rlang::arg_match(hue, names(ramps), error_call = rlang::caller_env())
  if (!direction %in% c(-1, 1)) {
    cli::cli_abort("{.arg direction} must be 1 or -1, not {.val {direction}}.", call = rlang::caller_env())
  }
  colors <- ramps[[hue]]
  if (direction == -1) {
    colors <- rev(colors)
  }
  colors
}

economist_2017_map_hues <- c(
  "red",
  "blue",
  "purple",
  "yellow",
  "green",
  "stone",
  "yellow_blue",
  "green_purple",
  "stone_green",
  "blue_red"
)

#' Economist 2017 map color scales
#'
#' The "colour scales" of *The Economist maps styleguide* (v1.2, 5 May 2017,
#' pp.5-6): eight ramps of six steps for choropleth maps, and the guide's two
#' combinations of two of them, for data that diverge. They are the steps of
#' a classed map, not a smooth gradient, so the guide's own maps classify
#' their data into six classes.
#'
#' `economist_2017_map_steps_pal()` picks `n` steps evenly from the ramp, so
#' it can classify into any number of classes up to the ramp's length, 6 for
#' a single hue and 12 for a combination. It is for ordered factors, such as
#' the result of [cut()]. `economist_2017_map_gradient_pal()` interpolates
#' between the steps, for continuous data.
#'
#' | `hue` | Steps |
#' |---|---|
#' | `"red"`, `"blue"`, `"purple"`, `"yellow"`, `"green"`, `"stone"` | six, light to dark |
#' | `"yellow_blue"`, `"green_purple"` | six, light to dark, passing between two hues |
#' | `"stone_green"` | twelve: stone dark to light, then green light to dark |
#' | `"blue_red"` | twelve: blue dark to light, then red light to dark |
#'
#' @param hue The ramp; see the table.
#' @param direction `1` runs low values to the first step of the ramp as
#'   listed; `-1` reverses it.
#' @param guide Type of legend. Use `"colourbar"` for a continuous color bar,
#'   or `"legend"` for a discrete legend.
#' @param ... Other arguments passed on to [ggplot2::discrete_scale()] or
#'   [ggplot2::continuous_scale()].
#'
#' @return `economist_2017_map_steps_pal()` returns a palette function of the
#'   number of classes `n`, and `economist_2017_map_gradient_pal()` one of
#'   values between 0 and 1. The scales return a ggplot2 scale object.
#'
#' @references
#' *The Economist maps styleguide*, v1.2, 5 May 2017 (internal; Matt McLean),
#' pp.5-6.
#'
#' @family economist 2017 maps
#' @export
#' @example inst/examples/ex-economist_2017_map_gradient_pal.R
economist_2017_map_steps_pal <- function(hue = "red", direction = 1) {
  colors <- economist_2017_map_ramp(hue, direction)
  max_n <- length(colors)
  f <- function(n) {
    check_pal_n(n, max_n)
    n <- min(n, max_n)
    if (n < 2) {
      return(colors[seq_len(n) * ceiling(max_n / 2)])
    }
    colors[round(seq(1, max_n, length.out = n))]
  }
  attr(f, "max_n") <- max_n
  f
}

#' @rdname economist_2017_map_steps_pal
#' @export
# nolint next: object_length_linter. Exported names follow economist_2017_map_*.
economist_2017_map_gradient_pal <- function(hue = "red", direction = 1) {
  scales::pal_gradient_n(economist_2017_map_ramp(hue, direction))
}

#' @rdname economist_2017_map_steps_pal
#' @export
# nolint next: object_length_linter. Exported names follow economist_2017_map_*.
scale_fill_economist_2017_map_d <- function(hue = "red", direction = 1, ...) {
  discrete_scale("fill", palette = economist_2017_map_steps_pal(hue, direction), ...)
}

#' @rdname economist_2017_map_steps_pal
#' @export
# nolint next: object_length_linter. Exported names follow economist_2017_map_*.
scale_colour_economist_2017_map_d <- function(hue = "red", direction = 1, ...) {
  discrete_scale("colour", palette = economist_2017_map_steps_pal(hue, direction), ...)
}

#' @rdname economist_2017_map_steps_pal
#' @export
# nolint next: object_length_linter. Exported names follow economist_2017_map_*.
scale_color_economist_2017_map_d <- scale_colour_economist_2017_map_d

#' @rdname economist_2017_map_steps_pal
#' @export
# nolint next: object_length_linter. Exported names follow economist_2017_map_*.
scale_fill_economist_2017_map_c <- function(hue = "red", direction = 1, guide = "colourbar", ...) {
  continuous_scale(
    "fill",
    palette = economist_2017_map_gradient_pal(hue, direction),
    guide = guide,
    ...
  )
}

#' @rdname economist_2017_map_steps_pal
#' @export
# nolint next: object_length_linter. Exported names follow economist_2017_map_*.
scale_colour_economist_2017_map_c <- function(hue = "red", direction = 1, guide = "colourbar", ...) {
  continuous_scale(
    "colour",
    palette = economist_2017_map_gradient_pal(hue, direction),
    guide = guide,
    ...
  )
}

#' @rdname economist_2017_map_steps_pal
#' @export
# nolint next: object_length_linter. Exported names follow economist_2017_map_*.
scale_color_economist_2017_map_c <- scale_colour_economist_2017_map_c

#' Economist 2017 map color scales for categories
#'
#' Color and fill scales for categorical data on *The Economist maps
#' styleguide*'s (v1.2, 5 May 2017) palettes, from [economist_2017_map_pal()].
#' For ordered data classed into steps, see [scale_fill_economist_2017_map_d()].
#'
#' @inheritParams economist_2017_map_pal
#' @param ... Other arguments passed on to [ggplot2::discrete_scale()].
#'
#' @return A ggplot2 scale object.
#'
#' @family economist 2017 maps
#' @export
#' @example inst/examples/ex-scale_economist_2017_map.R
scale_fill_economist_2017_map <- function(
  set = c("highlight", "focus_green", "focus_orange", "focus_red", "grey", "black"),
  ...
) {
  discrete_scale("fill", palette = economist_2017_map_pal(set), ...)
}

#' @rdname scale_fill_economist_2017_map
#' @export
# nolint next: object_length_linter. Exported names follow economist_2017_map_*.
scale_colour_economist_2017_map <- function(
  set = c("highlight", "focus_green", "focus_orange", "focus_red", "grey", "black"),
  ...
) {
  discrete_scale("colour", palette = economist_2017_map_pal(set), ...)
}

#' @rdname scale_fill_economist_2017_map
#' @export
scale_color_economist_2017_map <- scale_colour_economist_2017_map

# Lines, icons and text ---------------------------------------------------------

#' Economist 2017 map lines
#'
#' The line styles of *The Economist maps styleguide* (v1.2, 5 May 2017,
#' p.3, with p.7 and pp.10-11): national, regional, area and disputed
#' borders, rivers, lakes, roads, the coastline, naval boundaries, scale
#' lines, key boxes, label lines and arrows, and the locator squares' boxes.
#' The result is a list of aesthetics, so it can be spliced into a layer with
#' [rlang::inject()]:
#'
#' ```r
#' rlang::inject(
#'   geom_polygon(aes(long, lat, group = group), !!!economist_2017_map_line("regional_border"))
#' )
#' ```
#'
#' or passed with [do.call()]. A lake has a `fill` as well, and a layer that
#' has no such aesthetic ignores it with a warning; drop it with
#' `economist_2017_map_line("lake")[c("colour", "linewidth")]`.
#'
#' The guide's weights are in points, like the chart guide's, and scale with
#' `base_size`, like [theme_economist_2017()]'s. A dashed line's pattern is
#' set in the units R draws it in. R draws a dash in units of the line's
#' width, but of 1/96in for a line thinner than that, so a dash pattern is
#' rounded to the nearest whole unit. The guide's dotted lines, "0pt,2pt", are
#' dashes of one unit with round ends, the nearest R can draw.
#'
#' | `type` | Guide | Page |
#' |---|---|---|
#' | `"national_border"` | 0.75pt, solid, white | 3 |
#' | `"regional_border"` | 0.5pt, dashed 3pt,1pt, white | 3 |
#' | `"area_border"` | 1pt, dashed 0pt,2pt, white | 3 |
#' | `"disputed_border"` | 0.75pt, dashed 0pt,2pt, C20 K80 | 3 |
#' | `"river"` | 0.5pt, solid, C67 Y18 | 3 |
#' | `"lake"` | 0.3pt stroke C67 Y18, fill C12 | 3 |
#' | `"road"` | 2pt, solid, white, 50% opacity | 3 |
#' | `"coastline"` | 0.5pt, solid, C24 M18 Y27 K15 | 3, 11 |
#' | `"naval_boundary"` | 0.5pt, dashed 0pt,2pt, C82 Y18 K8 | 3 |
#' | `"scale"` | 0.5pt, solid, K75 | 3 |
#' | `"key_box"` | 0.5pt, C30 K50 | 3 |
#' | `"label"` | 0.5pt, solid, black | 3 |
#' | `"arrow"` | 0.5pt, solid, black | 3 |
#' | `"street_border"` | regional border, in the street-level maps' color | 10 |
#' | `"locator_box"` | 0.3pt, C30 K50 | 7 |
#' | `"locator_focus_box"` | 0.3pt, focus color 1.4, fill focus color 1.1 | 7 |
#'
#' The guide draws label lines and arrows with Illustrator's arrowheads 21
#' and 7, and the scale line with arrowhead 27. Those are not a line
#' aesthetic; draw them with [grid::arrow()].
#'
#' @param type The line; see the table.
#' @param base_size Base font size, in points, as for
#'   [theme_economist_2017()]. The weights scale with it.
#'
#' @return A list with `colour`, `linewidth`, `linetype` and `lineend`, and
#'   for a lake and the focus locator box `fill`. The road's `colour` carries
#'   its 50% opacity.
#'
#' @references
#' *The Economist maps styleguide*, v1.2, 5 May 2017 (internal; Matt McLean),
#' pp.3, 7, 10-11.
#'
#' @family economist 2017 maps
#' @export
#' @example inst/examples/ex-economist_2017_map_line.R
economist_2017_map_line <- function(
  type = c(
    "national_border",
    "regional_border",
    "area_border",
    "disputed_border",
    "river",
    "lake",
    "road",
    "coastline",
    "naval_boundary",
    "scale",
    "key_box",
    "label",
    "arrow",
    "street_border",
    "locator_box",
    "locator_focus_box"
  ),
  base_size = 10
) {
  type <- rlang::arg_match(type)
  if (!is.numeric(base_size) || length(base_size) != 1 || base_size <= 0) {
    cli::cli_abort("{.arg base_size} must be a single positive number.")
  }
  lines <- ggthemes::ggthemes_data[["economist_2017_map"]][["lines"]]
  spec <- lines[lines[["name"]] == type, ]
  k <- base_size / 10
  # nolint next: object_usage_linter. Defined in another file of the package.
  linewidth <- economist_2017_linewidth(spec[["width"]], base_size)
  colour <- economist_2017_map_resolve(spec[["colour"]])
  if (spec[["opacity"]] < 1) {
    colour <- scales::alpha(colour, spec[["opacity"]])
  }
  dashed <- !is.na(spec[["dash"]])
  out <- list(
    colour = colour,
    linewidth = linewidth,
    linetype = if (dashed) economist_2017_map_dash(spec[["dash"]], spec[["gap"]], spec[["width"]] * k, k) else 1,
    lineend = if (dashed && spec[["dash"]] == 0) "round" else "butt"
  )
  if (!is.na(spec[["fill"]])) {
    out$fill <- economist_2017_map_resolve(spec[["fill"]])
  }
  out
}

# R's dash pattern, from a dash and gap in points, for a line `width` points
# wide. R scales a dash by the line width, but not below 1/96in, which is
# 0.75pt, and a dash is one to fifteen of those units.
economist_2017_map_dash <- function(dash, gap, width, k) {
  unit <- 0.75 * max(width / 0.75, 1)
  digits <- pmin(pmax(round(c(dash, gap) * k / unit), 1), 15)
  paste(sprintf("%x", digits), collapse = "")
}

#' Economist 2017 map icons
#'
#' The city and capital icons of *The Economist maps styleguide* (v1.2, 5 May
#' 2017, p.3): a 3pt black circle for a city or town, and a 3.5pt black square
#' for a capital, each with a 0.5pt white stroke "aligned to outside". The
#' result is a list of aesthetics for [ggplot2::geom_point()], to splice in
#' with [rlang::inject()]; see [economist_2017_map_line()]. R centres a
#' point's stroke on its edge, so the shape is drawn as large as the icon and
#' its stroke together.
#'
#' @param type `"city"` or `"capital"`.
#' @param base_size Base font size, in points, as for
#'   [theme_economist_2017()]. The icons scale with it.
#'
#' @return A list with `shape`, `size`, `fill`, `colour` and `stroke`.
#'
#' @references
#' *The Economist maps styleguide*, v1.2, 5 May 2017 (internal; Matt McLean),
#' p.3.
#'
#' @family economist 2017 maps
#' @export
#' @example inst/examples/ex-economist_2017_map_icon.R
economist_2017_map_icon <- function(type = c("city", "capital"), base_size = 10) {
  type <- rlang::arg_match(type)
  if (!is.numeric(base_size) || length(base_size) != 1 || base_size <= 0) {
    cli::cli_abort("{.arg base_size} must be a single positive number.")
  }
  icons <- ggthemes::ggthemes_data[["economist_2017_map"]][["icons"]]
  spec <- icons[icons[["name"]] == type, ]
  k <- base_size / 10
  # The stroke is in lwd units, 1/96in, which is 0.75pt, and ggplot2 draws it
  # at `stroke * .stroke / 2`. The point's font size is its size and stroke.
  stroke_lwd <- spec[["stroke"]] * k / 0.75
  stroke <- stroke_lwd * 2 / ggplot2::.stroke
  # A circle's diameter is 0.75 of the font size; a square's side is
  # 2 * 0.375 * 0.886 of it (R's pch 21 and 22).
  across <- spec[["size"]] * k + spec[["stroke"]] * k
  fontsize <- across / switch(spec[["shape"]], circle = 0.75, square = 2 * 0.375 * 0.88622692545276)
  list(
    shape = switch(spec[["shape"]], circle = 21, square = 22),
    size = (fontsize - stroke_lwd) / ggplot2::.pt,
    fill = spec[["fill"]],
    colour = spec[["colour"]],
    stroke = stroke
  )
}

#' Economist 2017 map text styles
#'
#' The text styles of *The Economist maps styleguide* (v1.2, 5 May 2017, p.2)
#' for [ggplot2::geom_text()]: the type, size and color of cities, capitals,
#' nations, areas and features, provinces, rivers, seas, oceans, roads, scale
#' and source lines, and keys.
#'
#' The result is a list of aesthetics, to splice into a layer with
#' [rlang::inject()]; see [economist_2017_map_line()]. A style that is set in
#' capitals, or tracked, also needs its text changed, which an aesthetic cannot
#' do: [economist_2017_map_label()] does it.
#'
#' | `type` | Guide |
#' |---|---|
#' | `"city"` | light 7pt |
#' | `"capital"` | regular 7pt |
#' | `"nation"` | regular 6.5pt, capitals |
#' | `"nation_focus"` | bold 9pt, capitals, tracked to 400 |
#' | `"area"`, `"area_2"` | medium 6.5pt, in focus set 1 and 2's text color |
#' | `"area_focus"`, `"area_focus_2"` | medium 7pt |
#' | `"province"`, `"province_2"` | light 6.5pt |
#' | `"province_focus"`, `"province_focus_2"` | regular 7pt |
#' | `"river"` | regular italic 6.5pt |
#' | `"sea"` | light italic 6.5pt |
#' | `"ocean"` | light 6.5pt, capitals |
#' | `"road"` | medium 6.5pt |
#' | `"scale"`, `"source"` | light 6.5pt |
#' | `"key_title"` | medium 7.5pt |
#' | `"key_subtitle"` | regular 7pt |
#' | `"highlight_box"` | medium 8pt, white |
#'
#' The guide sets maps in Econ Sans Condensed, which is not publicly
#' available, so the family is the substitute [economist_2017_font()] finds.
#' ggplot2 has no light or medium weight, so they are drawn plain, as
#' [theme_economist_2017()] draws medium.
#'
#' @param type The text style; see the table.
#' @param base_size Base font size, in points, as for
#'   [theme_economist_2017()]. The sizes scale with it.
#' @param family The font family.
#' @param on_sea Use the color of the style on the sea, for the scale and
#'   source styles, which the guide sets in a lighter gray there.
#'
#' @return A list with `colour`, `size` (in mm, as [ggplot2::geom_text()]
#'   takes it), `family` and `fontface`.
#'
#' @references
#' *The Economist maps styleguide*, v1.2, 5 May 2017 (internal; Matt McLean),
#' p.2.
#'
#' @family economist 2017 maps
#' @export
#' @example inst/examples/ex-economist_2017_map_text.R
economist_2017_map_text <- function(
  type = c(
    "city",
    "capital",
    "nation",
    "nation_focus",
    "area",
    "area_focus",
    "area_2",
    "area_focus_2",
    "province",
    "province_focus",
    "province_2",
    "province_focus_2",
    "river",
    "sea",
    "ocean",
    "road",
    "scale",
    "source",
    "key_title",
    "key_subtitle",
    "highlight_box"
  ),
  base_size = 10,
  # nolint next: object_usage_linter. Defined in another file of the package.
  family = economist_2017_font(),
  on_sea = FALSE
) {
  type <- rlang::arg_match(type)
  if (!is.numeric(base_size) || length(base_size) != 1 || base_size <= 0) {
    cli::cli_abort("{.arg base_size} must be a single positive number.")
  }
  spec <- economist_2017_map_text_spec(type)
  colour <- spec[["colour"]]
  if (on_sea && !is.na(spec[["on_sea"]])) {
    colour <- spec[["on_sea"]]
  }
  bold <- spec[["weight"]] == "bold"
  italic <- spec[["italic"]]
  fontface <- if (bold && italic) {
    "bold.italic"
  } else if (bold) {
    "bold"
  } else if (italic) {
    "italic"
  } else {
    "plain"
  }
  list(
    colour = economist_2017_map_resolve(colour),
    size = spec[["size"]] * base_size / 10 / ggplot2::.pt,
    family = family,
    fontface = fontface
  )
}

economist_2017_map_text_spec <- function(type) {
  text <- ggthemes::ggthemes_data[["economist_2017_map"]][["text"]]
  text[text[["name"]] == type, ]
}

#' Set map text as the guide does
#'
#' Applies the capitals and tracking of a text style of *The Economist maps
#' styleguide* (v1.2, 5 May 2017, p.2) to its text. The guide sets nations,
#' oceans and focus nations in capitals, and tracks a focus nation's name,
#' "to 400": 0.4em between its letters. Tracking is not a text aesthetic, so
#' it is set with a thin space between the letters (two, at 400).
#'
#' @param x A character vector.
#' @inheritParams economist_2017_map_text
#'
#' @return A character vector.
#'
#' @references
#' *The Economist maps styleguide*, v1.2, 5 May 2017 (internal; Matt McLean),
#' p.2.
#'
#' @family economist 2017 maps
#' @export
#' @examples
#' economist_2017_map_label("Ukraine", "nation_focus")
#' economist_2017_map_label("Black Sea", "ocean")
economist_2017_map_label <- function(x, type = "nation") {
  type <- rlang::arg_match(
    type,
    ggthemes::ggthemes_data[["economist_2017_map"]][["text"]][["name"]]
  )
  spec <- economist_2017_map_text_spec(type)
  x <- as.character(x)
  if (spec[["case"]] == "upper") {
    x <- toupper(x)
  }
  if (spec[["tracking"]] > 0) {
    gap <- strrep("\u2009", max(1, round(spec[["tracking"]] / 200)))
    x <- vapply(
      strsplit(x, ""),
      function(chars) paste(chars, collapse = gap),
      character(1)
    )
  }
  x
}

# Projections ------------------------------------------------------------------

#' Economist 2017 map projections
#'
#' The projections *The Economist maps styleguide* (v1.2, 5 May 2017, p.12)
#' recommends: the Robinson projection for a world map, and for a country or
#' continent a conic projection specific to it.
#'
#' For standard maps at country level, the guide says to use either a Mercator
#' projection or a conic projection specific to the focus country. For larger
#' countries, countries above 60 degrees north latitude and continent-level
#' views, it says to use the specific conic projection for that view.
#'
#' The regions are in `ggthemes_data$economist_2017_map$projections`.
#'
#' | `region` | Projection | CRS |
#' |---|---|---|
#' | `"world"` | Robinson World Cylindrical | `ESRI:54030` |
#' | `"north_america"` | North America Albers Equal Area Conic | `ESRI:102008` |
#' | `"united_states"` | USA Contiguous Albers Equal Area Conic | `ESRI:102003` |
#' | `"canada"` | Canada Albers Equal Area Conic | `ESRI:102001` |
#' | `"south_america"` | South America Albers Equal Area Conic | `ESRI:102033` |
#' | `"britain"` | OSGB 1936 / British National Grid | `EPSG:27700` |
#' | `"europe"` | Europe Lambert Conformal Conic | `ESRI:102014` |
#' | `"russia"` | Asia North Lambert Conformal Conic | `ESRI:102027` |
#' | `"china"` | Asia Lambert Conformal Conic | `ESRI:102012` |
#' | `"australia"` | GDA94 / Australian Albers | `EPSG:3577` |
#'
#' @param region The region; see the table.
#' @param as `"code"` returns the EPSG or ESRI code, and `"proj"` the PROJ
#'   string. Either goes to the `crs` argument of [ggplot2::coord_sf()] (which
#'   needs the 'sf' package) or `sf::st_transform()`. The code needs the PROJ
#'   database that comes with 'sf'; the string does not.
#'
#' @return A single string.
#'
#' @references
#' *The Economist maps styleguide*, v1.2, 5 May 2017 (internal; Matt McLean),
#' p.12.
#'
#' @family economist 2017 maps
#' @export
#' @examples
#' economist_2017_map_crs("united_states")
#' economist_2017_map_crs("europe", as = "proj")
economist_2017_map_crs <- function(
  region = c(
    "world",
    "north_america",
    "united_states",
    "canada",
    "south_america",
    "britain",
    "europe",
    "russia",
    "china",
    "australia"
  ),
  as = c("code", "proj")
) {
  region <- rlang::arg_match(region)
  as <- rlang::arg_match(as)
  projections <- ggthemes::ggthemes_data[["economist_2017_map"]][["projections"]]
  projections[[switch(as, code = "crs", proj = "proj")]][projections[["region"]] == region]
}

# Theme ------------------------------------------------------------------------

#' Economist 2017 map theme
#'
#' A theme for the maps of *The Economist maps styleguide* (v1.2, 5 May 2017):
#' no axes, no gridlines, the map's colors and the chart guide's type. It
#' has the two backgrounds the guide draws:
#'
#' * `"sea"`, for location maps and data-led maps (p.2): the panel and plot
#'   are the guide's sea color, with no margin, and a legend is a key box,
#'   white with a 0.5pt C30 K50 outline (p.3), at the bottom right. There is
#'   no title: these maps are cropped to their frame and sit in an article.
#' * `"white"`, for world maps and data-led maps of one country, "cutout"
#'   maps (p.9): a white background, with no sea, and the chart guide's web
#'   title, subtitle, legend and source line. Finish it with
#'   `economist_2017_chart(p, "web")` for the red tab and rule the guide puts
#'   over it.
#'
#' Neither draws the map's own colors: a theme cannot set a layer's. Use
#' [economist_2017_map_colour()], the palettes and scales, and
#' [economist_2017_map_line()] for the layers, and [economist_2017_map_text()]
#' for the labels. For the red tab of a location map, which has no rule over
#' it, use `economist_2017_chart(p, "print")`.
#'
#' @param background `"sea"` or `"white"`; see above.
#' @inheritParams theme_economist_2017
#'
#' @return An object of class [ggplot2::theme()].
#'
#' @references
#' *The Economist maps styleguide*, v1.2, 5 May 2017 (internal; Matt McLean),
#' pp.2-3, 9.
#'
#' @family economist 2017 maps
#' @export
#' @example inst/examples/ex-theme_economist_2017_map.R
theme_economist_2017_map <- function(
  background = c("sea", "white"),
  base_size = 10,
  # nolint next: object_usage_linter. Defined in another file of the package.
  base_family = economist_2017_font()
) {
  background <- rlang::arg_match(background)
  sea <- unname(economist_2017_map_colour("sea"))
  # nolint next: object_usage_linter. Defined in another file of the package.
  ret <- theme_economist_2017("web", base_size = base_size, base_family = base_family) +
    theme(
      axis.line = element_blank(),
      axis.text = element_blank(),
      axis.title = element_blank(),
      axis.ticks = element_blank(),
      axis.ticks.length = unit(0, "pt"),
      panel.grid = element_blank(),
      panel.background = element_blank()
    )
  if (background == "white") {
    return(ret)
  }
  pt <- function(x) unit(x * base_size / 10, "pt")
  key_box <- economist_2017_map_line("key_box", base_size)
  ret +
    theme(
      panel.background = element_rect(fill = sea, colour = NA),
      plot.background = element_rect(fill = sea, colour = NA),
      plot.margin = margin(0, 0, 0, 0, "pt"),
      legend.background = element_rect(fill = "white", colour = key_box$colour, linewidth = key_box$linewidth),
      legend.margin = margin(4 * base_size / 10, 6 * base_size / 10, 4 * base_size / 10, 6 * base_size / 10, "pt"),
      legend.position = "inside",
      legend.position.inside = c(1, 0),
      legend.justification = c(1, 0),
      legend.direction = "vertical",
      legend.box.spacing = pt(0),
      legend.title.position = "top"
    )
}
