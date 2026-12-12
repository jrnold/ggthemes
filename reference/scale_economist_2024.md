# Economist color scales (2024 redesign)

Discrete scales use
[`economist_2024_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_pal.md).
The `_gradient` scales use the red or gray sequential ramp of
[`economist_2024_seq_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_gradient_pal.md),
and the `_gradient2` scales the diverging ramp, centered on `midpoint`.

## Usage

``` r
scale_colour_economist_2024(media = c("print", "web"), direction = 1, ...)

scale_color_economist_2024(media = c("print", "web"), direction = 1, ...)

scale_fill_economist_2024(media = c("print", "web"), direction = 1, ...)

scale_colour_gradient_economist_2024(
  palette = c("red", "gray"),
  media = c("print", "web"),
  direction = 1,
  ...,
  na.value = "grey50",
  guide = guide_colourbar_economist_2024()
)

scale_color_gradient_economist_2024(
  palette = c("red", "gray"),
  media = c("print", "web"),
  direction = 1,
  ...,
  na.value = "grey50",
  guide = guide_colourbar_economist_2024()
)

scale_fill_gradient_economist_2024(
  palette = c("red", "gray"),
  media = c("print", "web"),
  direction = 1,
  ...,
  na.value = "grey50",
  guide = guide_colourbar_economist_2024()
)

scale_colour_gradient2_economist_2024(
  media = c("print", "web"),
  direction = 1,
  ...,
  midpoint = 0,
  na.value = "grey50",
  guide = guide_colourbar_economist_2024()
)

scale_color_gradient2_economist_2024(
  media = c("print", "web"),
  direction = 1,
  ...,
  midpoint = 0,
  na.value = "grey50",
  guide = guide_colourbar_economist_2024()
)

scale_fill_gradient2_economist_2024(
  media = c("print", "web"),
  direction = 1,
  ...,
  midpoint = 0,
  na.value = "grey50",
  guide = guide_colourbar_economist_2024()
)
```

## Arguments

- media:

  Either `"print"` or `"web"`.

- direction:

  `1` (the default) for the published order, or `-1` to reverse it.

- ...:

  Passed to
  [`ggplot2::discrete_scale()`](https://ggplot2.tidyverse.org/reference/discrete_scale.html)
  or
  [`ggplot2::continuous_scale()`](https://ggplot2.tidyverse.org/reference/continuous_scale.html).

- palette:

  Either `"red"` or `"gray"`.

- na.value:

  The color for missing values.

- guide:

  The guide for a continuous scale. The default,
  [`guide_colourbar_economist_2024()`](https://jrnold.github.io/ggthemes/reference/guide_colourbar_economist_2024.md),
  sizes the colorbar as the published charts do, and is intended only
  for use with
  [`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md).

- midpoint:

  The data value at the neutral center of the diverging ramp.

## Value

A ggplot2 scale.

## See also

Other economist 2024:
[`economist_2024_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2024_chart.md),
[`economist_2024_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_gradient_pal.md),
[`economist_2024_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_pal.md),
[`geom_gridline_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_gridline_economist_2024.md),
[`geom_ribbon_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_ribbon_economist_2024.md),
[`guide_colourbar_economist_2024()`](https://jrnold.github.io/ggthemes/reference/guide_colourbar_economist_2024.md),
[`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md)

## Examples

``` r
library(ggplot2)

p <- ggplot(mpg, aes(displ, hwy, colour = drv)) +
  geom_point()
p + scale_colour_economist_2024("web") + theme_economist_2024("web")


ggplot(faithfuld, aes(waiting, eruptions, fill = density)) +
  geom_raster() +
  scale_fill_gradient_economist_2024("red", "web") +
  theme_economist_2024("web")


# A diverging ramp, neutral at `midpoint`; direction = -1 puts gray on top
df <- expand.grid(x = 1:10, y = 1:10)
df$z <- df$x - df$y + 3
ggplot(df, aes(x, y, fill = z)) +
  geom_tile() +
  scale_fill_gradient2_economist_2024("web", direction = -1, midpoint = 3) +
  theme_economist_2024("web")
```
