# Economist text blocks

The labelled box *The Economist*'s 2017 styleguide uses to annotate a
chart, such as a "Market cap, \$bn" key above a column of number blocks
or an "ECB announces QE" callout on a line: text set in a shaded box,
with a small pointer on one side aimed at the thing it labels.

## Usage

``` r
geom_label_economist_2017(
  mapping = NULL,
  data = NULL,
  stat = "identity",
  position = "identity",
  ...,
  pointer = c("bottom", "top", "left", "right", "none"),
  padding = 6,
  na.rm = FALSE,
  show.legend = FALSE,
  inherit.aes = TRUE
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

- pointer:

  Which side of the box the pointer is on: `"bottom"` (the default; the
  box sits above `x`, `y`), `"top"`, `"left"`, `"right"`, or `"none"`
  for a plain box.

- padding:

  Space either side of the text, in points. The guide specifies 6pt; a
  smaller value fits a block into a tight corner.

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

## Value

A
[`ggplot2::layer()`](https://ggplot2.tidyverse.org/reference/layer.html).

## Details

The box follows the guide's specification in points, whatever the size
of the figure: 12pt tall for one line of text, 23pt for two, and 11pt
more for each further line, with 6pt of padding either side of the text.
The pointer is a triangle 5pt across and 3.75pt deep. It is centred on
its side of the box unless `hjust` (for a pointer on the top or bottom)
or `vjust` (for one on the left or right) moves it, and then stays at
least 6pt in from the box's corners where the box is big enough.

`x` and `y` are the point the pointer touches, so the box sits beside
the data it labels. With `pointer = "none"`, they place the box itself,
and `hjust` and `vjust` justify it as they would text.

The guide fills the box with its number-box color (C22.5 K15) at 100%
multiply. The default `fill` is that color; on the pale blue print
background, pass the multiplied color for an exact match (see the
examples).

## Aesthetics

`geom_label_economist_2017()` understands the following aesthetics
(required ones are in bold):

- **`x`**, **`y`**: the point the pointer touches.

- **`label`**: the text. Use `"\\n"` for a line break.

- `colour`: text color. Default black.

- `fill`: box color. Default the guide's number-box color.

- `alpha`: box transparency.

- `size`: text size in mm. Default 7.5pt, the guide's.

- `family`, `fontface`: the text's font.

- `hjust`, `vjust`: where the pointer sits along its side of the box,
  from 0 to 1; or, with `pointer = "none"`, the box's justification.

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
[`geom_scale_break_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_scale_break_economist_2017.md),
[`geom_timeline_economist_2017`](https://jrnold.github.io/ggthemes/reference/geom_timeline_economist_2017.md),
[`guide_axis_economist_2017()`](https://jrnold.github.io/ggthemes/reference/guide_axis_economist_2017.md),
[`scale_colour_economist_2017()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2017.md),
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md)

## Examples

``` r
library(ggplot2)

p <- ggplot(economics, aes(date, unemploy / 1000)) +
  geom_line() +
  theme_economist_2017(base_size = 7)

## A one-line callout pointing down at a point on the line
p +
  annotate(
    "label_economist_2017",
    x = as.Date("2009-10-01"),
    y = 15.4,
    label = "Unemployment peaks"
  )


## Two lines, pointing left, with the pointer off-centre
p +
  annotate(
    "label_economist_2017",
    x = as.Date("1983-01-01"),
    y = 12,
    label = "Volcker\nrecession",
    pointer = "left",
    vjust = 0.25
  )


## The guide multiplies the box color over the print background
ground <- ggthemes_data$economist_2017$print$ground
box <- ggthemes_data$economist_2017$print$number_box
multiply <- grDevices::rgb(
  t(grDevices::col2rgb(box) * grDevices::col2rgb(ground) / 255),
  maxColorValue = 255
)
p +
  annotate(
    "label_economist_2017",
    x = as.Date("2009-10-01"),
    y = 15.4,
    label = "Unemployment peaks",
    fill = multiply
  )
```
