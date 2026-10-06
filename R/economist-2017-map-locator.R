# Columns are referenced through the `.data` pronoun, which ggplot2 resolves
# from the data mask. The local binding exists only so that lintr's
# object_usage_linter can see where those names come from.
.data <- rlang::.data

#' Economist 2017 map locators
#'
#' The locator squares of *The Economist maps styleguide* (v1.2, 5 May 2017,
#' p.7): a small map, 50 by 35pt, portrait or landscape, that places the main
#' map in the world. The land is the guide's locator color, C6 K12, the
#' country it is about is darker, C15 K25, and a 0.3pt box in C30 K50 frames
#' the whole. A box marks where the main map is. In the guide it is a
#' rectangle with a 0.3pt outline in its first focus color and a 50% fill of
#' the focus color's lightest, multiplied; here the fill is that color at 50%
#' opacity, which a ggplot cannot multiply.
#'
#' `economist_2017_map_locator()` draws the square as a ggplot, and
#' `annotation_economist_2017_map_locator()` places one on a map, in a
#' corner, at the guide's size in points whatever the size of the map.
#'
#' The guide's standard crops, for Europe, the Middle East, China, Asia
#' Pacific, North America, Africa and the Americas, are "adjusted as required
#' for specifics of story", so they are not here: choose `xlim` and `ylim`.
#' The guide's note is to not highlight the country on locators showing the
#' Kashmir region of India and Pakistan.
#'
#' @param land The land's polygons: an sf object, or a data frame with columns
#'   `long`, `lat` and `group`, as [ggplot2::map_data()] returns. The land is
#'   drawn in the locator color.
#' @param focus The same kind of object, of the country or countries the map
#'   is about, drawn darker; or `NULL`.
#' @param box The box that marks the main map, as `c(xmin, xmax, ymin, ymax)`
#'   in the data coordinates; or `NULL`.
#' @param xlim,ylim The locator's extent, in the data's coordinates, or in
#'   longitude and latitude for an sf object. The
#'   default is the extent of `land`.
#' @param orientation `"landscape"`, 50 by 35pt, or `"portrait"`, 35 by 50pt.
#' @param coord A [ggplot2::coord_cartesian()] or other coord, for a
#'   projected locator. The default is [ggplot2::coord_quickmap()], which
#'   keeps the land's shape and takes `xlim` and `ylim`.
#' @param corner The corner of the main map's panel to put the locator in.
#' @param margin The distance from the panel's edges, in points.
#'
#' @return `economist_2017_map_locator()` returns a ggplot, and
#'   `annotation_economist_2017_map_locator()` a ggplot2 layer.
#'
#' @references
#' *The Economist maps styleguide*, v1.2, 5 May 2017 (internal; Matt McLean),
#' pp.7-8.
#'
#' @family economist 2017 maps
#' @export
#' @example inst/examples/ex-economist_2017_map_locator.R
economist_2017_map_locator <- function(
  land,
  focus = NULL,
  box = NULL,
  xlim = NULL,
  ylim = NULL,
  orientation = c("landscape", "portrait"),
  coord = NULL
) {
  orientation <- rlang::arg_match(orientation)
  check_locator_data(land, "land")
  if (!is.null(focus)) {
    check_locator_data(focus, "focus")
    if (inherits(focus, "sf") != inherits(land, "sf")) {
      cli::cli_abort("{.arg land} and {.arg focus} must both be sf objects, or both data frames of polygons.")
    }
  }
  if (!is.null(box) && !(is.numeric(box) && length(box) == 4)) {
    cli::cli_abort("{.arg box} must be {.code c(xmin, xmax, ymin, ymax)} or {.code NULL}.")
  }
  is_sf <- inherits(land, "sf")
  if (is_sf) {
    rlang::check_installed("sf", "to draw a locator from an sf object.")
    bbox <- sf::st_bbox(sf::st_transform(land, 4326))
    xlim <- xlim %||% unname(bbox[c("xmin", "xmax")])
    ylim <- ylim %||% unname(bbox[c("ymin", "ymax")])
  } else {
    xlim <- xlim %||% range(land[["long"]], na.rm = TRUE)
    ylim <- ylim %||% range(land[["lat"]], na.rm = TRUE)
  }
  # nolint next: object_usage_linter. Defined in another file of the package.
  frame <- economist_2017_map_line("locator_box")
  layer <- function(data, fill) {
    if (is_sf) {
      ggplot2::geom_sf(data = data, fill = fill, colour = NA, inherit.aes = FALSE)
    } else {
      ggplot2::geom_polygon(
        data = data,
        mapping = ggplot2::aes(x = .data$long, y = .data$lat, group = .data$group),
        fill = fill,
        colour = NA
      )
    }
  }
  # nolint next: object_usage_linter. Defined in another file of the package.
  p <- ggplot2::ggplot() + layer(land, unname(economist_2017_map_colour("locator land")))
  if (!is.null(focus)) {
    # nolint next: object_usage_linter. Defined in another file of the package.
    p <- p + layer(focus, unname(economist_2017_map_colour("locator focus")))
  }
  if (!is.null(box)) {
    # nolint next: object_usage_linter. Defined in another file of the package.
    highlight <- economist_2017_map_line("locator_focus_box")
    p <- p +
      ggplot2::geom_rect(
        data = data.frame(xmin = box[1], xmax = box[2], ymin = box[3], ymax = box[4]),
        mapping = ggplot2::aes(xmin = .data$xmin, xmax = .data$xmax, ymin = .data$ymin, ymax = .data$ymax),
        fill = highlight$fill,
        alpha = 0.5,
        colour = highlight$colour,
        linewidth = highlight$linewidth,
        inherit.aes = FALSE
      )
  }
  if (is.null(coord)) {
    coord <- if (is_sf) {
      ggplot2::coord_sf(xlim = xlim, ylim = ylim, expand = FALSE, default_crs = sf::st_crs(4326))
    } else {
      ggplot2::coord_quickmap(xlim = xlim, ylim = ylim, expand = FALSE)
    }
  }
  p +
    coord +
    ggplot2::theme_void() +
    ggplot2::theme(
      plot.margin = ggplot2::margin(0, 0, 0, 0, "pt"),
      plot.background = ggplot2::element_rect(fill = "white", colour = frame$colour, linewidth = frame$linewidth)
    )
}

# nolint next: object_length_linter. Exported names follow economist_2017_map_*.
economist_2017_map_locator_size <- function(orientation) {
  locator <- ggthemes::ggthemes_data[["economist_2017_map"]][["locator"]]
  switch(
    orientation,
    landscape = c(width = locator[["long"]], height = locator[["short"]]),
    portrait = c(width = locator[["short"]], height = locator[["long"]])
  )
}

check_locator_data <- function(x, arg, call = rlang::caller_env()) {
  if (inherits(x, "sf")) {
    return(invisible())
  }
  if (!is.data.frame(x) || !all(c("long", "lat", "group") %in% names(x))) {
    cli::cli_abort(
      c(
        "{.arg {arg}} must be an sf object, or a data frame with columns {.field long}, {.field lat} and {.field group}."
      ),
      call = call
    )
  }
}

#' @rdname economist_2017_map_locator
#' @export
# nolint next: object_length_linter. Exported names follow economist_2017_map_*.
annotation_economist_2017_map_locator <- function(
  land,
  focus = NULL,
  box = NULL,
  xlim = NULL,
  ylim = NULL,
  orientation = c("landscape", "portrait"),
  coord = NULL,
  corner = c("bottomleft", "bottomright", "topleft", "topright"),
  margin = 6
) {
  orientation <- rlang::arg_match(orientation)
  corner <- rlang::arg_match(corner)
  if (!is.numeric(margin) || length(margin) != 1 || margin < 0) {
    cli::cli_abort("{.arg margin} must be a single non-negative number of points.")
  }
  locator <- economist_2017_map_locator(land, focus, box, xlim, ylim, orientation, coord)
  size <- economist_2017_map_locator_size(orientation)
  right <- grepl("right$", corner)
  top <- grepl("^top", corner)
  # annotation_custom() sets the viewport of the grob it is given, so the
  # locator's own viewport goes on a grob inside it.
  placed <- grid::grobTree(
    ggplot2::ggplotGrob(locator),
    vp = grid::viewport(
      x = if (right) grid::unit(1, "npc") - grid::unit(margin, "pt") else grid::unit(margin, "pt"),
      y = if (top) grid::unit(1, "npc") - grid::unit(margin, "pt") else grid::unit(margin, "pt"),
      width = grid::unit(size[["width"]], "pt"),
      height = grid::unit(size[["height"]], "pt"),
      just = c(if (right) "right" else "left", if (top) "top" else "bottom")
    )
  )
  grob <- grid::gTree(children = grid::gList(placed))
  ggplot2::annotation_custom(grob, xmin = -Inf, xmax = Inf, ymin = -Inf, ymax = Inf)
}
