# Economist 2017 footnote symbols

The footnote symbols of *The Economist visual styleguide* (v1.2, 4 May
2017, p.5), in their order of use: `*`, `†`, `‡`, `§`, then the same
four doubled. The guide stops at eight; beyond that the pattern
continues, tripling the symbols and so on. The symbols are also in
`ggthemes_data$economist_2017$footnotes`.

## Usage

``` r
economist_2017_footnote(n)
```

## Arguments

- n:

  Which footnotes, counting from 1.

## Value

A character vector of symbols, one for each element of `n`.

## References

*The Economist visual styleguide*, v1.2, 4 May 2017 (internal; Matt
McLean), p.5. <https://archive.org/details/chartstyleguide-20170505>

## See also

Other economist 2017:
[`economist_2017_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2017_chart.md),
[`economist_2017_font()`](https://jrnold.github.io/ggthemes/reference/economist_2017_font.md),
[`economist_2017_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_gradient_pal.md),
[`economist_2017_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_pal.md),
[`economist_2017_size()`](https://jrnold.github.io/ggthemes/reference/economist_2017_size.md),
[`economist_2017_year()`](https://jrnold.github.io/ggthemes/reference/economist_2017_year.md),
[`geom_label_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_label_economist_2017.md),
[`geom_scale_break_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_scale_break_economist_2017.md),
[`geom_timeline_economist_2017`](https://jrnold.github.io/ggthemes/reference/geom_timeline_economist_2017.md),
[`guide_axis_economist_2017()`](https://jrnold.github.io/ggthemes/reference/guide_axis_economist_2017.md),
[`scale_colour_economist_2017()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2017.md),
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md)

## Examples

``` r
## The first eight, as the guide gives them
economist_2017_footnote(1:8)
#> [1] "*"  "†"  "‡"  "§"  "**" "††" "‡‡" "§§"

## Beyond eight, the pattern continues
economist_2017_footnote(9)
#> [1] "***"

## Mark the annotated text and start the footnote with the same symbol
library(ggplot2)
p <- ggplot(economics, aes(date, psavert)) +
  geom_line(colour = economist_2017_pal()(1)) +
  labs(
    title = "Saving grace",
    subtitle = paste0("United States, personal saving rate", economist_2017_footnote(1), ", %"),
    caption = "Source: US Bureau of Economic Analysis",
    x = NULL,
    y = NULL
  ) +
  theme_economist_2017(base_size = 7)
economist_2017_chart(
  p,
  footnote = paste0(economist_2017_footnote(1), "Seasonally adjusted"),
  number = 1
)
```
