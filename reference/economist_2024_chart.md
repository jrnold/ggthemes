# Draw a chart in the 2024 Economist style

Adds the furniture of a chart drawn in the style *The Economist* has
used since its 2024 redesign, which no
[`ggplot2::theme()`](https://ggplot2.tidyverse.org/reference/theme.html)
can set:

- the short red tab on the chart's top edge, at the left margin;

- a short black rule above each panel heading;

- the y-axis titles moved above the panels and set horizontally, as in
  [`economist_2017_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2017_chart.md);

- optionally, a footnote set right on the source line, and a number box
  at the top right, a square outlined in black.

Sizes scale with the theme's `base_size`. Use it with
[`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md)
in the same medium.

## Usage

``` r
economist_2024_chart(
  plot,
  media = c("print", "web"),
  footnote = NULL,
  number = NULL,
  tab = NULL
)
```

## Arguments

- plot:

  A ggplot styled with
  [`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md).

- media:

  Either `"print"` or `"web"`. Use the same medium as the theme.

- footnote:

  Text for the footnote, or `NULL` for none. It is set in the style of
  the source line (the theme's `plot.caption`), ranged right. Start it
  with the symbol from
  [`economist_2017_footnote()`](https://jrnold.github.io/ggthemes/reference/economist_2017_footnote.md)
  that marks the annotated text. A long source and footnote can
  overprint; break one of them over two lines.

- number:

  The chart's number, or `NULL` for none, drawn bold in a 10pt box at
  the top right of the chart, white on the box colour (p.25).

- tab:

  Width and height of the red tab, as multiples of `base_size`, or
  `NULL` (the default) for the sizes measured in published charts:
  `c(3.4, 0.45)` in print and `c(2.67, 0.27)` on the web, so 34 by 4.5pt
  and about 27 by 2.7pt at the default `base_size` of 10.

## Value

A grob. Print it to draw it, or pass it to
[`ggplot2::ggsave()`](https://ggplot2.tidyverse.org/reference/ggsave.html).

## See also

Other economist 2024:
[`economist_2024_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_gradient_pal.md),
[`economist_2024_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_pal.md),
[`geom_gridline_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_gridline_economist_2024.md),
[`geom_ribbon_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_ribbon_economist_2024.md),
[`guide_colourbar_economist_2024()`](https://jrnold.github.io/ggthemes/reference/guide_colourbar_economist_2024.md),
[`scale_colour_economist_2024()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2024.md),
[`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md)

## Examples

``` r
library(ggplot2)

p <- ggplot(economics, aes(date, psavert)) +
  geom_line(colour = economist_2024_pal("print")(1), linewidth = 1) +
  scale_y_continuous(position = "right", guide = guide_axis_economist_2017()) +
  labs(
    title = "Saving grace",
    subtitle = "United States, personal saving rate, %",
    x = NULL,
    y = NULL,
    caption = "Source: US Bureau of Economic Analysis"
  )

economist_2024_chart(p + theme_economist_2024("print"), "print", number = 1)

economist_2024_chart(
  p + theme_economist_2024("web"),
  "web",
  footnote = "*Seasonally adjusted"
)
```
