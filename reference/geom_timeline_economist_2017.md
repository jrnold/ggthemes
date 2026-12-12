# Economist timeline elements

Layers for the timelines of *The Economist*'s 2017 styleguide, which add
events and periods to an ordinary chart of a year axis:

## Usage

``` r
geom_event_economist_2017(
  mapping = NULL,
  data = NULL,
  stat = "identity",
  position = "identity",
  ...,
  arrow = TRUE,
  gap = 1.5,
  na.rm = FALSE,
  show.legend = FALSE,
  inherit.aes = TRUE
)

geom_span_economist_2017(
  mapping = NULL,
  data = NULL,
  stat = "identity",
  position = "identity",
  ...,
  gap = 1.5,
  na.rm = FALSE,
  show.legend = FALSE,
  inherit.aes = TRUE
)

geom_period_economist_2017(
  mapping = NULL,
  data = NULL,
  stat = "identity",
  position = "identity",
  ...,
  fills = c("#9A3F4F", "#B6939D"),
  height = 3,
  gap = 1,
  na.rm = FALSE,
  show.legend = FALSE,
  inherit.aes = TRUE
)

geom_year_band_economist_2017(
  from,
  to,
  y = 0,
  height = 11.3,
  label_every = 5,
  fills = c("#B8D2E0", "#A1C3D5"),
  colour = "black",
  size = timeline_text_size,
  family = "",
  ...
)
```

## Arguments

- mapping:

  Set of aesthetic mappings created by
  [`aes()`](https://ggplot2.tidyverse.org/reference/aes.html). If
  specified and `inherit.aes = TRUE` (the default), it is combined with
  the default mapping at the top level of the plot. You must supply
  `mapping` if there is no plot mapping.

- data:

  The data to be displayed in this layer. There are three options:

  If `NULL`, the default, the data is inherited from the plot data as
  specified in the call to
  [`ggplot()`](https://ggplot2.tidyverse.org/reference/ggplot.html).

  A `data.frame`, or other object, will override the plot data. All
  objects will be fortified to produce a data frame. See
  [`fortify()`](https://ggplot2.tidyverse.org/reference/fortify.html)
  for which variables will be created.

  A `function` will be called with a single argument, the plot data. The
  return value must be a `data.frame`, and will be used as the layer
  data. A `function` can be created from a `formula` (e.g.
  `~ head(.x, 10)`).

- stat:

  The statistical transformation to use on the data for this layer. When
  using a `geom_*()` function to construct a layer, the `stat` argument
  can be used to override the default coupling between geoms and stats.
  The `stat` argument accepts the following:

  - A `Stat` ggproto subclass, for example `StatCount`.

  - A string naming the stat. To give the stat as a string, strip the
    function name of the `stat_` prefix. For example, to use
    [`stat_count()`](https://ggplot2.tidyverse.org/reference/geom_bar.html),
    give the stat as `"count"`.

  - For more information and other ways to specify the stat, see the
    [layer
    stat](https://ggplot2.tidyverse.org/reference/layer_stats.html)
    documentation.

- position:

  A position adjustment to use on the data for this layer. This can be
  used in various ways, including to prevent overplotting and improving
  the display. The `position` argument accepts the following:

  - The result of calling a position function, such as
    [`position_jitter()`](https://ggplot2.tidyverse.org/reference/position_jitter.html).
    This method allows for passing extra arguments to the position.

  - A string naming the position adjustment. To give the position as a
    string, strip the function name of the `position_` prefix. For
    example, to use
    [`position_jitter()`](https://ggplot2.tidyverse.org/reference/position_jitter.html),
    give the position as `"jitter"`.

  - For more information and other ways to specify the position, see the
    [layer
    position](https://ggplot2.tidyverse.org/reference/layer_positions.html)
    documentation.

- ...:

  Other arguments passed on to
  [`layer()`](https://ggplot2.tidyverse.org/reference/layer.html)'s
  `params` argument. These arguments broadly fall into one of 4
  categories below. Notably, further arguments to the `position`
  argument, or aesthetics that are required can *not* be passed through
  `...`. Unknown arguments that are not part of the 4 categories below
  are ignored.

  - Static aesthetics that are not mapped to a scale, but are at a fixed
    value and apply to the layer as a whole. For example,
    `colour = "red"` or `linewidth = 3`. The geom's documentation has an
    **Aesthetics** section that lists the available options. The
    'required' aesthetics cannot be passed on to the `params`. Please
    note that while passing unmapped aesthetics as vectors is
    technically possible, the order and required length is not
    guaranteed to be parallel to the input data.

  - When constructing a layer using a `stat_*()` function, the `...`
    argument can be used to pass on parameters to the `geom` part of the
    layer. An example of this is
    `stat_density(geom = "area", outline.type = "both")`. The geom's
    documentation lists which parameters it can accept.

  - Inversely, when constructing a layer using a `geom_*()` function,
    the `...` argument can be used to pass on parameters to the `stat`
    part of the layer. An example of this is
    `geom_area(stat = "density", adjust = 0.5)`. The stat's
    documentation lists which parameters it can accept.

  - The `key_glyph` argument of
    [`layer()`](https://ggplot2.tidyverse.org/reference/layer.html) may
    also be passed on through `...`. This can be one of the functions
    described as [key
    glyphs](https://ggplot2.tidyverse.org/reference/draw_key.html), to
    change the display of the layer in the legend.

- arrow:

  Whether to draw an arrowhead at the label end of each rule.

- gap:

  Space between the end of a rule (or the top of a span or the bottom of
  a bar) and its label, in points.

- na.rm:

  If `FALSE`, the default, missing values are removed with a warning. If
  `TRUE`, missing values are silently removed.

- show.legend:

  logical. Should this layer be included in the legends? `NA`, the
  default, includes if any aesthetics are mapped. `FALSE` never
  includes, and `TRUE` always includes. It can also be a named logical
  vector to finely select the aesthetics to display. To include legend
  keys for all levels, even when no data exists, use `TRUE`. If `NA`,
  all levels are shown in legend, but unobserved levels are omitted.

- inherit.aes:

  If `FALSE`, overrides the default aesthetics, rather than combining
  with them. This is most useful for helper functions that define both
  data and aesthetics and shouldn't inherit behaviour from the default
  plot specification, e.g.
  [`annotation_borders()`](https://ggplot2.tidyverse.org/reference/annotation_borders.html).

- fills:

  For `geom_period_economist_2017()`, the colors the bars alternate
  through, in order of `xmin`, when `fill` is not mapped. The default is
  the guide's maroon and mauve.

- height:

  Height of the bars (`geom_period_economist_2017()`) or of the year
  band (`geom_year_band_economist_2017()`), in points.

- from, to:

  For `geom_year_band_economist_2017()`, the first and last years in the
  band. Each year's cell runs from the year to the next.

- y:

  For `geom_year_band_economist_2017()`, the data value at the top of
  the band.

- label_every:

  Label the years divisible by this, and the first year, in the guide's
  style (see
  [`economist_2017_year()`](https://jrnold.github.io/ggthemes/reference/economist_2017_year.md)).

- colour:

  For `geom_year_band_economist_2017()`, the color of the year labels.

- size, family:

  For `geom_year_band_economist_2017()`, the size (in mm, as for
  [`ggplot2::geom_text()`](https://ggplot2.tidyverse.org/reference/geom_text.html))
  and font family of the year labels.

## Value

A
[`ggplot2::layer()`](https://ggplot2.tidyverse.org/reference/layer.html).

## Details

- `geom_event_economist_2017()` marks a **specific date event**: a 0.5pt
  rule from the data (or the axis) to a label, with an arrowhead at the
  label's end. Draw it dashed, with `linetype = "dashed"`, to set labels
  apart from the bars of a bar chart.

- `geom_span_economist_2017()` marks a **time period** in the panel: a
  pale shaded span with a 1pt rule along its top and its label centred
  above.

- `geom_period_economist_2017()` draws the thin bars below the axis that
  mark out successive periods, such as terms of office, in alternating
  colors, each labelled in its own color.

- `geom_year_band_economist_2017()` draws the year band the guide uses
  as a timeline's x-axis: a cell for each year, every fifth one darker,
  with the years labelled inside it.

Positions are in data units – years along `x`, the chart's own values up
`y` – so periods and the year band, which sit below the data, take
values below the lowest gridline. Rules, bars, the band's height and the
type are in points, and keep the guide's sizes whatever the size of the
figure.

## Aesthetics

`geom_event_economist_2017()`: **`x`**, **`y`** (where the rule starts),
**`yend`** (where it ends, at the label), **`label`**, `colour` (the
rule's), `linewidth`, `linetype`, `hjust` (0, the default, sets the
label to the right of the rule; 1 to its left; 0.5 centres it beyond the
rule's end), `vjust` (for a label beside the rule: 1, the default, hangs
it from the rule's end, its first line level with it; 0 stands it on the
end, its last line level with it), `text_colour`, `size`, `family`,
`fontface`.

`geom_span_economist_2017()`: **`xmin`**, **`xmax`**, `ymin`, `ymax`
(default the whole panel), `label`, `fill`, `colour` (the top rule's),
`linewidth`, `text_colour`, `size`, `family`, `fontface`.

`geom_period_economist_2017()`: **`xmin`**, **`xmax`**, **`y`** (the top
of the bar), `label`, `fill` (by default, alternating through `fills`),
`colour` (the label's; by default the bar's color), `size`, `family`,
`fontface`.

`geom_year_band_economist_2017()` takes no aesthetics.

Text `size` is in mm, as for
[`ggplot2::geom_text()`](https://ggplot2.tidyverse.org/reference/geom_text.html);
the default is the guide's 6.5pt.

## References

*The Economist visual styleguide*, v1.2, 4 May 2017 (internal; Matt
McLean). <https://archive.org/details/chartstyleguide-20170505>

## See also

Other economist 2017:
[`economist_2017_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2017_chart.md),
[`economist_2017_font()`](https://jrnold.github.io/ggthemes/reference/economist_2017_font.md),
[`economist_2017_footnote()`](https://jrnold.github.io/ggthemes/reference/economist_2017_footnote.md),
[`economist_2017_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_gradient_pal.md),
[`economist_2017_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_pal.md),
[`economist_2017_size()`](https://jrnold.github.io/ggthemes/reference/economist_2017_size.md),
[`economist_2017_year()`](https://jrnold.github.io/ggthemes/reference/economist_2017_year.md),
[`geom_label_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_label_economist_2017.md),
[`geom_scale_break_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_scale_break_economist_2017.md),
[`guide_axis_economist_2017()`](https://jrnold.github.io/ggthemes/reference/guide_axis_economist_2017.md),
[`scale_colour_economist_2017()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2017.md),
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md)

## Examples

``` r
library(ggplot2)

oil <- data.frame(
  year = 1965:2015,
  production = c(
    1.9,
    2.1,
    2.6,
    2.8,
    3.4,
    3.8,
    4.6,
    5.1,
    5.9,
    6.1,
    5.4,
    5.9,
    5.7,
    5.3,
    3.2,
    1.5,
    1.3,
    2.4,
    2.4,
    2.0,
    2.2,
    2.0,
    2.3,
    2.3,
    2.9,
    3.3,
    3.5,
    3.5,
    3.7,
    3.7,
    3.7,
    3.8,
    3.8,
    3.9,
    3.6,
    3.8,
    3.8,
    3.6,
    4.0,
    4.2,
    4.2,
    4.3,
    4.3,
    4.4,
    4.2,
    4.3,
    4.3,
    3.8,
    3.6,
    3.7,
    3.6
  )
)
events <- data.frame(
  year = c(1968.8, 1979.9, 1988.5, 2001.6, 2014.6),
  label = c(
    "Iran signs\nNon-proliferation\nTreaty",
    "Iranian revolution.\nShah overthrown",
    "USS Vincennes shoots\ndown Iranian civil airliner",
    "US invades Afghanistan",
    "IS takes\nMosul"
  ),
  top = c(4.1, 7.1, 1.3, 4.1, 1.8),
  hjust = c(0.5, 0, 0, 1, 0.5)
)
leaders <- data.frame(
  start = c(1965, 1979.9, 1989.9),
  end = c(1979.7, 1989.8, 2016.5),
  leader = c("Reza Shah Pahlavi", "Ruhollah Khomeini", "Ali Khamenei")
)

ggplot(oil, aes(year, production)) +
  geom_span_economist_2017(
    aes(xmin = 1980.7, xmax = 1989, ymin = 0, ymax = 4.06, label = "Iran/Iraq war"),
    data = data.frame(),
    inherit.aes = FALSE
  ) +
  geom_line(colour = "#3DBCD2", linewidth = 0.8) +
  geom_event_economist_2017(
    aes(x = year, y = 0, yend = top, label = label, hjust = hjust),
    data = events,
    inherit.aes = FALSE
  ) +
  geom_year_band_economist_2017(from = 1965, to = 2016, y = 0) +
  geom_period_economist_2017(
    aes(xmin = start, xmax = end, y = -1.6, label = leader),
    data = leaders,
    inherit.aes = FALSE,
    fills = c("#748D99", "#00919E", "#7EC9C7")
  ) +
  scale_y_continuous(limits = c(-2.6, 7.6), breaks = seq(0, 6, 2), expand = c(0, 0)) +
  coord_cartesian(clip = "off") +
  labs(
    title = "More than an oil giant",
    subtitle = "Iran, oil production, m bpd",
    x = NULL,
    y = NULL
  ) +
  theme_economist_2017(base_size = 7) +
  theme(
    axis.text.x = element_blank(),
    axis.ticks.x = element_blank(),
    axis.line.x = element_blank()
  )
```
