# Wall Street Journal number callouts

Marks a value the way Wall Street Journal charts do: the value, often
with its date, in bold type inside a filled box or circle, with a
triangular tail pointing at the data point. Of 84 charts with callouts
in 2011–2014, 83 marked the latest value and 83 had a tail; 48 were
black with white type and 29 yellow with black type. They are rare after
mid-2013.

## Usage

``` r
geom_wsj_callout(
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
)
```

## Arguments

- x, y:

  The position of the data point the tail points at, in data units. Give
  several to draw several callouts; `x`, `y` and `label` must have the
  same length, or length 1.

- label:

  A character vector, the text of each callout, with no missing values.
  Use `"\n"` for a second line, as in `"2Q:\n0.7%"`.

- fill:

  The fill of the callout. One of:

  - `"black"`, the default.

  - `"yellow"`: `#ffe03d`, measured on published charts.

  - Any other color. The few callouts that are neither black nor yellow
    take the color of the series they mark or another shade of the
    palette, such as the mid steel blue `wsj_pal("blues")(3)[2]`.

- colour:

  The color of the text. If `NULL`, the default, the text is white on a
  dark fill and black on a light one.

- shape:

  The shape of the callout. One of:

  - `"rectangle"`, the default.

  - `"rounded"`: a box with slightly rounded corners.

  - `"circle"`.

- nudge_x, nudge_y:

  Numbers, the offset of the callout's center from the data point, in
  points.

- size:

  A number, the text size in mm, as for
  [`ggplot2::geom_text()`](https://ggplot2.tidyverse.org/reference/geom_text.html).

- family:

  A string, the font family of the text.

- padding:

  A number, the space between the text and the edge of the shape, in
  points.

- tail_width:

  A number, half the width of the tail where it leaves the shape, in
  points.

- facets:

  A named list of faceting-variable values, to draw the layer in one
  panel only, as in `facets = list(panel = "Taiwan")`. If `NULL`, the
  default, the layer is drawn in every panel. The names must be faceting
  variables of the plot and the values must match its panels: a value no
  panel has adds a panel of its own. If the faceting variable is a
  factor, pass a factor with the same levels: a plain string makes
  ggplot2 sort the panels.

## Value

A ggplot2 layer.

## Details

The callout sits `nudge_x` and `nudge_y` points from the data point, so
the tail keeps its length whatever the scales. A callout near the edge
of the panel is clipped unless the coordinate system is set with
`coord_cartesian(clip = "off")`.

## See also

Other wsj:
[`geom_wsj_bands()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_bands.md),
[`geom_wsj_direction_bar()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_direction_bar.md),
[`geom_wsj_threshold()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_threshold.md),
[`scale_colour_wsj()`](https://jrnold.github.io/ggthemes/reference/scale_wsj.md),
[`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md),
[`wsj_label()`](https://jrnold.github.io/ggthemes/reference/wsj_label.md),
[`wsj_pal()`](https://jrnold.github.io/ggthemes/reference/wsj_pal.md),
[`wsj_year_label()`](https://jrnold.github.io/ggthemes/reference/wsj_year_label.md)

## Examples

``` r
library("ggplot2")
d <- data.frame(quarter = 1:6, change = c(-7.9, -1.3, 6.8, 0.3, 5.2, 0.7))
ggplot(d, aes(quarter, change)) +
  geom_col(aes(fill = change >= 0), width = 0.95) +
  geom_hline(yintercept = 0) +
  geom_wsj_callout(
    6, 0.7, "2Q:\n0.7%",
    shape = "rounded", nudge_x = -6, nudge_y = 30
  ) +
  scale_fill_manual(values = rev(wsj_pal("direction")(2)), guide = "none") +
  scale_y_continuous(labels = wsj_label(suffix = "%")) +
  coord_cartesian(clip = "off") +
  theme_wsj()


# A yellow circle on the last point of a line
rate <- data.frame(year = 2009:2012, value = c(2, 2, 3.25, 3))
ggplot(rate, aes(year, value)) +
  geom_step(colour = wsj_pal("blues")(1)) +
  geom_wsj_callout(
    2012, 3, "3.0%",
    fill = "yellow", shape = "circle", nudge_x = -14, nudge_y = -22
  ) +
  theme_wsj()
```
