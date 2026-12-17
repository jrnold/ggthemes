# Wall Street Journal axis labels

Labels a continuous axis the way published Wall Street Journal charts
do: the unit symbol is printed once, on the topmost break, and every
other break is left bare. A y axis then reads `$120`, `110`, `100`
rather than repeating the symbol on every tick.

## Usage

``` r
wsj_label(
  ...,
  prefix = "",
  suffix = "",
  drop_lowest = FALSE,
  hang = TRUE,
  top = c("largest", "smallest")
)
```

## Arguments

- ...:

  Passed to
  [`scales::label_comma()`](https://scales.r-lib.org/reference/label_number.html),
  for example `accuracy`. They must be named, and an argument that
  [`label_comma()`](https://scales.r-lib.org/reference/label_number.html)
  does not take is an error.

- prefix:

  A string, the symbol placed before the largest break's label, such as
  `"$"`.

- suffix:

  A string, the symbol placed after the largest break's label, such as
  `"%"`.

- drop_lowest:

  If `TRUE`, blanks the bottom break, the one at the other end of the
  axis from `top`. Some WSJ charts omit it where the axis meets the
  panel edge; most print it, so the default is `FALSE`.

- hang:

  If `TRUE` (the default), hangs the suffix past the right edge of the
  other labels. The labels are then returned as plotmath expressions, so
  use `hang = FALSE` for text that is not an axis label, or on an x
  axis. With no `suffix` there is nothing to hang, and the labels look
  the same either way.

- top:

  Which break is drawn at the top of the axis and gets the unit:
  `"largest"` (the default) for an ordinary axis, or `"smallest"` for a
  reversed one, such as
  [`scale_y_reverse()`](https://ggplot2.tidyverse.org/reference/scale_continuous.html).

## Value

A function suitable for a scale's `labels` argument. It returns an
expression vector when `hang` is `TRUE` and a character vector when it
is `FALSE`.

## Details

The symbol goes on the largest break, whatever the order of `breaks`.
That is the topmost label on an ordinary y axis. A label function can't
see the scale's transformation, so on a reversed axis
([`scale_y_reverse()`](https://ggplot2.tidyverse.org/reference/scale_continuous.html))
use `top = "smallest"` to keep the symbol on the topmost label.

The charts right-align the y labels on their numbers and let the unit
hang outside the column: `8%` over `6` puts the `8` above the `6` and
the `%` out toward the plot, and `$120` over `100` hangs the `$` to the
left.
[`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md)
right-aligns the labels, which hangs a prefix by itself; with
`hang = TRUE` every other label carries an invisible copy of the suffix,
so the suffix hangs too.

## See also

Other wsj:
[`geom_wsj_bands()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_bands.md),
[`geom_wsj_callout()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_callout.md),
[`geom_wsj_direction_bar()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_direction_bar.md),
[`geom_wsj_threshold()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_threshold.md),
[`scale_colour_wsj()`](https://jrnold.github.io/ggthemes/reference/scale_wsj.md),
[`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md),
[`wsj_pal()`](https://jrnold.github.io/ggthemes/reference/wsj_pal.md),
[`wsj_year_label()`](https://jrnold.github.io/ggthemes/reference/wsj_year_label.md)

## Examples

``` r
library("ggplot2")
p <- ggplot(economics, aes(date, psavert)) +
  geom_line() +
  theme_wsj()
p + scale_y_continuous(labels = wsj_label(suffix = "%"))
```
