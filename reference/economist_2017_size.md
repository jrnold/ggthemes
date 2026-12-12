# Economist 2017 chart sizes

The chart sizes of *The Economist visual styleguide* (v1.2, 4 May 2017,
p.4), for drawing a chart at the size the guide specifies: pass the
result to
[`ggplot2::ggsave()`](https://ggplot2.tidyverse.org/reference/ggsave.html),
or use it for a knitr figure's `fig.width` and `fig.height`.

## Usage

``` r
economist_2017_size(size = "one_column", height = NULL, units = c("in", "pt"))
```

## Arguments

- size:

  The chart size; see the table.

- height:

  The chart's height, in points. Required unless `size` has a fixed
  height, which it then overrides.

- units:

  The units of the result: `"in"` (inches, as
  [`ggplot2::ggsave()`](https://ggplot2.tidyverse.org/reference/ggsave.html)
  and knitr expect) or `"pt"` (points).

## Value

A named numeric vector, `c(width = , height = )`, in `units`.

## Details

The guide fixes the width of every size, and the height of only two: the
leader block (83.5pt, p.4) and the Espresso lead image (160pt, p.9). For
the others, give the height. All the sizes, with the web widths the
guide gives for some of them, are in
`ggthemes_data$economist_2017$sizes`.

|                                 |            |             |
|---------------------------------|------------|-------------|
| `size`                          | Width (pt) | Height (pt) |
| `"one_column"`                  | 160        |             |
| `"two_column"`                  | 332        |             |
| `"three_column"`                | 504        |             |
| `"leader"`                      | 117        | 83.5        |
| `"free_exchange"`               | 245        |             |
| `"espresso"`                    | 160        | 160         |
| `"special_half_column"`         | 117        |             |
| `"special_two_thirds_column"`   | 160        |             |
| `"special_one_column"`          | 245        |             |
| `"special_two_and_half_column"` | 332        |             |

The `special_` sizes are for special reports, Technology Quarterly and
essays, which are set on a different grid.

## References

*The Economist visual styleguide*, v1.2, 4 May 2017 (internal; Matt
McLean), pp.4, 8-9.
<https://archive.org/details/chartstyleguide-20170505>

## See also

Other economist 2017:
[`economist_2017_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2017_chart.md),
[`economist_2017_font()`](https://jrnold.github.io/ggthemes/reference/economist_2017_font.md),
[`economist_2017_footnote()`](https://jrnold.github.io/ggthemes/reference/economist_2017_footnote.md),
[`economist_2017_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_gradient_pal.md),
[`economist_2017_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_pal.md),
[`economist_2017_year()`](https://jrnold.github.io/ggthemes/reference/economist_2017_year.md),
[`geom_label_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_label_economist_2017.md),
[`geom_scale_break_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_scale_break_economist_2017.md),
[`geom_timeline_economist_2017`](https://jrnold.github.io/ggthemes/reference/geom_timeline_economist_2017.md),
[`guide_axis_economist_2017()`](https://jrnold.github.io/ggthemes/reference/guide_axis_economist_2017.md),
[`scale_colour_economist_2017()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2017.md),
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md)

## Examples

``` r
library(ggplot2)

## A one-column chart, 160pt wide, in inches
economist_2017_size("one_column", height = 165)
#>    width   height 
#> 2.222222 2.291667 

## Leader blocks have a fixed height
economist_2017_size("leader")
#>    width   height 
#> 1.625000 1.159722 
economist_2017_size("leader", units = "pt")
#>  width height 
#>  117.0   83.5 

## Save a chart at the size the guide specifies
p <- ggplot(economics, aes(date, unemploy / 1000)) +
  geom_line(colour = economist_2017_pal()(1)) +
  labs(title = "Out of work", subtitle = "United States, unemployed, m", x = NULL, y = NULL) +
  theme_economist_2017(base_size = 7)
size <- economist_2017_size("two_column", height = 200)
path <- tempfile(fileext = ".png")
ggsave(path, economist_2017_chart(p), width = size[["width"]], height = size[["height"]])
```
