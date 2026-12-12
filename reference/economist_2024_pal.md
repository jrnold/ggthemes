# Economist color palette (2024 redesign)

The categorical palette of the charts *The Economist* has drawn since
its redesign of March 2024, reverse-engineered from published charts:
there is no public style guide for it. The order is red, salmon, blue,
light blue, dark gray and light gray. Print and web use different
production values of each color.

A palette of one color is the brighter red of plain single-series
charts, not the first color of the full palette: the published charts
keep the deeper red for emphasis in charts with more than one series,
and rarely use both in one chart. Reversing the palette does not change
this: one color is that red in either direction.

The colors are those observed in published charts. Most of the print
colors could not be matched exactly to print swatches: the simplest CMYK
build for each, rendered through U.S. Web Coated (SWOP) v2, matches the
red and dark gray exactly but only comes close to the others, and no
build reproduces the text color. The builds are in
`ggthemes_data$economist_2024$print$palette` (see
[ggthemes_data](https://jrnold.github.io/ggthemes/reference/ggthemes_data.md)).

The palettes are provisional and will be updated when a better corpus of
examples is available.

## Usage

``` r
economist_2024_pal(media = c("print", "web"), direction = 1)
```

## Arguments

- media:

  Either `"print"` or `"web"`.

- direction:

  `1` (the default) for the published order, or `-1` to reverse it.

## Value

A palette function that takes the number of colors required.

## See also

Other economist 2024:
[`economist_2024_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2024_chart.md),
[`economist_2024_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_gradient_pal.md),
[`geom_gridline_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_gridline_economist_2024.md),
[`geom_ribbon_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_ribbon_economist_2024.md),
[`guide_colourbar_economist_2024()`](https://jrnold.github.io/ggthemes/reference/guide_colourbar_economist_2024.md),
[`scale_colour_economist_2024()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2024.md),
[`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md)

## Examples

``` r
library(scales)
show_col(economist_2024_pal("print")(6))

show_col(economist_2024_pal("web")(6))

# One color is the brighter red of single-series charts
economist_2024_pal("web")(1)
#> [1] "#F6423C"
```
