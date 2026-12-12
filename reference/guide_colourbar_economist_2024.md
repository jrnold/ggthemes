# Economist colorbar (2024 redesign)

A
[`ggplot2::guide_colourbar()`](https://ggplot2.tidyverse.org/reference/guide_colourbar.html)
sized like the color keys of *The Economist*'s 2024 charts: a long, thin
bar with its labels above it and black ticks across it. The one
continuous key in the sample, on the web map `20260801_WOM946`, is a bar
207px long and 10px tall, about 13.8 and 0.67 times its 15px labels. The
guide reads the label size from the plot's theme when it is drawn, so
the bar scales with the `base_size` of
[`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md).

## Usage

``` r
guide_colourbar_economist_2024(...)

guide_colorbar_economist_2024(...)
```

## Arguments

- ...:

  Passed to
  [`ggplot2::guide_colourbar()`](https://ggplot2.tidyverse.org/reference/guide_colourbar.html).
  Anything set in its `theme` argument overrides the sizes above.

## Value

A guide.

## Details

The guide sets its own shape: ggplot2 makes a colorbar five legend keys
long, and the keys of
[`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md)
are sized for discrete legends. The bar's length and width, the labels'
position and margin, and the ticks are the guide's, whatever the plot's
theme sets, so `+ theme(legend.key.width = ...)` does not change them.
To change them, set them in the guide's own `theme` argument, or use
`guide = "colourbar"` for ggplot2's colorbar. The continuous scales of
[`scale_colour_gradient_economist_2024()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2024.md)
use this guide by default; pass it as `guide` to use it with any other
continuous scale.

## Warning

This guide is intended only for plots drawn with
[`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md).
It takes its label size, colors and rule widths from the plot's theme,
and its sizes are fixed multiples of the label size measured on the 2024
charts. With any other theme there is no guarantee how it looks or that
it suits the theme.

## See also

Other economist 2024:
[`economist_2024_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2024_chart.md),
[`economist_2024_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_gradient_pal.md),
[`economist_2024_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_pal.md),
[`geom_gridline_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_gridline_economist_2024.md),
[`geom_ribbon_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_ribbon_economist_2024.md),
[`scale_colour_economist_2024()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2024.md),
[`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md)

## Examples

``` r
library(ggplot2)
ggplot(faithfuld, aes(waiting, eruptions, fill = density)) +
  geom_raster() +
  scale_fill_viridis_c(guide = guide_colourbar_economist_2024()) +
  theme_economist_2024("web")
```
