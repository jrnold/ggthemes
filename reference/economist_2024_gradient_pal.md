# Economist continuous color palettes (2024 redesign)

Red and gray sequential ramps, and a gray-to-red diverging ramp, for
charts drawn in the style of *The Economist* since its 2024 redesign.
These are reconstructions rather than sampled house ramps: the web red
ramp comes from a single published map, and the print gray steps are
warm grays between the ground and the text color. Like
[`economist_2024_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_pal.md),
they are provisional and will be updated when a better corpus of
examples is available.

## Usage

``` r
economist_2024_gradient_pal(
  palette = c("red", "gray", "red-gray"),
  media = c("print", "web"),
  direction = 1
)

economist_2024_seq_gradient_pal(
  palette = c("red", "gray"),
  media = c("print", "web"),
  direction = 1
)

economist_2024_div_gradient_pal(media = c("print", "web"), direction = 1)
```

## Arguments

- palette:

  One of `"red"`, `"gray"` or `"red-gray"`.

- media:

  Either `"print"` or `"web"`.

- direction:

  `1` (the default) for the published order, or `-1` to reverse it.

## Value

A continuous palette function that maps values in `[0, 1]` to colors.

## See also

Other economist 2024:
[`economist_2024_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2024_chart.md),
[`economist_2024_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_pal.md),
[`geom_gridline_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_gridline_economist_2024.md),
[`geom_ribbon_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_ribbon_economist_2024.md),
[`guide_colourbar_economist_2024()`](https://jrnold.github.io/ggthemes/reference/guide_colourbar_economist_2024.md),
[`scale_colour_economist_2024()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2024.md),
[`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md)

## Examples

``` r
library(scales)
show_col(economist_2024_seq_gradient_pal("red", "web")(seq(0, 1, length.out = 9)))

show_col(economist_2024_div_gradient_pal("print")(seq(0, 1, length.out = 7)))
```
