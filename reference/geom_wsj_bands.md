# Wall Street Journal alternating bands

Shades every other interval between the y-axis breaks, starting from the
lowest, as Wall Street Journal charts of 2011 and 2012 did in place of
dotted reference rules. Add it before the data layers so it draws behind
them, and drop the rules with `theme_wsj(rules = "none")`.

## Usage

``` r
geom_wsj_bands(paper = c("ivory", "gray", "pale_blue"), fill = NULL)
```

## Arguments

- paper:

  A string, the field the bands sit on, which sets the band color:
  `"ivory"` (`#efe4c9`), the default, `"gray"` (`#dddddd`) or
  `"pale_blue"` (`#d7e4ee`), all measured on published charts.

- fill:

  A color for the bands. If `NULL`, the default, `paper` sets it.

## Value

A ggplot2 layer.

## Details

The bands follow the breaks of the y scale, so set the breaks on the
scale rather than on the layer. On a reversed scale they start from the
lowest break on the panel. Only Cartesian coordinates are supported, and
not flipped ones: under
[`coord_flip()`](https://ggplot2.tidyverse.org/reference/coord_flip.html)
or
[`coord_polar()`](https://ggplot2.tidyverse.org/reference/coord_radial.html)
the layer is an error.

The charts shade a recession or another period behind the data in the
same tint. Draw such a band with `annotate("rect", ...)` and
`fill = ggthemes_data$wsj$bands[["ivory"]]`, or the band of another
field.

## See also

Other wsj:
[`geom_wsj_callout()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_callout.md),
[`geom_wsj_direction_bar()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_direction_bar.md),
[`geom_wsj_threshold()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_threshold.md),
[`scale_colour_wsj()`](https://jrnold.github.io/ggthemes/reference/scale_wsj.md),
[`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md),
[`wsj_label()`](https://jrnold.github.io/ggthemes/reference/wsj_label.md),
[`wsj_pal()`](https://jrnold.github.io/ggthemes/reference/wsj_pal.md),
[`wsj_year_label()`](https://jrnold.github.io/ggthemes/reference/wsj_year_label.md)

## Examples

``` r
library("ggplot2")
ggplot(economics, aes(date, psavert)) +
  geom_wsj_bands() +
  geom_line(colour = wsj_pal()(1)) +
  scale_y_continuous(labels = wsj_label(suffix = "%")) +
  theme_wsj(rules = "none")
```
