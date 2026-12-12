# Wall Street Journal direction bars

Labels the two sides of a threshold with arrows beside the panel, as
Wall Street Journal charts do: a green arrow pointing up from the
threshold, "Expanding", and a red one pointing down, "Contracting", each
word written along its arrow. An optional title, such as "SENTIMENT",
sits between them at the threshold.

## Usage

``` r
geom_wsj_direction_bar(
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
)
```

## Arguments

- threshold:

  A number, the value that divides the two sides, in data units.

- labels:

  Two strings, the labels above the threshold and then below.

- title:

  A string set between the arrows at the threshold. If `NULL`, the
  default, there is none.

- side:

  A string, the side of the panel to draw the bar on: `"right"`, the
  default, or `"left"`.

- fill:

  Two colors, for the upper arrow and then the lower. If `NULL`, the
  default, these are the fills of
  [`geom_wsj_threshold()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_threshold.md).

- width:

  A number, the width of the bar, in points.

- offset:

  A number, the distance from the edge of the panel to the bar, in
  points.

- size:

  A number, the text size in mm, as for
  [`ggplot2::geom_text()`](https://ggplot2.tidyverse.org/reference/geom_text.html).

- family:

  A string, the font family of the text.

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

The bar is drawn outside the panel, so the plot needs
`coord_cartesian(clip = "off")` and a wide enough margin on that side.
On the left it has to clear the y labels: raise `offset` until it does.
Multi-panel WSJ charts draw the bar once, beside the first panel; use
`facets` to do the same.

The threshold is part of the layer's data, so the y scale always reaches
it, as it does for
[`geom_wsj_threshold()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_threshold.md).

## See also

Other wsj:
[`geom_wsj_bands()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_bands.md),
[`geom_wsj_callout()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_callout.md),
[`geom_wsj_threshold()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_threshold.md),
[`scale_colour_wsj()`](https://jrnold.github.io/ggthemes/reference/scale_wsj.md),
[`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md),
[`wsj_label()`](https://jrnold.github.io/ggthemes/reference/wsj_label.md),
[`wsj_pal()`](https://jrnold.github.io/ggthemes/reference/wsj_pal.md),
[`wsj_year_label()`](https://jrnold.github.io/ggthemes/reference/wsj_year_label.md)

## Examples

``` r
library(ggplot2)
pmi <- data.frame(
  month = seq(as.Date("2011-01-01"), by = "month", length.out = 20),
  index = c(
    54.5,
    51.7,
    51.8,
    51.8,
    51.6,
    50.1,
    49.3,
    49.9,
    49.9,
    51,
    47.7,
    48.7,
    48.8,
    49.6,
    48.3,
    48.7,
    48.4,
    49.3,
    48.5,
    47.8
  )
)
p <- ggplot(pmi, aes(month, index)) +
  geom_wsj_threshold(threshold = 50) +
  geom_hline(yintercept = 50) +
  geom_line() +
  theme_wsj()
p


# Label the two sides with a direction bar
p +
  geom_wsj_direction_bar(50, side = "left", offset = 22) +
  coord_cartesian(clip = "off") +
  theme(plot.margin = margin(12, 12, 12, 30))
```
