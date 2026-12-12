# Economist 2017 color scales

Color and fill scales for *The Economist visual styleguide* (v1.2, 4 May
2017). The discrete scales use
[`economist_2017_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_pal.md);
the `_c` scales are continuous and use
[`economist_2017_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_gradient_pal.md).

## Usage

``` r
scale_colour_economist_2017(
  media = c("print", "web"),
  set = c("primary", "bright", "dark"),
  type = c("bar_side", "stacked", "line_side", "dot", "pie"),
  ...
)

scale_color_economist_2017(
  media = c("print", "web"),
  set = c("primary", "bright", "dark"),
  type = c("bar_side", "stacked", "line_side", "dot", "pie"),
  ...
)

scale_fill_economist_2017(
  media = c("print", "web"),
  set = c("primary", "bright", "dark"),
  type = c("bar_side", "stacked", "line_side", "dot", "pie"),
  ...
)

scale_colour_economist_2017_c(
  hue = "blue",
  direction = 1,
  media = c("print", "web"),
  guide = "colourbar",
  ...
)

scale_color_economist_2017_c(
  hue = "blue",
  direction = 1,
  media = c("print", "web"),
  guide = "colourbar",
  ...
)

scale_fill_economist_2017_c(
  hue = "blue",
  direction = 1,
  media = c("print", "web"),
  guide = "colourbar",
  ...
)
```

## Arguments

- media:

  Either `"print"` or `"web"`. Both media have the same palettes; each
  reads its own complete spec in
  [ggthemes_data](https://jrnold.github.io/ggthemes/reference/ggthemes_data.md).

- set:

  `"primary"` is the six-color palette, in the order given by `type`.
  `"bright"` (four colors) and `"dark"` (three colors) are the guide's
  supporting sets "for multi-category charts where high contrast is
  needed" (p.11); they have no per-chart-type order, so `type` is
  ignored for them.

- type:

  For `set = "primary"` only: which chart type's color order to use.
  `"bar_side"` is bar or column, side by side (p.13), and is the guide's
  default reading order; `"stacked"` is bar, column or line, stacked
  (pp.14, 16); `"line_side"` is line, side by side (p.15); `"dot"` is
  thermometer or scatter (pp.17-18); and `"pie"` is pie or doughnut
  (p.20).

- ...:

  Other arguments passed on to
  [`ggplot2::discrete_scale()`](https://ggplot2.tidyverse.org/reference/discrete_scale.html)
  or
  [`ggplot2::continuous_scale()`](https://ggplot2.tidyverse.org/reference/continuous_scale.html).

- hue:

  One of `"red"`, `"blue"`, `"cyan"`, `"green"`, `"yellow"`, `"olive"`,
  `"purple"`, `"gold"` or `"grey"`.

- direction:

  `1` maps low values to the lightest step; `-1` reverses the ramp.

- guide:

  Type of legend. Use `"colourbar"` for a continuous color bar, or
  `"legend"` for a discrete legend.

## Value

A ggplot2 scale object.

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
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md)

## Examples

``` r
library(ggplot2)

p <- ggplot(mpg, aes(displ, hwy, colour = drv)) +
  geom_point() +
  scale_y_continuous(position = "right", guide = guide_axis_economist_2017()) +
  labs(x = NULL, y = NULL)

p + scale_colour_economist_2017(type = "dot") + theme_economist_2017(base_size = 7)

p + scale_colour_economist_2017("web") + theme_economist_2017("web", base_size = 7)


## Continuous data uses one hue's equal-lightness ramp
ggplot(faithfuld, aes(waiting, eruptions, fill = density)) +
  geom_raster() +
  scale_fill_economist_2017_c(hue = "cyan") +
  theme_economist_2017("web", base_size = 7)
```
