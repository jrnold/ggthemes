# Axis guide with labels sitting on their gridlines

A y-axis guide that draws each value label inside the panel, just above
its gridline and flush with the panel's edge, as *The Economist* does.
The gridlines run underneath the labels to the edge of the chart, so the
axis takes up no width of its own and the panel fills it instead.

## Usage

``` r
guide_axis_economist_2017(
  title = ggplot2::waiver(),
  gap = NULL,
  order = 0,
  position = ggplot2::waiver()
)
```

## Arguments

- title:

  A character string or expression for the axis title. The default,
  [`ggplot2::waiver()`](https://ggplot2.tidyverse.org/reference/waiver.html),
  takes the title from the scale.

- gap:

  Distance between a label's baseline and its gridline, as a
  [`grid::unit()`](https://rdrr.io/r/grid/unit.html). The default,
  `NULL`, is one seventh of the label's font size: the 1pt the
  styleguide gives 7pt axis labels (p.6).

- order:

  A positive integer giving the order of this guide among multiple
  guides, or `0` to let ggplot2 decide.

- position:

  Where the axis is drawn, `"left"` or `"right"`. The default,
  [`ggplot2::waiver()`](https://ggplot2.tidyverse.org/reference/waiver.html),
  uses the scale's position.

## Value

A guide object, for the `guide` argument of a position scale or for
[`ggplot2::guides()`](https://ggplot2.tidyverse.org/reference/guides.html).

## Details

The labels take their font, size and color from the theme's
`axis.text.y.left` or `axis.text.y.right` element. Their alignment comes
from the guide, so the element's `hjust`, `vjust` and `margin` have no
effect. Only the labels are drawn: there are no ticks and no axis line,
which the styleguide omits on the value axis.

The top label sits above the top gridline, so it extends a little above
the panel. Leave room for it, as
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md)
does.

Only vertical axes are drawn this way. On an x axis the guide falls back
to
[`ggplot2::guide_axis()`](https://ggplot2.tidyverse.org/reference/guide_axis.html),
dropping any label that would overprint its neighbor, as when a
horizontal bar chart's value axis runs along the top.

## References

*The Economist visual styleguide*, v1.2, 4 May 2017 (internal; Matt
McLean), pp.6-7. <https://archive.org/details/chartstyleguide-20170505>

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
[`scale_colour_economist_2017()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2017.md),
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md)

## Examples

``` r
library(ggplot2)

ggplot(economics, aes(date, unemploy / 1000)) +
  geom_line() +
  scale_y_continuous(position = "right", guide = guide_axis_economist_2017()) +
  labs(title = "Out of work", subtitle = "United States, unemployed, m", x = NULL, y = NULL) +
  theme_economist_2017(base_size = 7)
```
