# Wall Street Journal year labels

Labels a time axis the way Wall Street Journal charts do: the first year
in full and the rest abbreviated with an apostrophe, so an axis reads
`2011`, `'12`, `'13`.

## Usage

``` r
wsj_year_label()
```

## Value

A function suitable for a scale's `labels` argument. It accepts `Date`
and `POSIXt` breaks, or years as numbers, and returns a character vector
of labels: the earliest year in full, the others abbreviated, and `NA`
for a missing break.

## Details

WSJ charts usually set each label just right of a tick that marks the
start of the year, rather than centered under it. Get that with
`theme(axis.text.x = element_text(hjust = 0))`.

Each break is labeled with its year alone, so set the breaks at the
starts of years: breaks every month would repeat each year. Numeric
breaks are rounded to the nearest year, so `2010.4` is labeled as
`2010`. Missing and infinite breaks are labeled `NA`.

## See also

Other wsj:
[`geom_wsj_bands()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_bands.md),
[`geom_wsj_callout()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_callout.md),
[`geom_wsj_direction_bar()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_direction_bar.md),
[`geom_wsj_threshold()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_threshold.md),
[`scale_colour_wsj()`](https://jrnold.github.io/ggthemes/reference/scale_wsj.md),
[`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md),
[`wsj_label()`](https://jrnold.github.io/ggthemes/reference/wsj_label.md),
[`wsj_pal()`](https://jrnold.github.io/ggthemes/reference/wsj_pal.md)

## Examples

``` r
library("ggplot2")
ggplot(economics, aes(date, unemploy / 1000)) +
  geom_line(colour = wsj_pal()(1)) +
  scale_x_date(
    breaks = as.Date(paste0(seq(1970, 2010, by = 10), "-01-01")),
    labels = wsj_year_label()
  ) +
  theme_wsj() +
  theme(axis.text.x = element_text(hjust = 0))
```
