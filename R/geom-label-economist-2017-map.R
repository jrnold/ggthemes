#' Economist 2017 map highlight blocks
#'
#' The highlight block of *The Economist maps styleguide* (v1.2, 5 May 2017,
#' p.3): a colored box of white text on a 0.5pt label line that ends in a dot
#' on the thing it labels, as in "ECB announces QE". The box is 12pt high for
#' one line of text, 23pt for two and 34pt for three, with 6pt of padding at
#' either side of the text, and 8pt for three lines. The guide says "labels
#' over 3 lines should go in a key", so a longer label is drawn but warns.
#'
#' `x` and `y` are the point labelled, where the dot is. The box sits at the
#' other end of the line, `stem` points away, `side` of the point.
#'
#' @section Aesthetics:
#' `geom_label_economist_2017_map()` understands the following aesthetics
#' (required ones are in bold):
#'
#' * **`x`**, **`y`**: the point labelled.
#' * **`label`**: the text. Use `"\\n"` for a line break.
#' * `fill`: the box and line color. The default is the guide's gray,
#'   `economist_2017_map_colour("grey 4")`; the guide also uses its orange,
#'   red, purple, green, blue and black.
#' * `colour`: text color. Default white.
#' * `alpha`: box transparency.
#' * `size`: text size in mm. Default 8pt, the guide's.
#' * `family`, `fontface`: the text's font.
#' * `hjust`, `vjust`: where the line meets the box, from 0 to 1 along its
#'   side. Default the middle.
#'
#' @inheritParams ggplot2::geom_text
#' @param side Which side of the point the box is on: `"top"` (the default),
#'   `"bottom"`, `"left"` or `"right"`.
#' @param stem The line's length from the point to the box, in points. The
#'   guide's examples run to about 12pt.
#' @param dot The dot's diameter, in points, where the line meets the thing
#'   labelled. `0` draws none.
#'
#' @return A [ggplot2::layer()].
#'
#' @references
#' *The Economist maps styleguide*, v1.2, 5 May 2017 (internal; Matt McLean),
#' pp.2-3.
#'
#' @family economist 2017 maps
#' @export
#' @example inst/examples/ex-geom_label_economist_2017_map.R
# nolint start: object_name_linter. ggplot2's own argument names.
geom_label_economist_2017_map <- function(
  mapping = NULL,
  data = NULL,
  stat = "identity",
  position = "identity",
  ...,
  side = c("top", "bottom", "left", "right"),
  stem = 12,
  dot = 2,
  na.rm = FALSE,
  show.legend = FALSE,
  inherit.aes = TRUE
) {
  side <- rlang::arg_match(side)
  if (!is.numeric(stem) || length(stem) != 1 || stem < 0) {
    cli::cli_abort("{.arg stem} must be a single non-negative number of points.")
  }
  if (!is.numeric(dot) || length(dot) != 1 || dot < 0) {
    cli::cli_abort("{.arg dot} must be a single non-negative number of points.")
  }
  layer(
    data = data,
    mapping = mapping,
    stat = stat,
    geom = GeomLabelEconomist2017Map,
    position = position,
    show.legend = show.legend,
    inherit.aes = inherit.aes,
    params = list(side = side, stem = stem, dot = dot, na.rm = na.rm, ...)
  )
}
# nolint end

#' @rdname geom_label_economist_2017_map
#' @usage NULL
#' @format NULL
#' @export
# nolint start: object_name_linter
GeomLabelEconomist2017Map <- ggproto(
  "GeomLabelEconomist2017Map",
  Geom,
  required_aes = c("x", "y", "label"),
  default_aes = aes(
    colour = "white",
    fill = "#748D99",
    alpha = NA,
    size = 8 / 72.27 * 25.4,
    family = "",
    fontface = 1,
    hjust = 0.5,
    vjust = 0.5
  ),
  draw_key = draw_key_rect,
  draw_panel = function(data, panel_params, coord, side = "top", stem = 12, dot = 2, na.rm = FALSE) {
    data <- coord$transform(data, panel_params)
    blocks <- lapply(seq_len(nrow(data)), function(i) {
      row <- data[i, , drop = FALSE]
      grid::gTree(
        x = row$x,
        y = row$y,
        label = as.character(row$label),
        side = side,
        stem = stem,
        dot = dot,
        hjust = row$hjust,
        vjust = row$vjust,
        fill = ggplot2::fill_alpha(row$fill, row$alpha),
        text_gp = grid::gpar(
          col = row$colour,
          fontsize = row$size * ggplot2::.pt,
          fontfamily = row$family,
          fontface = row$fontface,
          # Each further line adds 11pt to the box (p.3).
          lineheight = 11 / (row$size * ggplot2::.pt)
        ),
        cl = "ggthemes_label_economist_2017_map"
      )
    })
    grid::gTree(children = do.call(grid::gList, blocks))
  }
)
# nolint end: object_name_linter

# The guide's highlight block geometry, in points, by lines of text.
economist_2017_map_block <- function(n) {
  blocks <- ggthemes::ggthemes_data[["economist_2017_map"]][["blocks"]]
  if (n > max(blocks[["lines"]])) {
    cli::cli_warn(
      "A highlight block holds at most {max(blocks[['lines']])} lines; the guide puts longer labels in a key."
    )
  }
  spec <- blocks[blocks[["lines"]] == min(max(n, 1), max(blocks[["lines"]])), ]
  height <- spec[["height"]]
  if (n > max(blocks[["lines"]])) {
    height <- height + 11 * (n - max(blocks[["lines"]]))
  }
  list(height = height, padding = spec[["padding"]])
}

# The text is measured when the block is drawn, so the box fits it on the
# device it is drawn on.
#' @exportS3Method grid::makeContent
# nolint next: object_length_linter. Exported names follow economist_2017_map_*.
makeContent.ggthemes_label_economist_2017_map <- function(x) {
  lines <- strsplit(x$label, "\n", fixed = TRUE)[[1]]
  block <- economist_2017_map_block(max(length(lines), 1))
  text <- grid::textGrob(x$label, gp = x$text_gp)
  width <- grid::convertWidth(grid::grobWidth(text), "pt", valueOnly = TRUE) + 2 * block$padding
  height <- block$height
  # The line's end where it meets the box, and the box's lower left corner,
  # in points from the point.
  at <- function(npc, pt) grid::unit(npc, "npc") + grid::unit(pt, "pt")
  geometry <- switch(
    x$side,
    top = list(
      end = c(0, x$stem),
      box = c(-x$hjust * width, x$stem)
    ),
    bottom = list(
      end = c(0, -x$stem),
      box = c(-x$hjust * width, -x$stem - height)
    ),
    left = list(
      end = c(-x$stem, 0),
      box = c(-x$stem - width, -x$vjust * height)
    ),
    right = list(
      end = c(x$stem, 0),
      box = c(x$stem, -x$vjust * height)
    )
  )
  line_gp <- grid::gpar(col = x$fill, lwd = 0.5 / 0.75, lineend = "butt")
  stem_line <- grid::segmentsGrob(
    x0 = at(x$x, 0),
    y0 = at(x$y, 0),
    x1 = at(x$x, geometry$end[1]),
    y1 = at(x$y, geometry$end[2]),
    gp = line_gp
  )
  box <- grid::rectGrob(
    x = at(x$x, geometry$box[1]),
    y = at(x$y, geometry$box[2]),
    width = grid::unit(width, "pt"),
    height = grid::unit(height, "pt"),
    just = c("left", "bottom"),
    gp = grid::gpar(col = NA, fill = x$fill)
  )
  label <- grid::textGrob(
    x$label,
    x = at(x$x, geometry$box[1] + width / 2),
    y = at(x$y, geometry$box[2] + height / 2),
    gp = x$text_gp
  )
  children <- grid::gList(stem_line, box, label)
  if (x$dot > 0) {
    dot <- grid::circleGrob(
      x = at(x$x, 0),
      y = at(x$y, 0),
      r = grid::unit(x$dot / 2, "pt"),
      gp = grid::gpar(col = NA, fill = x$fill)
    )
    children <- grid::gList(stem_line, dot, box, label)
  }
  grid::setChildren(x, children)
}
