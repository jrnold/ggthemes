# Label a dated axis in the Economist 2017 style

Truncates year labels to their last two digits, keeping the first
labeled year and every century boundary in full:
`1948 52 56 ... 96 2000 04 08`. Where no century boundary is labeled,
the first year of the new century is in full: `1970 90 2010`. This is
the convention on every dated axis in *The Economist visual styleguide*
(v1.2, 4 May 2017) – see pp.6, 7, 13, 15, 16 and 23 – and it keeps a
crowded time axis readable without losing the reader's anchor.

## Usage

``` r
economist_2017_year(x, ...)

economist_2017_year_format(...)
```

## Arguments

- x:

  A numeric vector of years to format.

- ...:

  Passed to [`format()`](https://rdrr.io/r/base/format.html), used for
  the years shown in full.

## Value

`economist_2017_year()` returns a character vector.
`economist_2017_year_format()` returns a function of a single argument
`x` that returns a character vector, for use as a scale's `labels`.

## Details

Values that are not whole years are left in full rather than truncated,
since a two-digit form would be misleading for them.

## See also

Other economist 2017:
[`economist_2017_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2017_chart.md),
[`economist_2017_font()`](https://jrnold.github.io/ggthemes/reference/economist_2017_font.md),
[`economist_2017_footnote()`](https://jrnold.github.io/ggthemes/reference/economist_2017_footnote.md),
[`economist_2017_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_gradient_pal.md),
[`economist_2017_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_pal.md),
[`economist_2017_size()`](https://jrnold.github.io/ggthemes/reference/economist_2017_size.md),
[`geom_label_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_label_economist_2017.md),
[`geom_scale_break_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_scale_break_economist_2017.md),
[`geom_timeline_economist_2017`](https://jrnold.github.io/ggthemes/reference/geom_timeline_economist_2017.md),
[`guide_axis_economist_2017()`](https://jrnold.github.io/ggthemes/reference/guide_axis_economist_2017.md),
[`scale_colour_economist_2017()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2017.md),
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md)

## Examples

``` r
economist_2017_year(c(1948, 1952, 1956, 2000, 2004))
#> [1] "1948" "52"   "56"   "2000" "04"  
```
