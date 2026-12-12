# Economist color palette (discrete)

The classic *The Economist* chart palette: blues, grays, and greens,
chosen and ordered for the number of colors requested. Red is not
included in these palettes; *The Economist* reserves it to mark
important data.

## Usage

``` r
economist_pal(fill = TRUE)
```

## Arguments

- fill:

  If `TRUE` (the default), use the fill palette; otherwise, use the line
  palette. The two palettes choose and order the colors differently.

## Value

A palette function. It takes the number of colors `n` and returns a
character vector of `n` hex colors, and can be used as the `palette`
argument of
[`ggplot2::discrete_scale()`](https://ggplot2.tidyverse.org/reference/discrete_scale.html).

## Details

The fill palette gives the colour sets that the print charts of 2012 to
2015 use most for series of equal emphasis: dark blue for one series;
blue and dark blue for two; blue-gray, dark blue and blue for three,
with gray added for four; light blue and gray added for five; and light
green for a sixth. Stacks run from the baseline outwards in the same
order. The charts drew an "other" category in gray, after the other
series: give it the last level of the factor and set its colour with
[`ggplot2::scale_fill_manual()`](https://ggplot2.tidyverse.org/reference/scale_manual.html).

The colors are the print specs of the palette, inferred as CMYK,
rendered through US Web Coated SWOP, as the web images of the print
charts usually showed them. The CMYK are in
`ggthemes_data$economist$palette` (see
[ggthemes_data](https://jrnold.github.io/ggthemes/reference/ggthemes_data.md)).

## See also

Other color economist:
[`economist_seq_pal()`](https://jrnold.github.io/ggthemes/reference/economist_seq_pal.md),
[`scale_colour_economist()`](https://jrnold.github.io/ggthemes/reference/scale_economist.md),
[`scale_colour_economist_c()`](https://jrnold.github.io/ggthemes/reference/scale_economist_seq.md)

## Examples

``` r
library(scales)

show_col(economist_pal()(6))

## fill palette
show_col(economist_pal(fill = TRUE)(6))
```
