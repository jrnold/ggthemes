# ggplot color theme based on the Economist

A theme that approximates the style of *The Economist*.

## Usage

``` r
theme_economist(
  base_size = 10,
  base_family = "sans",
  horizontal = TRUE,
  dkpanel = FALSE,
  lightpanel = FALSE
)

theme_economist_white(
  base_size = 11,
  base_family = "sans",
  gray_bg = TRUE,
  horizontal = TRUE
)
```

## Arguments

- base_size:

  base font size, given in pts.

- base_family:

  base font family

- horizontal:

  If `TRUE` (the default), draw horizontal grid lines.

- dkpanel:

  If `TRUE`, use a darker background for the panel region: the panels
  and strips are a darker blue-gray than the plot's ground, as in the
  charts with panels of 2012 to mid-2015. The default is `FALSE`.

- lightpanel:

  If `TRUE`, use a lighter background for the panel region: the plot's
  ground is a deeper blue-gray and the panels are paler than it, as in
  the charts with panels from the second half of 2015, which replaced
  the darker panels of `dkpanel`: the same two colors, swapped. The
  panel headings (strips) stay on the ground. Use at most one of
  `dkpanel` and `lightpanel`. The default is `FALSE`.

- gray_bg:

  If `TRUE` (the default), use a gray background; otherwise, use a white
  background.

## Value

An object of class
[`ggplot2::theme()`](https://ggplot2.tidyverse.org/reference/theme.html).

## Details

`theme_economist()` implements the standard bluish-gray background theme
in the print *The Economist* and
[economist.com](https://www.economist.com/).

`theme_economist_white()` implements a variant with a white panel and
light gray (or white) background often used by *The Economist* blog
[Graphic Detail](https://www.economist.com/topics/graphic-detail).

Use
[`scale_color_economist()`](https://jrnold.github.io/ggthemes/reference/scale_economist.md)
with this theme. The y axis should be displayed on the right hand side.

Every size in the theme is in base sizes, so a chart keeps its
proportions at any `base_size`. They were measured on the print charts
of 2012 to 2018 in a corpus of *The Economist*'s charts, whose
one-column charts are 160pt wide and set in a base size of about 6.5pt:
the title is 1.45 base sizes, the subtitle 1.15 and the source line
0.95, all flush left with the chart; the margins at the sides are 1.9
base sizes; and the white gridlines are 0.08 base sizes wide. Ticks and
the margins around axis titles are those of the 2017 style guide, in
base sizes (see
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md)),
but the ticks point into the panel. Use `base_size = 6.5` for a chart
160pt (2.2in) across and scale it up in proportion for a larger one.

*The Economist* uses "ITC Officina Sans" as its font for graphs. If you
have access to this font, you can use it with the extrafont package.
"Verdana" is a good substitute.

## Palettes

The theme sets
[`economist_pal()`](https://jrnold.github.io/ggthemes/reference/economist_pal.md)
for discrete color and fill scales as the default palettes, so a plot
draws in the theme's colors without a matching scale. A `scale_*()`
added to the plot still takes precedence.

## References

- [The Economist](https://www.economist.com/)

- [Spiekerblog, "ITC Officina Display", January 1,
  2007.](https://spiekermann.com/en/itc-officina-display/)

## See also

Other themes economist:
[`economist_chart()`](https://jrnold.github.io/ggthemes/reference/economist_chart.md),
[`economist_plus_minus()`](https://jrnold.github.io/ggthemes/reference/economist_plus_minus.md)

## Examples

``` r
library(ggplot2)

p <- ggplot(mtcars) +
     geom_point(aes(x = wt, y = mpg, colour = factor(gear))) +
     facet_wrap(~am) +
     # Economist puts x-axis labels on the right-hand side
     scale_y_continuous(position = "right")

## Standard
p + theme_economist() +
  scale_colour_economist()


# Change axis lines to vertical
p + theme_economist(horizontal = FALSE) +
    scale_colour_economist() +
    coord_flip()


## Panels darker than the ground, as in the charts of 2012 to mid-2015
p + theme_economist(dkpanel = TRUE) +
    scale_colour_economist()


## Panels lighter than the ground, as in the charts from mid-2015
p + theme_economist(lightpanel = TRUE) +
    scale_colour_economist()


## White panel/light gray background
p + theme_economist_white() +
    scale_colour_economist()


## All white variant
p + theme_economist_white(gray_bg = FALSE) +
    scale_colour_economist()


if (FALSE) { # \dontrun{

## The Economist uses ITC Officina Sans
library(extrafont)
p + theme_economist(base_family="ITC Officina Sans") +
    scale_colour_economist()

## Verdana is a widely available substitute
p + theme_economist(base_family="Verdana") +
    scale_colour_economist()

} # }
```
