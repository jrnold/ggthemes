# Horizontal gridlines with gaps in the 2024 Economist style

Gridlines drawn by hand, each in segments that stop short of the names
standing on it. *The Economist*'s line charts that name their series on
the chart do this (for example `20250329_EPC233` and `20240420_EPC345`):
where a name sits on a gridline, the gridline breaks for the name and
starts again beyond it.

The theme's own gridlines cannot be broken, so switch them off with
`theme(panel.grid.major.y = element_blank())` and draw these instead.
Their color and width are those of
[`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md)
at the same `media` and `base_size`.

## Usage

``` r
geom_gridline_economist_2024(
  breaks,
  xmin,
  xmax,
  gaps = NULL,
  media = c("print", "web"),
  base_size = 10
)
```

## Arguments

- breaks:

  The y values of the gridlines.

- xmin, xmax:

  The x range the gridlines run across.

- gaps:

  A data frame of gaps, with columns `y` (the gridline), `from` and `to`
  (the x range of the break), or `NULL` for no gaps.

- media:

  Either `"print"` or `"web"`.

- base_size:

  The size of the axis labels, in points. Every other size is a multiple
  of it.

## Value

A
[`ggplot2::layer()`](https://ggplot2.tidyverse.org/reference/layer.html)
that takes no data from the plot.

## See also

Other economist 2024:
[`economist_2024_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2024_chart.md),
[`economist_2024_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_gradient_pal.md),
[`economist_2024_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_pal.md),
[`geom_ribbon_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_ribbon_economist_2024.md),
[`guide_colourbar_economist_2024()`](https://jrnold.github.io/ggthemes/reference/guide_colourbar_economist_2024.md),
[`scale_colour_economist_2024()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2024.md),
[`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md)

## Examples

``` r
library(ggplot2)

wages <- data.frame(year = 2000:2020, index = seq(10, 48, length.out = 21))

# The gridline at 40 stops where the name stands on it.
gaps <- data.frame(y = 40, from = 2002, to = 2009)

ggplot(wages, aes(year, index)) +
  geom_gridline_economist_2024(seq(10, 50, 10), xmin = 2000, xmax = 2020, gaps = gaps) +
  geom_line(colour = economist_2024_pal()(1), linewidth = 0.8) +
  annotate("text", x = 2002, y = 40, label = "Real wages", hjust = 0) +
  scale_y_continuous(
    position = "right",
    limits = c(0, 51),
    breaks = seq(0, 50, 10),
    expand = c(0, 0)
  ) +
  scale_x_continuous(expand = c(0, 0)) +
  labs(title = "Pay check", subtitle = "Index, 2000=10", x = NULL, y = NULL) +
  theme_economist_2024() +
  theme(panel.grid.major.y = element_blank())
```
