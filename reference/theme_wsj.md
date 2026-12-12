# Wall Street Journal theme

An editorial theme based on the Wall Street Journal's web graphics of
2011–2014: a paper field, black type (dark gray but for the title on the
gray field of 2013–2014), a heavy serif title over a plain subtitle,
dotted horizontal reference rules, and a short tick under each x label.

## Usage

``` r
theme_wsj(
  base_size = 12,
  paper = c("ivory", "gray", "pale_blue", "pale_green", "white"),
  base_family = "sans",
  title_family = "serif",
  ink = NULL,
  subtitle_face = c("plain", "bold"),
  rules = c("dotted", "solid", "none"),
  color = lifecycle::deprecated()
)
```

## Arguments

- base_size:

  base font size, given in pts.

- paper:

  A string, the plot field. Each is the median field of its charts,
  measured on published charts:

  - `"ivory"` (`#f8f2e4`), the default: the field from October 2011 to
    July 2013.

  - `"gray"` (`#efefef`): the field from August 2013.

  - `"pale_blue"` (`#eff4f9`): a field before the October 2011 redesign,
    kept after it for some US-desk charts.

  - `"pale_green"` (`#f2f9f2`): the field of the China PMI charts on the
    Asia desks, and of an occasional US-desk chart.

  - `"white"` (`#ffffff`): the other field before the redesign.

  The pre-8.0.0 values `"brown"`, `"green"` and `"blue"` are accepted
  with a deprecation warning; `"brown"` is the former name of `"ivory"`.

- base_family:

  base font family

- title_family:

  A string, the font family of the plot title.

- ink:

  A string, the color of all the type but the title, which is always
  black: `"black"` or `"gray"` (`#444444`), the ink of the charts from
  July 2013. If `NULL`, the default, it is `"gray"` on the gray field
  and `"black"` on the others.

- subtitle_face:

  A string, the weight of the subtitle: `"plain"`, the default, as from
  July 2012, or `"bold"`, as before.

- rules:

  A string, the horizontal reference rules:

  - `"dotted"`, the default.

  - `"solid"`: the thin solid rules of some US-desk charts, such as page
    one's "Vitals", in the darker gray (`#6d6d6d`) measured on them.

  - `"none"`: for charts that mark the scale with
    [`geom_wsj_bands()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_bands.md)
    instead.

- color:

  **\[deprecated\]** Use `paper` instead. Supplying both is an error.

## Value

A ggplot2 theme object (class `theme`).

## Details

Some of the style belongs to the plot, not the theme: draw the solid
zero line with `geom_hline(yintercept = 0)`, put the unit on the topmost
y label with
[`wsj_label()`](https://jrnold.github.io/ggthemes/reference/wsj_label.md),
abbreviate years with
[`wsj_year_label()`](https://jrnold.github.io/ggthemes/reference/wsj_year_label.md),
and use
[`geom_wsj_bands()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_bands.md)
for the alternating bands of 2011–2012,
[`geom_wsj_callout()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_callout.md)
for number callouts, and
[`geom_wsj_threshold()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_threshold.md)
with
[`geom_wsj_direction_bar()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_direction_bar.md)
for indexes drawn above and below a threshold. Label series directly
where there is room; a legend is a fallback. Axis titles are not drawn:
the charts state the unit in the subtitle instead.

The charts set titles in a heavy Ionic slab serif and everything else in
a narrow sans. Free faces close to them are Bitter, in its heaviest
weight, for `title_family`, and Source Sans 3 for `base_family`. Fetch
and register them with
[`systemfonts::require_font()`](https://systemfonts.r-lib.org/reference/require_font.html).

The defaults draw the charts of July 2012 to July 2013. The other
periods are a few arguments away:

- October 2011 to June 2012: `subtitle_face = "bold"`, and
  `rules = "none"` with
  [`geom_wsj_bands()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_bands.md).

- From August 2013: `paper = "gray"`, which also sets the gray ink.

- To September 2011: `paper = "pale_blue"` or `"white"`, a sans-serif
  `title_family` and `subtitle_face = "bold"`, with the title in a plain
  weight: `theme(plot.title = element_text(face = "plain"))`.

## Palettes

The theme sets
[`wsj_pal()`](https://jrnold.github.io/ggthemes/reference/wsj_pal.md)
for discrete color and fill scales as the default palettes, so a plot
draws in the theme's colors without a matching scale. A `scale_*()`
added to the plot still takes precedence.

## See also

Other wsj:
[`geom_wsj_bands()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_bands.md),
[`geom_wsj_callout()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_callout.md),
[`geom_wsj_direction_bar()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_direction_bar.md),
[`geom_wsj_threshold()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_threshold.md),
[`scale_colour_wsj()`](https://jrnold.github.io/ggthemes/reference/scale_wsj.md),
[`wsj_label()`](https://jrnold.github.io/ggthemes/reference/wsj_label.md),
[`wsj_pal()`](https://jrnold.github.io/ggthemes/reference/wsj_pal.md),
[`wsj_year_label()`](https://jrnold.github.io/ggthemes/reference/wsj_year_label.md)

## Examples

``` r
library(ggplot2)

p <- ggplot(mtcars) +
  geom_point(aes(x = wt, y = mpg, colour = factor(gear))) +
  facet_wrap(~am) +
  labs(
    title = "Heavy Going",
    subtitle = "Miles per gallon by weight, 1974 Motor Trend road tests",
    colour = "Gears",
    caption = "Source: Motor Trend"
  )
p + scale_colour_wsj("categorical") + theme_wsj()

# The pale gray field used from August 2013
p + scale_colour_wsj("categorical") + theme_wsj(paper = "gray")

# Unit symbol on the topmost break only, as WSJ axes print it
p +
  scale_colour_wsj("categorical") +
  scale_y_continuous(labels = wsj_label(suffix = " mpg")) +
  theme_wsj()

# The charts of 2011 and 2012: a bold subtitle, and bands in place of the rules.
# The bands come first so that they draw behind the points.
ggplot(mtcars, aes(x = wt, y = mpg, colour = factor(gear))) +
  geom_wsj_bands() +
  geom_point() +
  scale_colour_wsj("categorical") +
  labs(colour = "Gears") +
  theme_wsj(subtitle_face = "bold", rules = "none")

# Before the October 2011 redesign: a pale blue field, the bright colors and a
# sans-serif title in a plain weight
p +
  scale_colour_wsj("bright") +
  theme_wsj(paper = "pale_blue", title_family = "sans", subtitle_face = "bold") +
  theme(plot.title = element_text(face = "plain"))
```
