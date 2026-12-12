# Broken-scale symbol

The mark *The Economist* puts on a y-axis that does not reach zero: a
small zigzag sitting between the x-axis baseline and the lowest y-axis
tick, announcing that the scale is truncated.

## Usage

``` r
geom_scale_break_economist_2017(
  side = c("right", "left"),
  width = 6,
  height = 4,
  colour = "black",
  stroke = 0.4,
  ...
)
```

## Arguments

- side:

  Which edge of the panel the symbol sits on. `"right"` matches the
  styleguide's usual placement, since it puts axis labels on the right;
  `"left"` is for a double-scale chart whose broken axis is the left
  one.

- width, height:

  Size of the symbol in points. The guide specifies a 6pt width (p.25).

- colour:

  Color of the symbol. The guide draws it in black, not in the axis or
  text color.

- stroke:

  Stroke weight in points. The guide specifies 0.4pt.

- ...:

  Other arguments passed to
  [`ggplot2::layer()`](https://ggplot2.tidyverse.org/reference/layer.html).

## Value

A
[`ggplot2::layer()`](https://ggplot2.tidyverse.org/reference/layer.html).

## Details

The symbol is decoration, not a transformation. Truncate the axis in the
usual way – `scale_y_continuous(limits = ...)` or
[`ggplot2::coord_cartesian()`](https://ggplot2.tidyverse.org/reference/coord_cartesian.html)
– and add this layer to declare it. The styleguide never excises a band
from the middle of an axis, so there is nothing here that rescales the
data.

The styleguide (p.25) attaches two rules to this mark:

- Use it when breaking the y-axis on **line, thermometer and scatter**
  charts. Never on a bar or column chart – a truncated bar misstates the
  comparison the bar is making, and the guide's instruction there is to
  use a thermometer chart instead.

- It is **not needed** on indexed, negative or inverted scales, where no
  reader expects the axis to start at zero.

## Aesthetics

None. The layer draws one symbol per panel and takes no data, so its
appearance is set through the `colour`, `stroke`, `width` and `height`
arguments rather than through mapped aesthetics.

## References

*The Economist visual styleguide*, v1.2, 4 May 2017 (internal; Matt
McLean), p.25. <https://archive.org/details/chartstyleguide-20170505>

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
[`geom_timeline_economist_2017`](https://jrnold.github.io/ggthemes/reference/geom_timeline_economist_2017.md),
[`guide_axis_economist_2017()`](https://jrnold.github.io/ggthemes/reference/guide_axis_economist_2017.md),
[`scale_colour_economist_2017()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2017.md),
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md)

## Examples

``` r
library(ggplot2)

# A y-axis truncated well above zero, declared with the styleguide's mark.
approval <- data.frame(
  year = 2005:2016,
  pct = c(62, 70, 68, 52, 44, 58, 70, 74, 71, 66, 44, 54)
)

ggplot(approval, aes(year, pct)) +
  geom_line(colour = economist_2017_pal(type = "line_side")(1)) +
  geom_scale_break_economist_2017() +
  scale_y_continuous(position = "right", guide = guide_axis_economist_2017(), limits = c(30, 80)) +
  scale_x_continuous(labels = economist_2017_year_format()) +
  labs(title = "Mutti's malaise", subtitle = "Approval, % polled", x = NULL, y = NULL) +
  theme_economist_2017(base_size = 7)
```
