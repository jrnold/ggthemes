# Finish a classic Economist chart

Finishes a plot styled with
[`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
as a classic (pre-2017) print chart of *The Economist*, drawing what no
[`ggplot2::theme()`](https://ggplot2.tidyverse.org/reference/theme.html)
setting can:

## Usage

``` r
economist_chart(
  plot,
  number = NULL,
  tab = c(5, 15),
  scale_break = c("none", "right", "left")
)
```

## Arguments

- plot:

  A ggplot styled with
  [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md).

- number:

  The chart's number, or `NULL` for none.

- tab:

  Width and height of the red tab, in points at a `base_size` of 6.5, or
  `NULL` for no tab.

- scale_break:

  The value axis to mark as broken: `"none"`, `"right"` (where classic
  charts put the value axis) or `"left"`. Truncate the axis itself with
  the scale's `limits` or
  [`ggplot2::coord_cartesian()`](https://ggplot2.tidyverse.org/reference/coord_cartesian.html);
  the mark only declares it. Unlike the 2017 mark
  ([`geom_scale_break_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_scale_break_economist_2017.md)),
  classic charts drew it on index scales too.

## Value

A grob of class `ggthemes_economist_classic_chart`. Print it to draw it,
or pass it to
[`ggplot2::ggsave()`](https://ggplot2.tidyverse.org/reference/ggsave.html).
It is laid out when drawn, like a ggplot, but it is no longer a ggplot:
add layers, scales and themes before calling this function.

## Details

- the red tab, a red rectangle 5pt wide and 15pt tall flush with the
  chart's top left corner. It is on 99% of the print charts of 2012 to
  2016 and kept the same size throughout;

- optionally, a number box at the top right, for a chart the text refers
  to by number: the number in bold white on a blue-gray square, 9pt
  across and 4.4pt in from the top and right edges;

- optionally, the broken-scale mark of a value axis that does not start
  at zero: a thin black zigzag, 4pt wide and 4.5pt tall, centered in the
  column of axis labels at the foot of the axis. It sits outside the
  panel, where a geom cannot draw it.

Sizes are those of a one-column chart, 160pt across, drawn at
`theme_economist(base_size = 6.5)`, and scale with the plot's base size,
so a chart drawn at the default `base_size` of 10 gets a tab 7.7pt by
23pt. The tab and the rules on the charts are in Economist red,
`#E3120B`.

## See also

[`economist_2017_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2017_chart.md)
for the 2017 design, whose tab is turned through a right angle and sits
above the title.

Other themes economist:
[`economist_plus_minus()`](https://jrnold.github.io/ggthemes/reference/economist_plus_minus.md),
[`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)

## Examples

``` r
library(ggplot2)

p <- ggplot(economics, aes(date, psavert)) +
  geom_line(colour = economist_pal()(1)) +
  scale_y_continuous(position = "right") +
  labs(
    title = "Saving grace",
    subtitle = "United States, personal saving rate, %",
    x = NULL,
    y = NULL,
    caption = "Source: US Bureau of Economic Analysis"
  ) +
  theme_economist(base_size = 6.5)

economist_chart(p)


## A chart the text refers to as chart 2
economist_chart(p, number = 2)


## A value axis that does not start at zero, marked as broken
economist_chart(p + coord_cartesian(ylim = c(2, 18)), scale_break = "right")
```
