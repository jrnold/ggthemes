# Economist theme (2024 redesign)

A theme for charts in the style *The Economist* has used since its
redesign of March 2024: a warm gray ground for print and white for web,
black text, pale rules, a black baseline with outward ticks, and values
on the right. It keeps the layout of
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md)
and changes only what the published charts show has changed: the grounds
and inks, a larger type hierarchy, a source line as large as the axis
labels, and keys flush left above the plot in both media.

The type sizes come from the `ai2html` files of web charts: a 20px bold
title, a 17px subtitle and 15px axis labels and source. Print charts set
their subtitles bolder, so the print subtitle is bold. The axis labels
and source are light in the original, which a theme cannot ask for; pass
a light family as `base_family` to match them.

The red tab, the rule over each panel heading and the number box sit
outside anything a theme can set: draw them with
[`economist_2024_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2024_chart.md).

## Usage

``` r
theme_economist_2024(
  media = c("print", "web"),
  base_size = 10,
  base_family = economist_2017_font(),
  horizontal = TRUE
)
```

## Arguments

- media:

  Either `"print"` or `"web"`.

- base_size:

  The size of the axis labels, in points. Every other size is a multiple
  of it.

- base_family:

  The font family. The default is the first of Fira Sans Condensed and
  Roboto Condensed that is installed, standing in for the paper's own
  Economist Sans; see
  [`economist_2017_font()`](https://jrnold.github.io/ggthemes/reference/economist_2017_font.md).

- horizontal:

  Draw horizontal grid lines (the default), or vertical ones for a
  horizontal bar chart?

## Value

A complete
[`ggplot2::theme()`](https://ggplot2.tidyverse.org/reference/theme.html).

## See also

Other economist 2024:
[`economist_2024_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2024_chart.md),
[`economist_2024_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_gradient_pal.md),
[`economist_2024_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_pal.md),
[`geom_gridline_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_gridline_economist_2024.md),
[`geom_ribbon_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_ribbon_economist_2024.md),
[`guide_colourbar_economist_2024()`](https://jrnold.github.io/ggthemes/reference/guide_colourbar_economist_2024.md),
[`scale_colour_economist_2024()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2024.md)

## Examples

``` r
library(ggplot2)

p <- ggplot(economics, aes(date, psavert)) +
  geom_line(colour = economist_2024_pal("print")(1), linewidth = 1) +
  scale_y_continuous(position = "right") +
  labs(
    title = "Saving grace",
    subtitle = "United States, personal saving rate, %",
    x = NULL,
    y = NULL,
    caption = "Source: US Bureau of Economic Analysis"
  )
p + theme_economist_2024("print")

p + theme_economist_2024("web")


ggplot(mpg, aes(hwy, class)) +
  geom_boxplot() +
  theme_economist_2024("web", horizontal = FALSE)
```
