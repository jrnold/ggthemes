# Date axis in the classic Economist style

`scale_x_date_economist()` is a date scale for the bottom axis of a
[`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
chart, labeled the way *The Economist*'s print charts labeled time. The
labels follow the span of the data:

## Usage

``` r
scale_x_date_economist(
  name = ggplot2::waiver(),
  ...,
  unit = c("auto", "day", "month", "year"),
  center = NULL,
  tick_ratio = 0.5,
  guide = NULL
)

guide_axis_economist_date(
  title = ggplot2::waiver(),
  unit = c("auto", "day", "month", "year"),
  center = NULL,
  tick_ratio = 0.5,
  order = 0,
  position = ggplot2::waiver()
)
```

## Arguments

- name:

  The name of the scale, used as the axis title.

- ...:

  Other arguments passed to
  [`ggplot2::scale_x_date()`](https://ggplot2.tidyverse.org/reference/scale_date.html).

- unit:

  The period labeled: `"auto"` chooses from the span of the limits, as
  above; `"day"`, `"month"` or `"year"` force one.

- center:

  For yearly labels, `TRUE` centers each year under its span and `FALSE`
  puts the labels on the ticks. The default, `NULL`, centers them when
  the axis spans ten and a half years or less.

- tick_ratio:

  The length of the short ticks as a share of the long ones. The long
  ticks take the theme's `axis.ticks.length.x.bottom`.

- guide:

  A guide for the axis; the default is `guide_axis_economist_date()`.

- title:

  A character string or expression for the axis title. The default,
  [`ggplot2::waiver()`](https://ggplot2.tidyverse.org/reference/waiver.html),
  takes the title from the scale.

- order:

  A positive integer giving the order of this guide among multiple
  guides, or `0` to let ggplot2 decide.

- position:

  Where the axis is drawn. The default,
  [`ggplot2::waiver()`](https://ggplot2.tidyverse.org/reference/waiver.html),
  uses the scale's position.

## Value

`scale_x_date_economist()` returns a ggplot2 scale.
`guide_axis_economist_date()` returns a guide object.

## Details

- **Within one month**: a tick each day, the days numbered on the ticks
  every one, two, three or seven days, first and last included, and the
  month and year on a line below ("1 4 7 ... 28", "August 2013").

- **Up to about three months**: short ticks every day, two days or week,
  long ticks at the start of each month, and the month names centered
  under each month, with the year on a second line.

- **Up to about 18 months**: a tick at the start of each month, a long
  tick at the start of each year, the month names centered under each
  month, and the year centered under its months on a second line ("J F M
  A ... 2016").

- **Up to about ten years**: a long tick at the start of each year (and
  short monthly ticks up to five years), and each year centered under
  its span ("2015 2016"; "2008 09 10 ... 16").

- **Longer**: a tick at each year, and labels on the ticks every one,
  two, five, ten or more years, with the first and last years always
  labeled. The step is the smallest that keeps the labels apart and to
  about nine on a one-column chart (ten or eleven on a two-column one).
  A step year one or two years from the first or last year is dropped
  when that is under half a step: "1996 2000 05 10 15", "2000 02 ... 12
  15", but "... 05 10 13".

The labels shorten to fit the width the chart is drawn at, which the
guide measures when the plot is drawn: month names go from "September"
to "Sep" to "S", years from "2016" to "16" (the first and the first of
each century stay in full, as in
[`economist_2017_year()`](https://jrnold.github.io/ggthemes/reference/economist_2017_year.md)),
and on a long axis the step between labeled years grows. The same plot
drawn one column wide and two columns wide gets different labels.

Labels centered between ticks treat each date as a moment in time: a
daily or monthly series. For annual data placed on 1 January, use
`unit = "year"` and `center = FALSE`, so the labels sit on the ticks
with the points.

The labels are drawn by `guide_axis_economist_date()`, which is the
default guide of the scale; use it directly to give another date scale
the same axis. It draws only a bottom axis: at any other position it
falls back to
[`ggplot2::guide_axis()`](https://ggplot2.tidyverse.org/reference/guide_axis.html).

## Examples

``` r
library(ggplot2)

# Daily data over most of a year: month initials, the year beneath.
days <- seq(as.Date("2016-01-01"), as.Date("2016-11-20"), by = "day")
banks <- data.frame(date = days, index = 100 + cumsum(sin(seq_along(days) / 9)))
p <- ggplot(banks, aes(date, index)) +
  geom_line(colour = "#00526d") +
  scale_x_date_economist(name = NULL) +
  scale_y_continuous(name = NULL, position = "right") +
  theme_economist(base_size = 6.5)
p


# Two years: each year centered under its span.
days <- seq(as.Date("2015-01-01"), as.Date("2016-11-20"), by = "day")
ringgit <- data.frame(date = days, index = 100 - seq_along(days) / 40 + sin(seq_along(days) / 20))
ggplot(ringgit, aes(date, index)) +
  geom_line(colour = "#00526d") +
  scale_x_date_economist(name = NULL) +
  scale_y_continuous(name = NULL, position = "right") +
  theme_economist(base_size = 6.5)


# Annual data over 16 years, on the ticks.
trade <- data.frame(date = as.Date(paste0(2000:2015, "-01-01")), value = (1:16)^2)
ggplot(trade, aes(date, value)) +
  geom_line(colour = "#00526d") +
  scale_x_date_economist(name = NULL, unit = "year", center = FALSE) +
  scale_y_continuous(name = NULL, position = "right") +
  theme_economist(base_size = 6.5)
```
