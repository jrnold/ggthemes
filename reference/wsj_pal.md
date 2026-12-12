# Wall Street Journal color palettes (discrete)

Palettes measured on the Wall Street Journal's web graphics of
2010–2014, named for the jobs they do in a chart.

## Usage

``` r
wsj_pal(palette = "categorical")
```

## Arguments

- palette:

  A string, the palette to use. One of `"comparison"`,
  `"actual_forecast"`, `"direction"`, `"bright"`, `"bright_light"`,
  `"categorical"`, `"categorical_us"`, `"categorical_light"`, `"blues"`,
  `"greens"`, `"reds"`, `"golds"`, `"oranges"`.

## Value

A palette function. It takes the number of colors `n` and returns a
character vector of `n` hex colors, and can be used as the `palette`
argument of
[`ggplot2::discrete_scale()`](https://ggplot2.tidyverse.org/reference/discrete_scale.html).
Asking for more colors than the palette holds (seven for the shade
families) warns and fills the rest with `NA`.

## Details

- `"categorical"` (the default): red, steel blue, green, black, gold and
  orange. Red is the usual color of a single series and the first of
  two; steel blue is the second. Black and gold follow, the order of the
  Asia desks' charts with three or more lines.

- `"categorical_us"`: red, navy, dark green, black, orange and gold, the
  order of the US desks' charts with three or more lines.

- `"direction"`: green for gains and red for losses.

- `"comparison"`: a highlighted bar and the rest. WSJ highlights with a
  darker shade of the same hue and a bold label, not by graying out the
  others. Use `"greens"`, `"reds"` or `"golds"` to highlight in another
  hue.

- `"actual_forecast"`: a steel-blue actual value and a pale forecast.

- `"blues"`, `"greens"`, `"reds"`, `"golds"` and `"oranges"`: sequential
  shades of one hue, darkest first, for stacks and highlights. The first
  three are the shades of the charts, except the lightest orange, which
  is not measured: it is a 55% tint of the mid orange, the tint that
  makes the light step of every other family. Up to seven are available,
  and those past the third are not measured either: the fourth is a 55%
  tint of the third, and the rest are midpoints in RGB between
  neighboring shades.

- `"bright"`: royal blue, red, green, black and yellow, the saturated
  colors of the US desks' charts before the October 2011 redesign.
  `"bright_light"` holds the pale shades of its first three colors.

`"categorical_light"` holds the pale tint the charts pair with each
`"categorical"` color. It sits at roughly 1.2–2.2 contrast against the
ivory field, so it is a fill for forecasts, stack segments and context
bars, not a color for thin lines or text.

## Deprecated palettes

**\[deprecated\]**

The pre-8.0.0 palettes `"rgby"`, `"red_green"`, `"black_green"`,
`"dem_rep"` and `"colors6"` still resolve, with a deprecation warning,
to the colors they always returned, so existing plots are unchanged.
None has a like-for-like successor: `"direction"` and `"categorical"`
serve the same roles as `"red_green"` and `"colors6"` but with different
colors, so switching to them will change a plot.

## See also

Other wsj:
[`geom_wsj_bands()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_bands.md),
[`geom_wsj_callout()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_callout.md),
[`geom_wsj_direction_bar()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_direction_bar.md),
[`geom_wsj_threshold()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_threshold.md),
[`scale_colour_wsj()`](https://jrnold.github.io/ggthemes/reference/scale_wsj.md),
[`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md),
[`wsj_label()`](https://jrnold.github.io/ggthemes/reference/wsj_label.md),
[`wsj_year_label()`](https://jrnold.github.io/ggthemes/reference/wsj_year_label.md)

## Examples

``` r
wsj_pal()(6)
#> [1] "#c72e29" "#5d8ca8" "#65a479" "#000000" "#be9c2e" "#fb832d"

scales::show_col(wsj_pal("blues")(3))


# Past the measured shades, the palette adds lighter tints and midpoints
scales::show_col(wsj_pal("blues")(7))
```
