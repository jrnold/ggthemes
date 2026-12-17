# Shared setup for the 2024 style guide (economist-2024-styleguide.Rmd) and its child documents
# (_2024-guide-*.Rmd). The figures redraw print charts The Economist has published since its redesign of March 2024,
# from values read off the cited chart images.
#
# Conventions for the child documents:
#
# * Chunk labels start with `g24-`; objects a child creates start with its own prefix (`g24b_` bars, `g24l_` lines,
#   `g24d_` dots and scatters, `g24a_` timelines and annotations, `g24w_` words), so the documents share one knitr
#   session without clashes.
# * Every chart is a `g24_theme()` plot finished by `g24_chart()`, in the print palette.

library(ggthemes)
library(ggplot2)
library(grid)

## ragg writes plain sRGB PNGs; the macOS default device embeds a profile that darkens colors.
knitr::opts_chunk$set(comment = "#>", dpi = 192, dev = "ragg_png")

## Each chunk names a size (`econ_size`, `econ_height`) in points, from `economist_2017_size()`.
knitr::opts_chunk$set(econ_size = "one_column")
knitr::opts_hooks$set(econ_size = function(options) {
  ## Chunks that draw no figure name no height, and keep knitr's defaults.
  size <- tryCatch(economist_2017_size(options$econ_size, options$econ_height), error = function(e) NULL)
  if (is.null(size)) {
    return(options)
  }
  options$fig.width <- size[["width"]]
  options$fig.height <- size[["height"]]
  options$out.width <- paste0(round(size[["width"]] * 96), "px")
  options
})

## Text drawn on the charts is set in the charts' typeface.
ggplot2::update_geom_defaults("text", list(family = economist_2017_font()))
ggplot2::update_geom_defaults("label", list(family = economist_2017_font()))

## The aesthetics of the helper functions are columns of their data.
.data <- rlang::.data

## The 2024 print data, and the six-color qualitative order by name.
econ <- ggthemes_data$economist_2024
g24_names <- c("red", "salmon", "blue", "light blue", "dark gray", "light gray")
p24 <- stats::setNames(economist_2024_pal("print")(6), g24_names)

## The brighter red of a plain single-series chart, and the deeper red of emphasis.
single24 <- econ$print$single
accent24 <- econ$print$accent

## Print inks: text, the gray of sources and notes, gridlines, and the ground.
g24_ink <- econ$print$text
g24_note <- econ$print$source
g24_grid <- econ$print$grid
g24_ground <- econ$print$bg$value[1]

## The axis-label size of every chart here, in points.
g24_size <- 7

## The 2024 print theme at the guide's size.
g24_theme <- function(..., base_size = g24_size) {
  theme_economist_2024("print", base_size = base_size, ...)
}

## The tab, panel rules, number box and footnote that no theme can draw.
g24_chart <- function(plot, ...) {
  economist_2024_chart(plot, "print", ...)
}

## The value axis: on the right, each label above its gridline at the right-hand end (`20240330_CNC083`).
g24_value_axis <- function(...) {
  scale_y_continuous(guide = guide_axis_economist_2017(), position = "right", ...)
}

## A line width given in points.
g24_lw <- function(pt) pt / 0.75 / ggplot2::.pt

## A text size given in points, and the axis-label size as a text size.
g24_pt <- function(pt) pt / ggplot2::.pt
g24_text <- g24_pt(g24_size)

## Lines are 1.5pt at 7pt axis labels, as measured on `20240330_CNC083`; zero and index rules are as heavy as the
## theme's black baseline.
g24_line <- g24_lw(1.5)
g24_rule <- 0.1 * g24_size / ggplot2::.pt

## Ticks at period boundaries, with each label centered in its period (`20240330_CNC083`): the boundary ticks are
## minor ticks drawn full length, and the labels' own ticks are hidden.
g24_span_axis <- guide_axis(
  minor.ticks = TRUE,
  theme = theme(
    axis.ticks.x.bottom = element_line(colour = "transparent"),
    axis.minor.ticks.x.bottom = element_line(colour = g24_ink),
    axis.minor.ticks.length.x.bottom = rel(1)
  )
)

## Labels set on the chart, at the axis-label size: `g24_labels(g24_lab(x, y, "Name"))`.
g24_labels <- function(data, colour = g24_ink, ...) {
  geom_text(
    data = data,
    aes(.data$x, .data$y, label = .data$label, hjust = .data$hjust, fontface = .data$face),
    colour = colour,
    size = g24_text,
    lineheight = 0.95,
    inherit.aes = FALSE,
    ...
  )
}
g24_lab <- function(x, y, label, hjust = 0, face = "plain") {
  data.frame(x = x, y = y, label = label, hjust = hjust, face = face)
}

## A second subtitle line in regular weight, under the bold subtitle (`20240608_WBC240`). The
## subtitle must end in a blank line ("\n ") to leave room; `lift` is the height of the line's foot above the panel,
## in multiples of the axis-label size, and depends on what stands between subtitle and panel. On a log x axis, pass
## the panel's x limits as `xmin` and `xmax`: the default bounds, -Inf and Inf, have no logarithm.
g24_subtitle_note <- function(label, lift, xmin = -Inf, xmax = Inf) {
  annotation_custom(
    textGrob(
      label,
      x = unit(0, "npc"),
      y = unit(1, "npc") + unit(lift * g24_size, "pt"),
      hjust = 0,
      vjust = 0,
      gp = gpar(fontsize = g24_size * 17 / 15, fontfamily = economist_2017_font(), col = g24_ink)
    ),
    xmin = xmin,
    xmax = xmax
  )
}

## Set the labels of some categories in bold.
g24_bold_label <- function(which) {
  function(x) as.expression(lapply(x, function(l) if (l %in% which) bquote(bold(.(l))) else l))
}

## No axes at all: for swatches. The 2024 theme sets the right-hand axis text itself, so blanking `axis.text` alone
## does not reach it.
g24_no_axes <- function() {
  theme(
    axis.text = element_blank(),
    axis.text.x = element_blank(),
    axis.text.x.top = element_blank(),
    axis.text.y = element_blank(),
    axis.text.y.right = element_blank(),
    axis.ticks = element_blank(),
    axis.line = element_blank(),
    panel.grid = element_blank()
  )
}

## Black or white text, whichever reads better on `fill`: white on fills darker than mid-gray by relative luminance.
g24_ink_on <- function(fill) {
  rgb <- grDevices::col2rgb(fill) / 255
  lin <- ifelse(rgb <= 0.04045, rgb / 12.92, ((rgb + 0.055) / 1.055)^2.4)
  luminance <- colSums(lin * c(0.2126, 0.7152, 0.0722))
  ifelse(luminance < 0.25, "white", "black")
}

## Counts on the words of the print charts since the redesign (titles, subtitles, notes, sources, number and date
## formats), transcribed from the chart images; aggregates only. The kinds of title were classified by Claude.
g24_words <- read.csv("economist-2024/words.csv", stringsAsFactors = FALSE)
## One row of `g24_words`.
g24_word <- function(measure) {
  r <- g24_words[g24_words$measure == measure, ]
  if (nrow(r) != 1) {
    stop("no words measure ", measure, call. = FALSE)
  }
  r
}
## A count as "53% (341 of 644 titles)", or inside the prose's own parentheses (`paren = FALSE`) "53%, 341 of 644
## titles".
g24_word_share <- function(measure, unit = "charts", paren = TRUE) {
  r <- g24_word(measure)
  sprintf(if (paren) "%s%% (%s of %s %s)" else "%s%%, %s of %s %s", round(100 * r$n / r$of), r$n, r$of, unit)
}
## Just the count, "9", or its denominator, "20".
g24_word_n <- function(measure) g24_word(measure)$n
g24_word_of <- function(measure) g24_word(measure)$of
