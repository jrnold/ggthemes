# Label a value axis with the classic Economist plus/minus convention

Classic *The Economist* charts label the negative side of a value axis
without minus signs, and mark the sides of zero with a plus and a minus
sign instead: on a vertical axis a "+" above the zero and a "–" below
it, and on a horizontal axis "– 0 +". The print charts of 2012 to 2015
do this on about 90% of panels with negative values, of every chart
type. Draw the zero line in red, as the charts do, with
`geom_hline(yintercept = 0, colour = "#E3120B")`.

## Usage

``` r
economist_plus_minus(x, direction = c("vertical", "horizontal"), ...)

economist_plus_minus_format(direction = c("vertical", "horizontal"), ...)
```

## Arguments

- x:

  A numeric vector of axis breaks.

- direction:

  The direction of the axis: `"vertical"`, for a y axis, or
  `"horizontal"`, for an x axis such as the value axis of a horizontal
  bar chart.

- ...:

  Passed to [`format()`](https://rdrr.io/r/base/format.html).

## Value

`economist_plus_minus()` returns a character vector, with `NA` wherever
`x` is `NA`. `economist_plus_minus_format()` returns a function of a
single argument `x` that returns a character vector, for use as a
scale's `labels`.

## See also

Other themes economist:
[`economist_chart()`](https://jrnold.github.io/ggthemes/reference/economist_chart.md),
[`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)

## Examples

``` r
economist_plus_minus(c(-10, -5, 0, 5, 10))
#> [1] "10"      "5"       "+\n0\n–" "5"       "10"     
economist_plus_minus(c(-5, 0, 5, 10), direction = "horizontal")
#> [1] "5"     "– 0 +" "5"     "10"   

library(ggplot2)
df <- data.frame(year = 2003:2012, balance = c(3.5, 0.6, 0.1, 3, 2.4, 0, 2, 0.7, 0.2, -2.7))
ggplot(df, aes(year, balance)) +
  geom_col(fill = economist_pal()(1)) +
  geom_hline(yintercept = 0, colour = "#E3120B") +
  scale_y_continuous(position = "right", labels = economist_plus_minus_format()) +
  theme_economist()
```
