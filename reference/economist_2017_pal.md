# Economist 2017 color palette

The categorical palettes of *The Economist visual styleguide* (v1.2, 4
May 2017), the design *The Economist* introduced in 2017 and used until
its 2024 redesign. Print and web charts use the same palettes: the
guide's own web charts (pp.3, 7, 9, 24) are drawn in the print colors
and follow the print color orders.

## Usage

``` r
economist_2017_pal(
  media = c("print", "web"),
  set = c("primary", "bright", "dark"),
  type = c("bar_side", "stacked", "line_side", "dot", "pie")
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

## Value

A palette function. It takes the number of colors `n` and returns a
character vector of `n` hex colors, and can be used as the `palette`
argument of
[`ggplot2::discrete_scale()`](https://ggplot2.tidyverse.org/reference/discrete_scale.html).

## Details

The palette is not one fixed order. Each chart-type page of the guide
(pp.13-20) carries its own numbered color order. They are reorderings of
the same six hues, and come in five distinct sequences, chosen with
`type`.

## References

*The Economist visual styleguide*, v1.2, 4 May 2017 (internal; Matt
McLean), pp.11-20.
<https://archive.org/details/chartstyleguide-20170505>

## See also

Other economist 2017:
[`economist_2017_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2017_chart.md),
[`economist_2017_font()`](https://jrnold.github.io/ggthemes/reference/economist_2017_font.md),
[`economist_2017_footnote()`](https://jrnold.github.io/ggthemes/reference/economist_2017_footnote.md),
[`economist_2017_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_gradient_pal.md),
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

## The side-by-side bar order, the guide's default
show_col(economist_2017_pal()(6))


## Ordered for a line chart
show_col(economist_2017_pal(type = "line_side")(6))


## The high-contrast supporting sets
show_col(economist_2017_pal(set = "bright")(4))

show_col(economist_2017_pal(set = "dark")(3))


## Web charts use the same palettes
identical(economist_2017_pal("web")(6), economist_2017_pal("print")(6))
#> [1] TRUE
```
