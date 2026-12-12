# Economist 2017 continuous color palette

Interpolates one of the "equal lightness colour scales" of *The
Economist visual styleguide* (v1.2, 4 May 2017, p.12): six steps of one
hue, of even perceived lightness, for ordered and continuous data. Low
values get the lightest step. The guide gives them on its web palette
page; print and web use the same ramps.

## Usage

``` r
economist_2017_gradient_pal(
  hue = "blue",
  direction = 1,
  media = c("print", "web")
)
```

## Arguments

- hue:

  One of `"red"`, `"blue"`, `"cyan"`, `"green"`, `"yellow"`, `"olive"`,
  `"purple"`, `"gold"` or `"grey"`.

- direction:

  `1` maps low values to the lightest step; `-1` reverses the ramp.

- media:

  Either `"print"` or `"web"`. Both media have the same palettes; each
  reads its own complete spec in
  [ggthemes_data](https://jrnold.github.io/ggthemes/reference/ggthemes_data.md).

## Value

A palette function. It takes a numeric vector of values between 0 and 1
and returns hex colors, and can be used as the `palette` argument of
[`ggplot2::continuous_scale()`](https://ggplot2.tidyverse.org/reference/continuous_scale.html).

## References

*The Economist visual styleguide*, v1.2, 4 May 2017 (internal; Matt
McLean), p.12. <https://archive.org/details/chartstyleguide-20170505>

## See also

Other economist 2017:
[`economist_2017_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2017_chart.md),
[`economist_2017_font()`](https://jrnold.github.io/ggthemes/reference/economist_2017_font.md),
[`economist_2017_footnote()`](https://jrnold.github.io/ggthemes/reference/economist_2017_footnote.md),
[`economist_2017_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_pal.md),
[`economist_2017_size()`](https://jrnold.github.io/ggthemes/reference/economist_2017_size.md),
[`economist_2017_year()`](https://jrnold.github.io/ggthemes/reference/economist_2017_year.md),
[`geom_label_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_label_economist_2017.md),
[`geom_scale_break_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_scale_break_economist_2017.md),
[`geom_timeline_economist_2017`](https://jrnold.github.io/ggthemes/reference/geom_timeline_economist_2017.md),
[`guide_axis_economist_2017()`](https://jrnold.github.io/ggthemes/reference/guide_axis_economist_2017.md),
[`scale_colour_economist_2017()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2017.md),
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md)

## Examples

``` r
library(scales)

show_col(economist_2017_gradient_pal("blue")(seq(0, 1, length.out = 6)))

show_col(economist_2017_gradient_pal("red", direction = -1)(seq(0, 1, length.out = 6)))
```
