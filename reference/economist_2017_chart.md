# Finish an Economist 2017 chart

Finishes a plot styled with
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md)
as a chart of *The Economist visual styleguide* (v1.2, 4 May 2017). It
draws what sits outside anything
[`ggplot2::theme()`](https://ggplot2.tidyverse.org/reference/theme.html)
can set, and lays the plot out as the guide does:

## Usage

``` r
economist_2017_chart(
  plot,
  media = c("print", "web"),
  footnote = NULL,
  number = NULL,
  tab = c(15, 5)
)
```

## Arguments

- plot:

  A ggplot styled with
  [`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md).

- media:

  Either `"print"` or `"web"`. Use the same medium as the theme.

- footnote:

  Text for the footnote, or `NULL` for none. It is set in the style of
  the source line (the theme's `plot.caption`), ranged right. Start it
  with the symbol from
  [`economist_2017_footnote()`](https://jrnold.github.io/ggthemes/reference/economist_2017_footnote.md)
  that marks the annotated text. A long source and footnote can
  overprint; break one of them over two lines.

- number:

  The chart's number, or `NULL` for none, drawn bold in a 10pt box at
  the top right of the chart, white on the box color (p.25).

- tab:

  Width and height of the red tab, in points. The standard chart uses
  `c(15, 5)` (p.6); a leader block uses a 4pt tab (p.8).

## Value

A grob of class `ggthemes_economist_chart`. Print it to draw it, or pass
it to
[`ggplot2::ggsave()`](https://ggplot2.tidyverse.org/reference/ggsave.html).
Like a ggplot, it is laid out when drawn, so text is measured on the
device it is drawn on. It is no longer a ggplot, though: add layers,
scales and themes before calling this function.

## Details

- the red tab, 15pt by 5pt, above the title (pp.6-7);

- for web, the red rule across the top of the chart (p.7);

- a red marker, 10pt by 1pt, above each panel heading (p.10);

- for web, the key moved up to the right of the title and subtitle
  (p.7), instead of taking a row of its own above the panel;

- the y-axis titles moved from beside the panels to above them, set
  horizontally over their own axis: a left-hand title ranged left and a
  right-hand one ranged right (p.10);

- an x-axis label that would hang past the panel's edge ranged in flush
  with it, as when the data run to the edge of an area chart;

- optionally, a footnote set right on the source line (pp.6-7), and a
  number box at the top right, for charts referred to by number in the
  text (p.25).

Sizes scale with the plot's base font size, as the theme's do, and the
tab is placed at the plot's own outer margin.

## References

*The Economist visual styleguide*, v1.2, 4 May 2017 (internal; Matt
McLean), pp.6-7, 10.
<https://archive.org/details/chartstyleguide-20170505>

## See also

Other economist 2017:
[`economist_2017_font()`](https://jrnold.github.io/ggthemes/reference/economist_2017_font.md),
[`economist_2017_footnote()`](https://jrnold.github.io/ggthemes/reference/economist_2017_footnote.md),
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
library(ggplot2)

p <- ggplot(economics, aes(date, psavert)) +
  geom_line(colour = economist_2017_pal("web")(1)) +
  scale_y_continuous(position = "right", guide = guide_axis_economist_2017()) +
  labs(
    title = "Saving grace",
    subtitle = "United States, personal saving rate, %",
    x = NULL,
    y = NULL,
    caption = "Source: US Bureau of Economic Analysis"
  )

economist_2017_chart(p + theme_economist_2017("web", base_size = 7), "web")
#> ℹ `grDevices::pdf()` can't embed "Fira Sans Condensed", so it draws that font
#>   as Helvetica.
#>   Save with `ggsave(device = cairo_pdf)` to keep the font in a PDF.
#> This message is displayed once per session.


## Panel charts get a red marker above each heading
economist_2017_chart(
  ggplot(mpg, aes(displ, hwy)) +
    geom_point(colour = economist_2017_pal()(1)) +
    facet_wrap(~year) +
    scale_y_continuous(position = "right", guide = guide_axis_economist_2017()) +
    labs(title = "Thirst quenched", subtitle = "Highway miles per gallon v engine size") +
    theme_economist_2017(base_size = 7)
)
```
