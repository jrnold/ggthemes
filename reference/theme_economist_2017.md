# Economist 2017 theme

A theme for *The Economist visual styleguide* (v1.2, 4 May 2017), the
chart design *The Economist* introduced in 2017 and used until its 2024
redesign. It has print and web variants: print charts sit on a pale blue
ground with a 6pt margin, web charts on white with none.

## Usage

``` r
theme_economist_2017(
  media = c("print", "web"),
  base_size = 10,
  base_family = economist_2017_font(),
  horizontal = TRUE
)
```

## Arguments

- media:

  Either `"print"` or `"web"`.

- base_size:

  Base font size, in points: the size of the axis labels. Every size in
  the theme is relative to it. The guide's own sizes are at
  `base_size = 7`.

- base_family:

  Base font family. The default,
  [`economist_2017_font()`](https://jrnold.github.io/ggthemes/reference/economist_2017_font.md),
  is Fira Sans Condensed or Roboto Condensed if either is installed, and
  otherwise `"sans"`. Base R's
  [`pdf()`](https://rdrr.io/r/grDevices/pdf.html) and
  [`postscript()`](https://rdrr.io/r/grDevices/postscript.html) devices
  know only their own font database. The default is `"sans"` while one
  of them is the open device, but a theme built before one opens, as
  with `ggsave("plot.pdf")`, still names the installed font: draw it
  with
  [`grDevices::cairo_pdf()`](https://rdrr.io/r/grDevices/cairo.html) or
  a 'ragg' device, or pass `base_family = "sans"`.

- horizontal:

  Draw horizontal gridlines, the guide's convention? Use `FALSE` for
  vertical gridlines on a horizontal bar chart.

## Value

An object of class
[`ggplot2::theme()`](https://ggplot2.tidyverse.org/reference/theme.html).

## Details

The guide specifies a standard chart in points (pp.6-7): a 9.5pt bold
title, 8pt subtitle, 7.5pt legend and panel headings, 7pt axis labels
and a 6.5pt source line in 75% black; 0.5pt gridlines and baseline; and
0.4pt tick marks, 5pt long, hanging below the baseline. `base_size` is
the size of the axis labels, as it is in
[`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md),
so at the default `base_size = 10` the axis labels are 10pt. Every other
size, including rule weights, margins and spacing, is the guide's size
relative to its 7pt axis labels, so a chart keeps its proportions at any
`base_size`.

The guide's own sizes are those at `base_size = 7`, which suits a chart
drawn at the guide's own widths – 160pt (2.2in) for one print column,
332pt (4.6in) for two. On a larger figure, raise `base_size` in
proportion.

Several conventions of the guide are not theme elements:

- The value axis is on the right, with its labels sitting on their
  gridlines inside the panel. Use
  `scale_y_continuous(position = "right", guide = guide_axis_economist_2017())`.

- The red tab above the title, the red rule across the top of a web
  chart, and the red marker above each panel heading are added by
  [`economist_2017_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2017_chart.md),
  which also moves a web chart's key up beside the title, and the y-axis
  titles from beside the panel to above it, where the guide sets them
  (p.10).

- The guide sets charts in Econ Sans, which is not publicly available.
  By default the theme uses the closest installed substitute, chosen by
  [`economist_2017_font()`](https://jrnold.github.io/ggthemes/reference/economist_2017_font.md).
  Econ Sans's medium weight, used for panel and legend headings, is
  drawn plain.

## References

*The Economist visual styleguide*, v1.2, 4 May 2017 (internal; Matt
McLean), pp.3-12. <https://archive.org/details/chartstyleguide-20170505>

## See also

Other economist 2017:
[`economist_2017_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2017_chart.md),
[`economist_2017_font()`](https://jrnold.github.io/ggthemes/reference/economist_2017_font.md),
[`economist_2017_footnote()`](https://jrnold.github.io/ggthemes/reference/economist_2017_footnote.md),
[`economist_2017_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_gradient_pal.md),
[`economist_2017_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_pal.md),
[`economist_2017_size()`](https://jrnold.github.io/ggthemes/reference/economist_2017_size.md),
[`economist_2017_year()`](https://jrnold.github.io/ggthemes/reference/economist_2017_year.md),
[`geom_label_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_label_economist_2017.md),
[`geom_scale_break_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_scale_break_economist_2017.md),
[`geom_timeline_economist_2017`](https://jrnold.github.io/ggthemes/reference/geom_timeline_economist_2017.md),
[`guide_axis_economist_2017()`](https://jrnold.github.io/ggthemes/reference/guide_axis_economist_2017.md),
[`scale_colour_economist_2017()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2017.md)

## Examples

``` r
library(ggplot2)

yields <- data.frame(
  year = rep(1:13, 2),
  country = rep(c("January 1989 (Japan)", "January 1999 (US)"), each = 13),
  yield = c(
    5.3,
    6.9,
    5.5,
    4.6,
    4.0,
    3.3,
    2.8,
    1.9,
    1.7,
    1.4,
    1.6,
    1.3,
    1.5,
    5.6,
    6.2,
    5.0,
    4.6,
    4.3,
    4.3,
    4.8,
    4.6,
    3.7,
    3.3,
    3.2,
    3.4,
    2.3
  )
)

p <- ggplot(yields, aes(year, yield, colour = country)) +
  geom_line() +
  scale_x_continuous(breaks = c(1, 5, 10, 13)) +
  scale_y_continuous(position = "right", guide = guide_axis_economist_2017(), limits = c(0, 8)) +
  labs(
    title = "Where Tokyo leads",
    subtitle = "Ten-year government-bond yields, %",
    colour = "Period beginning:",
    x = "Years since start",
    y = NULL,
    caption = "Source: Thomson Reuters"
  )

## Print, at the guide's own sizes: base_size is the size of the axis labels,
## which are 7pt in the guide
p + scale_colour_economist_2017(type = "line_side") + theme_economist_2017(base_size = 7)


## Web
p + scale_colour_economist_2017("web") + theme_economist_2017("web", base_size = 7)


## Vertical gridlines, for a horizontal bar chart
ggplot(mpg, aes(hwy, class)) +
  geom_boxplot() +
  theme_economist_2017(horizontal = FALSE, base_size = 7)


## The guide's sizes suit its own chart widths. On a larger figure, scale
## everything up with base_size: 10 makes the axis labels 10pt and every other
## size follows in proportion.
p + scale_colour_economist_2017(type = "line_side") + theme_economist_2017(base_size = 10)
```
