# Confidence ribbon in the 2024 Economist style

A band of uncertainty drawn as *The Economist* has drawn it since its
2024 redesign (for example `20250329_EPC233`, "In poll position"): a
translucent ribbon in the series' own color, edged by two hairlines of
the same color, so that where two ribbons overlap both still show. The
heavy line through the ribbon is a separate
[`ggplot2::geom_line()`](https://ggplot2.tidyverse.org/reference/geom_path.html)
layer.

The ribbon is 17% of the series' color over the ground, and the hairline
is the same color at 45% opacity, about 0.3pt wide. Neither the ribbon
nor its edges are named in a key.

## Usage

``` r
geom_ribbon_economist_2024(
  mapping = NULL,
  data = NULL,
  ...,
  alpha = 0.17,
  edge_alpha = 0.45,
  edge_linewidth = 0.3
)
```

## Arguments

- mapping:

  Aesthetic mappings made with
  [`ggplot2::aes()`](https://ggplot2.tidyverse.org/reference/aes.html).
  It must give `ymin` and `ymax`, and normally `fill` (and `group`); `x`
  can come from the plot.

- data:

  A data frame for the layers, or `NULL` to use the plot's.

- ...:

  Other arguments passed to the ribbon layer, such as a fixed `fill`. A
  fixed `fill` also sets the color of the edges; a fixed `colour` sets
  the color of the edges only, since the ribbon has no outline.

- alpha:

  Opacity of the ribbon's fill.

- edge_alpha:

  Opacity of the two edge lines.

- edge_linewidth:

  Width of the edge lines, in points.

## Value

A list of three layers, to add to a plot with `+`.

## Details

The function returns three layers: a
[`ggplot2::geom_ribbon()`](https://ggplot2.tidyverse.org/reference/geom_ribbon.html)
with `colour = NA` (an inherited `colour` aesthetic would otherwise
outline the whole ribbon at full weight) and a
[`ggplot2::geom_line()`](https://ggplot2.tidyverse.org/reference/geom_path.html)
for each of its two edges. Map the series to `fill`; the edges take the
same variable as their `colour`, so add both a fill and a colour scale
(for example
[`scale_fill_economist_2024()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2024.md)
and
[`scale_colour_economist_2024()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2024.md)).

## See also

Other economist 2024:
[`economist_2024_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2024_chart.md),
[`economist_2024_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_gradient_pal.md),
[`economist_2024_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_pal.md),
[`geom_gridline_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_gridline_economist_2024.md),
[`guide_colourbar_economist_2024()`](https://jrnold.github.io/ggthemes/reference/guide_colourbar_economist_2024.md),
[`scale_colour_economist_2024()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2024.md),
[`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md)

## Examples

``` r
library(ggplot2)

# Two series, each with a band of uncertainty around it.
set.seed(1)
polls <- do.call(
  rbind,
  lapply(c("Conservative", "Liberal"), function(party) {
    x <- seq(2021, 2025, length.out = 60)
    trend <- if (party == "Liberal") 33 - 3 * (x - 2021) else 30 + 3 * (x - 2021)
    y <- trend + cumsum(rnorm(60, 0, 0.3))
    data.frame(party = party, x = x, y = y, lo = y - 4, hi = y + 4)
  })
)
colours <- c(Conservative = economist_2024_pal()(3)[3], Liberal = economist_2024_pal()(1))

ggplot(polls, aes(x, y, colour = party, fill = party, group = party)) +
  geom_ribbon_economist_2024(aes(ymin = lo, ymax = hi)) +
  geom_line(linewidth = 0.8) +
  scale_colour_manual(values = colours, guide = "none") +
  scale_fill_manual(values = colours, guide = "none") +
  scale_y_continuous(position = "right") +
  labs(title = "In poll position", subtitle = "Voting intention, %", x = NULL, y = NULL) +
  theme_economist_2024()
```
