# Wall Street Journal threshold areas

Fills the area between a series and a threshold, in one color above it
and another below, as Wall Street Journal charts of purchasing managers'
indexes and business sentiment do: green above 50 for expansion and red
below for contraction. Where the series crosses the threshold between
two observations, the crossing is interpolated, so the two fills meet at
the threshold and do not overlap.

## Usage

``` r
geom_wsj_threshold(
  mapping = NULL,
  data = NULL,
  threshold = 0,
  fill = NULL,
  alpha = 1,
  na.rm = FALSE,
  show.legend = FALSE,
  inherit.aes = TRUE
)
```

## Arguments

- mapping:

  Aesthetic mappings made with
  [`ggplot2::aes()`](https://ggplot2.tidyverse.org/reference/aes.html).

- data:

  The data for the layer. If `NULL`, the default, it is the plot's data.

- threshold:

  A number, the value that divides the two sides, in data units.

- fill:

  Two colors, for above the threshold and then below. If `NULL`, the
  default, these are the mid green and mid red that the charts used from
  2012.

- alpha:

  A number between 0 and 1, the opacity of the fills.

- na.rm:

  Not used: a missing `y` always breaks the fill. Kept for consistency
  with other geoms.

- show.legend:

  If `FALSE`, the default, the layer has no legend key. The fills are
  set on the layer, not mapped, so a key would be gray.

- inherit.aes:

  If `TRUE`, the default, the layer also uses the plot's aesthetics.

## Value

A ggplot2 layer.

## Details

The layer draws only the fills. Draw the series over it with
`geom_line(colour = "black")` and the threshold with
[`geom_hline()`](https://ggplot2.tidyverse.org/reference/geom_abline.html),
and label the two directions with
[`geom_wsj_direction_bar()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_direction_bar.md).

A missing `y` breaks the fill: each run of observations between missing
values is filled on its own, and the gap is left empty. A row with a
missing `x` has no place on the axis, so it is dropped and the fill runs
across it.

The threshold is part of the layer's range, so the y scale always
reaches it, as it reaches the intercept of
[`geom_hline()`](https://ggplot2.tidyverse.org/reference/geom_abline.html).

## Aesthetics

`geom_wsj_threshold()` requires `x` and `y`. Its stat computes `ymin`,
`ymax` and `threshold`; the fill colors are set with `fill`, not mapped.

## See also

Other wsj:
[`geom_wsj_bands()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_bands.md),
[`geom_wsj_callout()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_callout.md),
[`geom_wsj_direction_bar()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_direction_bar.md),
[`scale_colour_wsj()`](https://jrnold.github.io/ggthemes/reference/scale_wsj.md),
[`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md),
[`wsj_label()`](https://jrnold.github.io/ggthemes/reference/wsj_label.md),
[`wsj_pal()`](https://jrnold.github.io/ggthemes/reference/wsj_pal.md),
[`wsj_year_label()`](https://jrnold.github.io/ggthemes/reference/wsj_year_label.md)

## Examples

``` r
library(ggplot2)
pmi <- data.frame(
  month = seq(as.Date("2011-01-01"), by = "month", length.out = 20),
  index = c(
    54.5,
    51.7,
    51.8,
    51.8,
    51.6,
    50.1,
    49.3,
    49.9,
    49.9,
    51,
    47.7,
    48.7,
    48.8,
    49.6,
    48.3,
    48.7,
    48.4,
    49.3,
    48.5,
    47.8
  )
)
p <- ggplot(pmi, aes(month, index)) +
  geom_wsj_threshold(threshold = 50) +
  geom_hline(yintercept = 50) +
  geom_line() +
  theme_wsj()
p


# Label the two sides with a direction bar
p +
  geom_wsj_direction_bar(50, side = "left", offset = 22) +
  coord_cartesian(clip = "off") +
  theme(plot.margin = margin(12, 12, 12, 30))
```
