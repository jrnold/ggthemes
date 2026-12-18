# Changelog

## ggthemes (development version)

## ggthemes 8.0.0

### Breaking changes

- ggthemes now requires ggplot2 4.0.0 or later, for its theme palettes
  and geom defaults
  ([\#287](https://github.com/jrnold/ggthemes/issues/287)).

- [`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md)
  is redesigned to match the Wall Street Journal’s charts of 2010–2014,
  so existing plots look different: a plain subtitle, no axis titles,
  dotted gray rules and the discrete palette of
  [`wsj_pal()`](https://jrnold.github.io/ggthemes/reference/wsj_pal.md).
  Use `title_family = "mono"` for the old title face, which is now
  `"serif"`, and `subtitle_face = "bold"` for a bold subtitle. The rest
  of the old layout can’t be restored
  ([\#299](https://github.com/jrnold/ggthemes/issues/299)).

- [`wsj_pal()`](https://jrnold.github.io/ggthemes/reference/wsj_pal.md),
  [`scale_colour_wsj()`](https://jrnold.github.io/ggthemes/reference/scale_wsj.md)
  and
  [`scale_fill_wsj()`](https://jrnold.github.io/ggthemes/reference/scale_wsj.md)
  now default to the `"categorical"` palette rather than `"colors6"`.
  Use `palette = "colors6"` for the old colors; that palette is now
  soft-deprecated and has no like-for-like replacement
  ([\#299](https://github.com/jrnold/ggthemes/issues/299)).

- Themes now set their own palettes as the defaults for discrete scales,
  so `p + theme_economist()` draws in the Economist’s colors without
  [`scale_colour_economist()`](https://jrnold.github.io/ggthemes/reference/scale_economist.md).
  This changes the colors of plots that used one of these themes without
  a matching scale.
  [`theme_calc()`](https://jrnold.github.io/ggthemes/reference/theme_calc.md),
  [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md),
  [`theme_economist_white()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md),
  [`theme_excel()`](https://jrnold.github.io/ggthemes/reference/theme_excel.md),
  [`theme_excel_new()`](https://jrnold.github.io/ggthemes/reference/theme_excel_new.md),
  [`theme_few()`](https://jrnold.github.io/ggthemes/reference/theme_few.md),
  [`theme_fivethirtyeight()`](https://jrnold.github.io/ggthemes/reference/theme_fivethirtyeight.md),
  [`theme_gdocs()`](https://jrnold.github.io/ggthemes/reference/theme_gdocs.md),
  [`theme_hc()`](https://jrnold.github.io/ggthemes/reference/theme_hc.md),
  [`theme_numbers()`](https://jrnold.github.io/ggthemes/reference/theme_numbers.md),
  [`theme_pander()`](https://jrnold.github.io/ggthemes/reference/theme_pander.md),
  [`theme_selenized()`](https://jrnold.github.io/ggthemes/reference/theme_selenized.md),
  [`theme_solarized()`](https://jrnold.github.io/ggthemes/reference/theme_solarized.md),
  [`theme_solarized_2()`](https://jrnold.github.io/ggthemes/reference/theme_solarized.md),
  [`theme_stata()`](https://jrnold.github.io/ggthemes/reference/theme_stata.md)
  and
  [`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md)
  set color and fill;
  [`theme_calc()`](https://jrnold.github.io/ggthemes/reference/theme_calc.md),
  [`theme_few()`](https://jrnold.github.io/ggthemes/reference/theme_few.md)
  and
  [`theme_stata()`](https://jrnold.github.io/ggthemes/reference/theme_stata.md)
  also set shape, and
  [`theme_stata()`](https://jrnold.github.io/ggthemes/reference/theme_stata.md)
  sets linetype. A scale added to the plot still wins, so add
  [`scale_colour_discrete()`](https://ggplot2.tidyverse.org/reference/scale_colour_discrete.html)
  and
  [`scale_fill_discrete()`](https://ggplot2.tidyverse.org/reference/scale_colour_discrete.html)
  for ggplot2’s default colors. When a plot has more groups than the
  theme’s palette has values, the theme warns and uses ggplot2’s default
  palette ([\#287](https://github.com/jrnold/ggthemes/issues/287)).

- [`theme_stata()`](https://jrnold.github.io/ggthemes/reference/theme_stata.md),
  [`stata_pal()`](https://jrnold.github.io/ggthemes/reference/stata_pal.md),
  [`scale_colour_stata()`](https://jrnold.github.io/ggthemes/reference/scale_stata.md)
  and
  [`scale_fill_stata()`](https://jrnold.github.io/ggthemes/reference/scale_stata.md)
  now default to `scheme = "stcolor"`, Stata’s factory default since
  Stata 18, instead of `"s2color"`, as announced in 7.0.0. Use
  `scheme = "s2color"` for the previous look. `scheme = NULL`, the
  previous default, now also means `"stcolor"`
  ([\#287](https://github.com/jrnold/ggthemes/issues/287)).

- These deprecated arguments and functions are now defunct and error
  ([\#287](https://github.com/jrnold/ggthemes/issues/287)):

  - `theme_pander(ff)` and `theme_pander(fs)`. Deprecated in 2.0.0; use
    `base_family` and `base_size` instead.
  - `theme_hc(bgcolor)`. Deprecated in 4.2.0; use `style` instead.
  - [`circlefill_shape_pal()`](https://jrnold.github.io/ggthemes/reference/circlefill_shape_pal.md)
    and
    [`scale_shape_circlefill()`](https://jrnold.github.io/ggthemes/reference/scale_shape_circlefill.md).
    Deprecated in 5.0.0; use
    `tableau_shape_pal("proportions", unicode = TRUE)` and
    `scale_shape_tableau(palette = "proportions", unicode = TRUE)`
    instead.

- [`theme_base()`](https://jrnold.github.io/ggthemes/reference/theme_base.md)
  now defaults to `base_size = 12`, the default text size of base
  graphics, instead of 16, and draws tick labels, strip text, legend
  text and captions at full size, as base graphics draws axis labels.
  Use `base_size = 16` for text close to the previous size
  ([\#280](https://github.com/jrnold/ggthemes/issues/280)).

- [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md),
  [`theme_economist_white()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md),
  [`economist_pal()`](https://jrnold.github.io/ggthemes/reference/economist_pal.md),
  [`scale_colour_economist()`](https://jrnold.github.io/ggthemes/reference/scale_economist.md)
  and
  [`scale_fill_economist()`](https://jrnold.github.io/ggthemes/reference/scale_economist.md)
  draw the classic Economist style again, as they did before 7.0.0, so
  code written for them looks as it always did. 7.0.0 had replaced that
  style with the paper’s 2017 design, so plots made with these functions
  changed when you updated. In detail:

  - [`theme_economist_white()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md),
    the `dkpanel` argument of
    [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
    and the `fill` argument of
    [`economist_pal()`](https://jrnold.github.io/ggthemes/reference/economist_pal.md)
    work again, without the deprecation warnings 7.0.0 added.
  - `ggthemes_data$economist` has its classic `fg` and `bg` tables back,
    and the `main` and `text` tables added in 7.0.0 are removed, so code
    that reads those two tables must change.
  - [`economist_seq_pal()`](https://jrnold.github.io/ggthemes/reference/economist_seq_pal.md),
    [`economist_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_seq_pal.md)
    and the `scale_*_economist_c()` and `scale_*_economist_ordinal()`
    scales, new in 7.0.0, are unchanged
    ([\#266](https://github.com/jrnold/ggthemes/issues/266)).

- [`bank_slopes()`](https://jrnold.github.io/ggthemes/reference/bank_slopes.md)
  and
  [`bank_plot()`](https://jrnold.github.io/ggthemes/reference/bank_plot.md)
  now default to `cull = TRUE`, matching
  [`bank_slopes_multiscale()`](https://jrnold.github.io/ggthemes/reference/bank_slopes_multiscale.md)
  and
  [`bank_plot_multiscale()`](https://jrnold.github.io/ggthemes/reference/bank_plot_multiscale.md),
  so segments with a slope of 0 or `Inf` no longer count toward the
  aspect ratio. Results change for data that has such segments; use
  `cull = FALSE` for the previous ones
  ([\#274](https://github.com/jrnold/ggthemes/issues/274)).

- [`cleveland_shape_pal()`](https://jrnold.github.io/ggthemes/reference/cleveland_shape_pal.md)
  and
  [`scale_shape_cleveland()`](https://jrnold.github.io/ggthemes/reference/scale_shape_cleveland.md)
  now use the two symbol sets of Figure 3.70 in Cleveland’s *The
  Elements of Graphing Data* (1985, p. 196). `overlap = TRUE`, for data
  where overlap causes problems, draws an open circle, plus sign, S,
  triangle and U (five values; it was an open circle, plus sign, `<` and
  S). `overlap = FALSE`, for little overlap, draws a solid circle, open
  circle, circle with a vertical line, heavy ring and circled dot (it
  was an open circle, solid circle, circled plus, circled dot and
  circled ring). With `unicode = FALSE`, only the solid and open circle
  have a base pch, so `overlap = FALSE` supports two values (it was
  three); `unicode = TRUE` draws all five, best with the font from
  [`register_shapes_font()`](https://jrnold.github.io/ggthemes/reference/register_shapes_font.md).
  The rows of `ggthemes_data$shapes$cleveland` change to match. To keep
  the old `overlap = TRUE` symbols, use
  `scale_shape_manual(values = c(1, 3, 60, 83))`; the old
  `overlap = FALSE` set can’t be restored
  ([\#290](https://github.com/jrnold/ggthemes/issues/290)).

- In `` ggthemes_data$tableau$`shape-palettes` ``, the shape sets
  `"Arrows"`, `"Thin Arrows"`, `"Gender"` and `"Bug Tracking"` are
  renamed `"arrows"`, `"thin-arrows"`, `"gender"` and `"bug-tracking"`,
  the ids
  [`tableau_shape_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_shape_pal.md)
  takes. Code that reads them by the old names must use the new ones
  ([\#290](https://github.com/jrnold/ggthemes/issues/290)).

- [`scale_colour_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_color_tableau.md),
  [`scale_fill_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_color_tableau.md),
  [`scale_colour_economist_c()`](https://jrnold.github.io/ggthemes/reference/scale_economist_seq.md),
  [`scale_fill_economist_c()`](https://jrnold.github.io/ggthemes/reference/scale_economist_seq.md)
  and
  [`scale_shape_tremmel()`](https://jrnold.github.io/ggthemes/reference/scale_shape_tremmel.md)
  now take `...` right after their first argument, as ggplot2’s scales
  do. `type`, `direction`, `guide` and `alt` must be named, and passing
  them by position is an error that says so
  ([\#275](https://github.com/jrnold/ggthemes/issues/275)).

- [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
  now matches the classic Economist charts as measured in a corpus of
  the print charts of 2012 to 2018. Every size is now in base sizes, so
  a chart keeps its proportions at any `base_size`. Charts drawn with
  the default `base_size` look different:

  - Title, subtitle and source line are flush left with the chart, not
    with the panel. The title is 1.45 base sizes (was 1.5), the subtitle
    1.15 (was
    1.  and the source line 0.95 (was 0.8), and the source line is left
        aligned.
  - The margins are 1.2 base sizes at the top and bottom and 1.9 at the
    sides, where they were fixed at 12pt and 10pt.
  - The labels of a right-hand value axis are ranged right, flush with
    the chart’s edge, and set 0.6 base sizes off the panel. They were
    ranged left, against the panel.
  - Ticks have the sizes of the 2017 style guide: 0.7 base sizes long,
    still pointing into the panel, and 0.06 wide, where they were 0.5
    long with ggplot2’s default weight. Axis titles sit 0.07 base sizes
    from an x axis and 0.43 from a y axis.
  - The black axis rule is 0.046 base sizes wide, 0.46pt at the default
    `base_size` of 10, where it was about 1.1pt at every size. The white
    gridlines are 0.08 base sizes, 0.8pt at the default, where they were
    1.9pt.
  - The key sits flush left under the subtitle and above the panel, with
    no margin around it and its entries a base size apart. Its text is
    the size of the axis text (was 1.25 base sizes) and its keys are
    sized in base sizes, not in lines, so they shrink with `base_size`.
  - Panel headings are flush left and 1.15 base sizes (was 1.25).

  The previous layout can’t be restored
  ([\#277](https://github.com/jrnold/ggthemes/issues/277)).

- [`economist_pal()`](https://jrnold.github.io/ggthemes/reference/economist_pal.md)
  gives five and six series the colors the paper’s print charts of 2012
  to 2015 used most: gray is now the fifth color and light green the
  sixth, where they were light green and dark green. Charts with five or
  six filled series look different; for the old order, pass the colors
  to
  [`scale_fill_manual()`](https://ggplot2.tidyverse.org/reference/scale_manual.html)
  ([\#277](https://github.com/jrnold/ggthemes/issues/277)).

- The classic Economist colors used by
  [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
  and
  [`economist_pal()`](https://jrnold.github.io/ggthemes/reference/economist_pal.md)
  change to the paper’s print specs, inferred as CMYK and rendered
  through US Web Coated SWOP, as the web images of the print charts
  usually showed them; the old values were sampled from charts of 2012,
  which went through a different export that shifted every color. The
  changes are small (the blues, grays, greens and the ground move by a
  few units of color difference), and the tab red is now Economist Red,
  `#e3120b`. The rows of `ggthemes_data$economist$fg` and `$bg` keep
  their names and order
  ([\#277](https://github.com/jrnold/ggthemes/issues/277)).

### New features

- New
  [`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md),
  [`economist_2017_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_pal.md),
  [`economist_2017_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_gradient_pal.md),
  [`scale_colour_economist_2017()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2017.md),
  [`scale_fill_economist_2017()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2017.md)
  and their continuous `_c` versions implement *The Economist visual
  styleguide* (v1.2, 4 May 2017), the design the paper used from 2017
  until its 2024 redesign, for both print and web
  (`media = c("print", "web")`). They sit alongside
  [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
  and
  [`economist_pal()`](https://jrnold.github.io/ggthemes/reference/economist_pal.md),
  which keep the classic style. Print and web use the same palettes, as
  the guide’s own web charts do: the guide’s five per-chart-type color
  orders (`type`) and its two high-contrast supporting sets (`set`); the
  continuous scales use the guide’s equal-lightness ramps. Every size in
  the theme, including rule weights, margins and panel spacing, is
  relative to `base_size`, the size of the axis labels; use
  `base_size = 7` for the guide’s own sizes. The default font is
  [`economist_2017_font()`](https://jrnold.github.io/ggthemes/reference/economist_2017_font.md):
  the first installed of Fira Sans Condensed and Roboto Condensed, the
  closest open substitutes for the guide’s Econ Sans Condensed, and
  otherwise `"sans"`. It also returns `"sans"` when the open device is
  base R’s [`pdf()`](https://rdrr.io/r/grDevices/pdf.html) or
  [`postscript()`](https://rdrr.io/r/grDevices/postscript.html), which
  cannot draw other families, and it registers the font it picks with
  [`pdf()`](https://rdrr.io/r/grDevices/pdf.html) as Helvetica, so
  `ggsave("plot.pdf")` works; save with `device = cairo_pdf` to keep the
  font ([\#277](https://github.com/jrnold/ggthemes/issues/277)).

- New
  [`geom_label_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_label_economist_2017.md)
  draws the 2017 styleguide’s text blocks: a label in a shaded box with
  a pointer on one side, sized in points to the guide’s specification.
  `annotate("label_economist_2017", ...)` adds a single one
  ([\#277](https://github.com/jrnold/ggthemes/issues/277)).

- New timeline layers for the 2017 styleguide’s timelines:
  [`geom_event_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_timeline_economist_2017.md)
  (a dated event: a rule with an arrowhead to its label),
  [`geom_span_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_timeline_economist_2017.md)
  (a shaded period in the panel),
  [`geom_period_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_timeline_economist_2017.md)
  (thin alternating bars for successive periods, such as terms of
  office) and
  [`geom_year_band_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_timeline_economist_2017.md)
  (the year band used as a timeline’s x-axis)
  ([\#277](https://github.com/jrnold/ggthemes/issues/277)).

- New
  [`guide_axis_economist_2017()`](https://jrnold.github.io/ggthemes/reference/guide_axis_economist_2017.md)
  draws value-axis labels the way *The Economist* does: inside the
  panel, just above their gridlines and flush with its edge
  ([\#277](https://github.com/jrnold/ggthemes/issues/277)).

- New
  [`economist_2017_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2017_chart.md)
  finishes a plot as an Economist chart. It draws what a theme cannot
  set: the red tab above the title, the red rule across the top of a web
  chart and a red marker above each panel heading. It also lays the plot
  out as the guide does: a web chart’s key beside the title, y-axis
  titles above the panel, and end-of-axis labels kept within it. It
  takes a `footnote`, set ranged right on the source line, a `number`
  for the guide’s number box, and the `tab` size
  ([\#277](https://github.com/jrnold/ggthemes/issues/277)).

- New
  [`economist_2017_size()`](https://jrnold.github.io/ggthemes/reference/economist_2017_size.md)
  returns the guide’s chart sizes (1, 2 and 3 columns, leader, Free
  exchange, Espresso and the special-report grid) in inches or points,
  for [`ggsave()`](https://ggplot2.tidyverse.org/reference/ggsave.html)
  or knitr, and
  [`economist_2017_footnote()`](https://jrnold.github.io/ggthemes/reference/economist_2017_footnote.md)
  returns the guide’s footnote symbols in order of use (`*`, `†`, `‡`,
  `§`, `**`, …)
  ([\#277](https://github.com/jrnold/ggthemes/issues/277)).

- New
  [`geom_scale_break_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_scale_break_economist_2017.md)
  draws the styleguide’s broken-scale mark (p.25), a small zigzag on a
  y-axis that does not start at zero. It is decoration, not a
  transformation: truncate the axis with the scale’s `limits` and add
  the layer to declare it
  ([\#277](https://github.com/jrnold/ggthemes/issues/277)).

- New
  [`economist_2017_year()`](https://jrnold.github.io/ggthemes/reference/economist_2017_year.md)
  and
  [`economist_2017_year_format()`](https://jrnold.github.io/ggthemes/reference/economist_2017_year.md)
  label a dated axis as *The Economist* does, with years shortened to
  two digits except the first label and each century
  (`1948 52 56 ... 96 2000 04`)
  ([\#277](https://github.com/jrnold/ggthemes/issues/277)).

- `ggthemes_data` gains `economist_2017`, the colors of the 2017
  styleguide for print and web, with its chart sizes, typefaces and
  footnote symbols, and every swatch of the print palette on p.11 with
  the CMYK it specifies and its sRGB conversion through ISO Coated v2
  (FOGRA39), the guide’s own color space, from which the print palettes
  and theme colors are drawn; and `economist_design_system`, the color
  tokens of *The Economist*’s current Design System and of Marber, with
  derived lightness ramps for nine color families
  ([\#277](https://github.com/jrnold/ggthemes/issues/277)).

- New
  [`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md),
  [`economist_2024_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_pal.md),
  [`economist_2024_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_gradient_pal.md),
  [`economist_2024_seq_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_gradient_pal.md),
  [`economist_2024_div_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2024_gradient_pal.md),
  `scale_*_economist_2024()`, `scale_*_gradient_economist_2024()`,
  `scale_*_gradient2_economist_2024()` and
  [`economist_2024_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2024_chart.md)
  draw charts in the style *The Economist* has used since its redesign
  of March 2024: a warm gray print or white web ground, red first, a
  20/17/15 type scale and a short red tab. The colors are provisional
  and will be updated when a better corpus of examples is available.
  [`guide_colourbar_economist_2024()`](https://jrnold.github.io/ggthemes/reference/guide_colourbar_economist_2024.md)
  (or
  [`guide_colorbar_economist_2024()`](https://jrnold.github.io/ggthemes/reference/guide_colourbar_economist_2024.md)),
  the default guide of the continuous 2024 scales, draws a long, thin
  colorbar with its labels above it. It sets its own shape over the
  plot’s theme and is intended only for use with
  [`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md)
  ([\#277](https://github.com/jrnold/ggthemes/issues/277)).

- New
  [`geom_ribbon_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_ribbon_economist_2024.md)
  draws a band of uncertainty as *The Economist* has since 2024: a
  translucent ribbon in the series’ color with two hairline edges, which
  stay out of the key. New
  [`geom_gridline_economist_2024()`](https://jrnold.github.io/ggthemes/reference/geom_gridline_economist_2024.md)
  draws horizontal gridlines that break where a name stands on them, in
  the colour and width of
  [`theme_economist_2024()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2024.md).

- New
  [`economist_chart()`](https://jrnold.github.io/ggthemes/reference/economist_chart.md)
  finishes a
  [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
  plot as a classic print chart of *The Economist*: it draws the red
  tab, 5pt by 15pt at the top left, which is on 99% of the paper’s print
  charts of 2012 to 2016, an optional number box at the top right and,
  with `scale_break`, the classic zigzag that marks a value axis not
  starting at zero.

- New
  [`scale_x_date_economist()`](https://jrnold.github.io/ggthemes/reference/scale_x_date_economist.md)
  and
  [`guide_axis_economist_date()`](https://jrnold.github.io/ggthemes/reference/scale_x_date_economist.md)
  label a date axis as *The Economist*’s classic print charts did, by
  the span of the data, as measured on about 200 of the paper’s charts
  of 2012 to 2016: day numbers within one month (“1 4 7 … 28”, “August
  2013”), month names centered under each month with the year beneath
  (“J F M … 2016”), each year centered under its span (“2015 2016”), or
  years on the ticks every one, two or five years (“1996 2000 05 10
  15”). The guide measures the axis when the plot is drawn and shortens
  the labels to fit: “September”, “Sep” or “S”; “2016” or “16”.

- New
  [`economist_plus_minus()`](https://jrnold.github.io/ggthemes/reference/economist_plus_minus.md)
  and
  [`economist_plus_minus_format()`](https://jrnold.github.io/ggthemes/reference/economist_plus_minus.md)
  label a value axis as the classic charts did: negative values without
  minus signs, and a “+” and “–” on either side of zero.

- `ggthemes_data$economist` gains a `"coral"` series color (`#f15a40`),
  used in the print charts from 2015, `"economist red"` (`#e3120b`) and
  `"number box"` (`#518fa6`) in `bg`, and `palette`, the classic
  palette’s inferred CMYK specs with their screen colours and a
  confidence for each.

- [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
  gains `lightpanel`, which draws the panels paler than a deeper
  blue-gray ground, as many Economist charts of 2015 to 2018 did.
  `dkpanel`, which draws them darker than the ground as in 2012 to 2014,
  is now documented in the same terms. The two cannot be combined. The
  new colors are `"deep blue-gray"` and `"pale blue-gray"` in
  `ggthemes_data$economist$bg`.

- [`wsj_pal()`](https://jrnold.github.io/ggthemes/reference/wsj_pal.md)
  gains palettes measured on the charts and named for their roles, such
  as `"categorical"`, `"direction"`, `"comparison"` and `"bright"`
  ([\#299](https://github.com/jrnold/ggthemes/issues/299)).

- The
  [`wsj_pal()`](https://jrnold.github.io/ggthemes/reference/wsj_pal.md)
  palettes `"blues"`, `"greens"`, `"reds"`, `"golds"` and `"oranges"`
  now give up to seven shades. The shades past the third are not
  measured: they extend each hue with the tints the charts use
  ([\#299](https://github.com/jrnold/ggthemes/issues/299)).

- [`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md)
  gains `ink`, `subtitle_face` and `rules`, to match the type color,
  subtitle weight and reference rules of earlier and later charts. `ink`
  defaults to dark gray on the `"gray"` field, as on the charts from
  mid-2013, and to black on the others
  ([\#299](https://github.com/jrnold/ggthemes/issues/299)).

- New
  [`wsj_label()`](https://jrnold.github.io/ggthemes/reference/wsj_label.md)
  puts the unit on the topmost axis label only, as WSJ charts do. Use
  `top = "smallest"` on a reversed axis
  ([\#299](https://github.com/jrnold/ggthemes/issues/299)).

- New
  [`wsj_year_label()`](https://jrnold.github.io/ggthemes/reference/wsj_year_label.md)
  abbreviates every year after the first: `2011`, `'12`, `'13`
  ([\#299](https://github.com/jrnold/ggthemes/issues/299)).

- New
  [`geom_wsj_bands()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_bands.md)
  shades alternate intervals between the y breaks, in place of reference
  rules ([\#299](https://github.com/jrnold/ggthemes/issues/299)).

- New
  [`geom_wsj_callout()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_callout.md)
  draws WSJ number callouts: a filled box or circle with a tail pointing
  at the data point
  ([\#299](https://github.com/jrnold/ggthemes/issues/299)).

- New
  [`geom_wsj_threshold()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_threshold.md)
  fills a series above and below a threshold, and new
  [`geom_wsj_direction_bar()`](https://jrnold.github.io/ggthemes/reference/geom_wsj_direction_bar.md)
  labels the two sides with arrows
  ([\#299](https://github.com/jrnold/ggthemes/issues/299)).

- The dark variants of
  [`theme_solarized()`](https://jrnold.github.io/ggthemes/reference/theme_solarized.md),
  [`theme_solarized_2()`](https://jrnold.github.io/ggthemes/reference/theme_solarized.md),
  [`theme_hc()`](https://jrnold.github.io/ggthemes/reference/theme_hc.md)
  (`"darkunica"` and `"default_dark"`) and
  [`theme_stata()`](https://jrnold.github.io/ggthemes/reference/theme_stata.md)
  (`"s1rcolor"`) now draw unmapped geoms in their foreground color, so a
  plain
  [`geom_point()`](https://ggplot2.tidyverse.org/reference/geom_point.html)
  is no longer black on a dark background
  ([\#287](https://github.com/jrnold/ggthemes/issues/287)).

- [`theme_foundation()`](https://jrnold.github.io/ggthemes/reference/theme_foundation.md)
  gains a `header_family` argument to set the font of titles separately
  from `base_family`
  ([\#287](https://github.com/jrnold/ggthemes/issues/287)).

- New
  [`theme_selenized()`](https://jrnold.github.io/ggthemes/reference/theme_selenized.md),
  [`selenized_pal()`](https://jrnold.github.io/ggthemes/reference/selenized_pal.md),
  [`scale_colour_selenized()`](https://jrnold.github.io/ggthemes/reference/scale_selenized.md)
  and
  [`scale_fill_selenized()`](https://jrnold.github.io/ggthemes/reference/scale_selenized.md)
  use Jan Warchoł’s Selenized color scheme, a successor to Solarized
  with higher contrast. `variant` chooses its `"light"`, `"dark"`,
  `"black"` or `"white"` version; each has its own accent colors, and
  `ggthemes_data$selenized` holds them all.

- [`theme_par()`](https://jrnold.github.io/ggthemes/reference/theme_par.md)
  also sets the defaults for geoms from
  [`par()`](https://rdrr.io/r/graphics/par.html): color from `col`,
  background from `bg`, line width and type from `lwd` and `lty`, point
  shape from `pch`, and point and text size from `cex` and `ps`. Lines
  join with `par("ljoin")`. Discrete scales use the current
  [`palette()`](https://rdrr.io/r/grDevices/palette.html), recycled as
  base graphics does, and continuous scales use
  `hcl.colors(12, "YlOrRd", rev = TRUE)`, the default colors of
  [`image()`](https://rdrr.io/r/graphics/image.html)
  ([\#281](https://github.com/jrnold/ggthemes/issues/281)).

- New
  [`scale_colour_continuous_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_colour_gradient_tableau.md)
  and
  [`tableau_colour_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_color_pal.md)
  aliases, so every exported `color` function now also has a `colour`
  spelling ([\#269](https://github.com/jrnold/ggthemes/issues/269)).

- New “Package data” article on the package website draws every color,
  shape and linetype in `ggthemes_data`, each labeled with the
  expression that returns it, and the `ggthemes_data` help page gains
  examples of reading it
  ([\#265](https://github.com/jrnold/ggthemes/issues/265)).

- [`cleveland_shape_pal()`](https://jrnold.github.io/ggthemes/reference/cleveland_shape_pal.md)
  and
  [`scale_shape_cleveland()`](https://jrnold.github.io/ggthemes/reference/scale_shape_cleveland.md)
  gain an `edition` argument. `edition = "1994"` draws the symbol sets
  of the revised (second) edition of Cleveland’s *The Elements of
  Graphing Data*: an open circle, plus sign, `<`, S and W for
  overlapping data, and an open circle, solid circle, heavy ring, circle
  with a vertical line and circled dot for little overlap. The default,
  `"1985"`, keeps the first edition’s sets.

- [`tableau_shape_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_shape_pal.md)
  and
  [`scale_shape_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_shape_tableau.md)
  gain Tableau’s `"kpi"`, `"arrows"`, `"thin-arrows"`, `"gender"`,
  `"weather"` and `"bug-tracking"` shape palettes. All but `"kpi"` have
  fewer than two shapes with a base pch, so they need `unicode = TRUE`
  and give an error saying so without it
  ([\#290](https://github.com/jrnold/ggthemes/issues/290)).

- New
  [`geom_point_glyph()`](https://jrnold.github.io/ggthemes/reference/geom_point_glyph.md)
  draws the shapes of the `unicode = TRUE` palettes from the font of
  [`register_shapes_font()`](https://jrnold.github.io/ggthemes/reference/register_shapes_font.md),
  reading the font file through R’s glyph API on devices that support it
  (R 4.3 or later), so no font family has to be set and the plot works
  with
  [`ggsave()`](https://ggplot2.tidyverse.org/reference/ggsave.html).
  Other devices draw the shapes as ordinary points in the registered
  font family, except
  [`postscript()`](https://rdrr.io/r/grDevices/postscript.html), and
  [`pdf()`](https://rdrr.io/r/grDevices/pdf.html) before R 4.3, which
  draw base `pch` symbols and warn.
  [`pdf()`](https://rdrr.io/r/grDevices/pdf.html) files refer to the
  font without embedding it; new
  [`embed_shapes_font()`](https://jrnold.github.io/ggthemes/reference/embed_shapes_font.md)
  embeds it.

- New
  [`register_shapes_font()`](https://jrnold.github.io/ggthemes/reference/register_shapes_font.md)
  registers a font that ships with ggthemes and draws the shapes of the
  `unicode = TRUE` palettes
  ([`calc_shape_pal()`](https://jrnold.github.io/ggthemes/reference/calc_shape_pal.md),
  [`cleveland_shape_pal()`](https://jrnold.github.io/ggthemes/reference/cleveland_shape_pal.md),
  [`stata_shape_pal()`](https://jrnold.github.io/ggthemes/reference/stata_shape_pal.md)
  and
  [`tableau_shape_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_shape_pal.md))
  at a common size. In the best system font tested, the shapes of one
  palette differed in area by up to a factor of six, and several fonts
  lacked some of them. ggthemes registers the font when it loads, if
  systemfonts is installed. The missing-glyph warning now points to it,
  and once
  [`register_shapes_font()`](https://jrnold.github.io/ggthemes/reference/register_shapes_font.md)
  or
  [`geom_point_glyph()`](https://jrnold.github.io/ggthemes/reference/geom_point_glyph.md)
  has been called it no longer warns about shapes the font has.

- The shape palettes made with `unicode = TRUE` now check the device
  font when the plot is built rather than when the scale is created, so
  [`geom_point_glyph()`](https://jrnold.github.io/ggthemes/reference/geom_point_glyph.md)
  silences the missing-glyph warning wherever it appears in the plot’s
  code.

### Minor improvements and fixes

- `theme_wsj(color)` is soft-deprecated in favor of `paper`, which
  offers the five fields measured on the charts. `"brown"` is now called
  `"ivory"`. `"green"` and `"blue"` still work, with a warning; their
  nearest current fields are the lighter `"pale_green"` and
  `"pale_blue"`
  ([\#299](https://github.com/jrnold/ggthemes/issues/299)).

- The
  [`wsj_pal()`](https://jrnold.github.io/ggthemes/reference/wsj_pal.md)
  palettes `"rgby"`, `"red_green"`, `"black_green"`, `"dem_rep"` and
  `"colors6"` are soft-deprecated. They still return their old colors
  and have no like-for-like replacement: switch to a current palette
  such as `"categorical"` or `"direction"`, which changes the colors
  ([\#299](https://github.com/jrnold/ggthemes/issues/299)).

- Calling
  [`cleveland_shape_pal()`](https://jrnold.github.io/ggthemes/reference/cleveland_shape_pal.md)
  or
  [`scale_shape_cleveland()`](https://jrnold.github.io/ggthemes/reference/scale_shape_cleveland.md)
  without `unicode` is soft-deprecated. `unicode` still defaults to
  `FALSE`, and will default to `TRUE` in ggthemes 9.0.0, so that both
  symbol sets draw all five shapes.

- [`scale_colour_colorblind()`](https://jrnold.github.io/ggthemes/reference/colorblind.md)
  now always warns that it is deprecated; use
  [`scale_colour_colourblind()`](https://jrnold.github.io/ggthemes/reference/colorblind.md)
  ([\#287](https://github.com/jrnold/ggthemes/issues/287)).

- [`extended_range_breaks_()`](https://jrnold.github.io/ggthemes/reference/extended_range_breaks_.md)
  is deprecated. Use
  [`extended_range_breaks()`](https://jrnold.github.io/ggthemes/reference/range_breaks.md):
  `extended_range_breaks_(dmin, dmax, n)` is
  `extended_range_breaks(n)(c(dmin, dmax))`
  ([\#287](https://github.com/jrnold/ggthemes/issues/287)).

- [`theme_solid()`](https://jrnold.github.io/ggthemes/reference/theme_solid.md)’s
  `base_size` and `base_family` now set the default size and font of
  text geoms; they were ignored
  ([\#287](https://github.com/jrnold/ggthemes/issues/287)).

- [`theme_hc()`](https://jrnold.github.io/ggthemes/reference/theme_hc.md)
  and
  [`theme_pander()`](https://jrnold.github.io/ggthemes/reference/theme_pander.md)
  are now complete themes built on
  [`theme_grey()`](https://ggplot2.tidyverse.org/reference/ggtheme.html),
  like the package’s other themes, so the active theme
  ([`theme_set()`](https://ggplot2.tidyverse.org/reference/get_theme.html))
  no longer leaks into them. Their spacing now scales with `base_size`
  ([\#287](https://github.com/jrnold/ggthemes/issues/287)).

- [`geom_tufteboxplot()`](https://jrnold.github.io/ggthemes/reference/geom_tufteboxplot.md)
  and
  [`stat_fivenumber()`](https://jrnold.github.io/ggthemes/reference/stat_fivenumber.md)
  now draw horizontal box plots. A discrete `y` with a continuous `x`
  now summarizes `x`, as in
  [`geom_boxplot()`](https://ggplot2.tidyverse.org/reference/geom_boxplot.html);
  before, it summarized the factor codes of `y` and drew the plot
  wrongly without a warning. A new `orientation` argument sets the
  direction when it can’t be inferred
  ([\#287](https://github.com/jrnold/ggthemes/issues/287)).

- [`geom_tufteboxplot()`](https://jrnold.github.io/ggthemes/reference/geom_tufteboxplot.md)
  legend keys are now point ranges, as intended; they were drawn as
  boxes ([\#287](https://github.com/jrnold/ggthemes/issues/287)).

- [`geom_rangeframe()`](https://jrnold.github.io/ggthemes/reference/geom_rangeframe.md)
  now sets line width with the `linewidth` aesthetic, as ggplot2’s line
  geoms have since 3.4.0; `linewidth` was ignored before. `size` still
  works, with a deprecation warning
  ([\#287](https://github.com/jrnold/ggthemes/issues/287)).

- [`smart_digits()`](https://jrnold.github.io/ggthemes/reference/smart_digits.md)
  and
  [`smart_digits_format()`](https://jrnold.github.io/ggthemes/reference/smart_digits.md)
  are deprecated in favor of
  [`scales::label_number()`](https://scales.r-lib.org/reference/label_number.html).
  Until they are removed, they round to the smallest gap between values,
  so evenly spaced breaks stay distinct:
  `smart_digits(c(0, 25, 50, 75, 100))` no longer returns
  `"0" "0" "0" "100" "100"`
  ([\#286](https://github.com/jrnold/ggthemes/issues/286)).

- The
  [`theme_solarized()`](https://jrnold.github.io/ggthemes/reference/theme_solarized.md)
  example draws a plot for each accent color again; it looked the
  accents up under the wrong name and drew none.
  [`?solarized_pal`](https://jrnold.github.io/ggthemes/reference/solarized_pal.md)
  now lists the accent names and says the palette has eight colors, not
  seven.

- [`theme_par()`](https://jrnold.github.io/ggthemes/reference/theme_par.md)
  now follows base graphics more closely
  ([\#280](https://github.com/jrnold/ggthemes/issues/280)):

  - `par("las")` rotates the tick labels instead of the axis titles,
    which stay parallel to their axis.
  - `par("adj")` sets only the horizontal justification of titles; it no
    longer moves all text vertically.
  - The panel box uses `par("fg")` instead of the plotting colour
    `par("col")`.
  - The symbol font, `font = 5`, warns and uses a plain face instead of
    failing.
  - It now uses `cex` (the default `base_size` is
    `par("ps") * par("cex")`), `lwd`, `bty`, `ann`, `mgp`, `mex` and
    `oma`, and sizes margins as base graphics does, so they are no
    longer far wider than in a base plot.
  - A `tck` of 0.5 or more draws grid lines, and smaller values set the
    tick length from the plot region size.
  - The `sub` parameters also style `plot.subtitle` and `plot.caption`.

- The deprecation warnings for the renamed Tableau palettes
  `"Red-Blue-Brown"` and `"Classic Area-Brown"` now come from lifecycle,
  so they name the release that deprecated them
  ([\#273](https://github.com/jrnold/ggthemes/issues/273)).

- [`bank_plot()`](https://jrnold.github.io/ggthemes/reference/bank_plot.md)
  and
  [`bank_plot_multiscale()`](https://jrnold.github.io/ggthemes/reference/bank_plot_multiscale.md)
  now report a `plot` that is not a ggplot object, and a `layer` that is
  not a whole number within range, with errors that name the argument
  ([\#274](https://github.com/jrnold/ggthemes/issues/274)).

- `economist_pal(n = 0)` no longer fails with “object ‘i’ not found”; it
  now returns `character(0)`
  ([\#266](https://github.com/jrnold/ggthemes/issues/266)).

- [`few_pal()`](https://jrnold.github.io/ggthemes/reference/few_pal.md)’s
  `palette` argument now lists its options in the help page, and the
  deprecation badges in
  [`?circlefill_shape_pal`](https://jrnold.github.io/ggthemes/reference/circlefill_shape_pal.md),
  `?colorblind` and
  [`?scale_shape_circlefill`](https://jrnold.github.io/ggthemes/reference/scale_shape_circlefill.md)
  now render instead of showing raw `` `r lifecycle::badge()` `` text
  ([\#268](https://github.com/jrnold/ggthemes/issues/268)).

- [`scale_fill_colorblind()`](https://jrnold.github.io/ggthemes/reference/colorblind.md)
  and
  [`scale_fill_colourblind()`](https://jrnold.github.io/ggthemes/reference/colorblind.md)
  are no longer deprecated. Only
  [`scale_colour_colorblind()`](https://jrnold.github.io/ggthemes/reference/colorblind.md),
  which mixes spellings, remains deprecated, and its warning now points
  to
  [`scale_colour_colourblind()`](https://jrnold.github.io/ggthemes/reference/colorblind.md)
  instead of wrongly naming
  [`scale_color_colorblind()`](https://jrnold.github.io/ggthemes/reference/colorblind.md)
  as deprecated
  ([\#269](https://github.com/jrnold/ggthemes/issues/269)).

- [`scale_linetype_stata()`](https://jrnold.github.io/ggthemes/reference/scale_linetype_stata.md)
  and
  [`stata_linetype_pal()`](https://jrnold.github.io/ggthemes/reference/stata_linetype_pal.md)
  no longer fail with “invalid line type” on plots with 11 or more
  linetypes. The eleventh, Stata’s longdash_shortdash, was stored as
  `"F434343"`, which is not a valid R linetype; it is now `"F434"`
  ([\#263](https://github.com/jrnold/ggthemes/issues/263)).

- [`solarized_pal()`](https://jrnold.github.io/ggthemes/reference/solarized_pal.md)
  and
  [`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md)
  now give an error that lists the valid values when `accent` or `paper`
  (or the deprecated `color`) is unknown. Before,
  [`solarized_pal()`](https://jrnold.github.io/ggthemes/reference/solarized_pal.md)
  returned a palette with no colors and
  [`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md)
  a theme with no background fill
  ([\#272](https://github.com/jrnold/ggthemes/issues/272)).

- [`stata_linetype_pal()`](https://jrnold.github.io/ggthemes/reference/stata_linetype_pal.md)
  now warns when asked for more than its 11 linetypes and errors for a
  negative `n`, as the other palettes do
  ([\#272](https://github.com/jrnold/ggthemes/issues/272)).

- [`tableau_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_gradient_pal.md)
  now gives an error that lists the valid palettes when `palette` is
  unknown, instead of “subscript out of bounds”.
  [`tableau_seq_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_gradient_pal.md)
  and
  [`tableau_div_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_gradient_pal.md)
  now say so when given arguments they ignore
  ([\#272](https://github.com/jrnold/ggthemes/issues/272)).

- The Tableau `"arrows"` and `"thin-arrows"` shape palettes in
  `` ggthemes_data$tableau$`shape-palettes` `` held the same eight
  characters, so they drew identically. `"arrows"` now uses solid arrows
  (U+2B05 to U+2B0B and U+27A1) and `"thin-arrows"` line arrows (U+2190
  to U+2199) in the same eight directions. Three other Tableau shapes
  now carry the variation selector their `unicode` field records: the
  kpi check mark and multiplication sign gain the text-style selector,
  and the weather snowman loses a stray one
  ([\#264](https://github.com/jrnold/ggthemes/issues/264)).

- [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
  now gives the panel and strips the blue-gray fill the theme intends.
  It asked for a color the data never defined, so their fill was `NA`
  and the plot background showed through
  ([\#266](https://github.com/jrnold/ggthemes/issues/266)).

- [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
  now leaves a margin between the title and subtitle, which ran together
  ([\#266](https://github.com/jrnold/ggthemes/issues/266)).

- [`theme_solarized_2()`](https://jrnold.github.io/ggthemes/reference/theme_solarized.md)
  now colors its axis lines. A typo in the color name left them unset
  ([\#272](https://github.com/jrnold/ggthemes/issues/272)).

## ggthemes 7.0.0

CRAN release: 2026-10-03

- Fix
  [`palette_pander()`](https://jrnold.github.io/ggthemes/reference/palette_pander.md)
  returning a color for `n = 0`; it now returns `character(0)`.

- The README is reorganized: an overview of what the package provides, a
  two-column theme gallery linked to the reference pages, a geoms
  section and current installation instructions. The full color palette
  gallery moves to a new “Color palettes” article on the package
  website, drawn as images; the README’s HTML swatches rendered as empty
  cells on GitHub, which strips their colors.

- Fix
  [`theme_foundation()`](https://jrnold.github.io/ggthemes/reference/theme_foundation.md)
  on ggplot2 \>= 4.0.0. It is meant to clear every color and fill
  inherited from
  [`theme_grey()`](https://ggplot2.tidyverse.org/reference/ggtheme.html),
  but ggplot2 4.0.0’s S7 theme elements hid them from the check, so
  [`theme_grey()`](https://ggplot2.tidyverse.org/reference/ggtheme.html)’s
  gray panel, gray strips and white grid lines leaked into every theme
  built on it. On ggplot2 4.x this changes the appearance of
  [`theme_base()`](https://jrnold.github.io/ggthemes/reference/theme_base.md),
  [`theme_calc()`](https://jrnold.github.io/ggthemes/reference/theme_calc.md),
  [`theme_clean()`](https://jrnold.github.io/ggthemes/reference/theme_clean.md),
  [`theme_fivethirtyeight()`](https://jrnold.github.io/ggthemes/reference/theme_fivethirtyeight.md),
  [`theme_foundation()`](https://jrnold.github.io/ggthemes/reference/theme_foundation.md),
  [`theme_gdocs()`](https://jrnold.github.io/ggthemes/reference/theme_gdocs.md),
  [`theme_numbers()`](https://jrnold.github.io/ggthemes/reference/theme_numbers.md),
  [`theme_solarized_2()`](https://jrnold.github.io/ggthemes/reference/theme_solarized.md),
  [`theme_solid()`](https://jrnold.github.io/ggthemes/reference/theme_solid.md),
  [`theme_stata()`](https://jrnold.github.io/ggthemes/reference/theme_stata.md)
  and
  [`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md)
  back to their intended look, which ggplot2 3.5.x users already saw. In
  particular, `theme_solid(fill = )` now fills the panel rather than
  only the area around it.

- Expand the README theme gallery to cover every non-deprecated exported
  theme, pairing each with its matching palette where available.

- [`theme_map()`](https://jrnold.github.io/ggthemes/reference/theme_map.md)
  places its legend with `legend.position = "inside"` and
  `legend.position.inside`, instead of the numeric `legend.position`
  deprecated in ggplot2 3.5.0. The legend is drawn in the same place.

- [`geom_tufteboxplot()`](https://jrnold.github.io/ggthemes/reference/geom_tufteboxplot.md)
  gains a `linewidth` aesthetic for its lines, as in
  [`ggplot2::geom_pointrange()`](https://ggplot2.tidyverse.org/reference/geom_linerange.html);
  `size` now sets only point sizes. This removes the ggplot2 deprecation
  warnings it emitted on every plot. Setting `size` without `linewidth`
  still widens the lines too, so existing code draws the same, and plots
  drawn with the defaults are unchanged.

- [`stat_fivenumber()`](https://jrnold.github.io/ggthemes/reference/stat_fivenumber.md)
  declares the aesthetics it drops, so it no longer warns that `y` was
  dropped during the statistical transformation.

- Fix
  [`solarized_pal()`](https://jrnold.github.io/ggthemes/reference/solarized_pal.md)
  storing the palette function instead of the palette size in its
  `max_n` attribute. Requesting more than eight colors now pads with
  `NA` after the usual warning instead of failing with “subscript out of
  bounds”, and `n = 0` returns `character(0)`.

- Fix
  [`few_pal()`](https://jrnold.github.io/ggthemes/reference/few_pal.md)
  returning two colors for `n = 0`; it now returns `character(0)`.

- Require ggplot2 \>= 3.5.2.
  [`bank_plot()`](https://jrnold.github.io/ggthemes/reference/bank_plot.md)
  and
  [`bank_plot_multiscale()`](https://jrnold.github.io/ggthemes/reference/bank_plot_multiscale.md)
  already called
  [`ggplot2::is_ggplot()`](https://ggplot2.tidyverse.org/reference/is_tests.html),
  so older versions failed at run time.

- Correct the documented values of `type` in
  [`scale_colour_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_color_tableau.md)
  and
  [`scale_fill_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_color_tableau.md):
  they are `"regular"`, `"ordered-sequential"` and
  `"ordered-diverging"`, not `"sequential"` and `"diverging"`.

- BREAKING CHANGE:
  [`theme_excel_new()`](https://jrnold.github.io/ggthemes/reference/theme_excel_new.md)
  now matches the chart chrome Excel actually draws, decoded from the
  chart XML that Excel writes. Major gridlines are `#D9D9D9` rather than
  `#BFBFBF`; axis lines are drawn in `#BFBFBF`, where previously there
  were none; and axis titles are one point larger than axis labels, as
  in Excel. Existing plots will change appearance.

- [`theme_excel_new()`](https://jrnold.github.io/ggthemes/reference/theme_excel_new.md)
  documents that Excel’s font has been Aptos since 2023. `base_family`
  still defaults to `"sans"`, since Aptos is rarely installed outside
  Office; pass `base_family = "Aptos Narrow"` for a closer match.

- Add the current Microsoft Office theme, which Microsoft made the
  default in 2023, as the `"Office"` Excel theme: `#156082`, `#E97132`,
  `#196B24`, `#0F9ED5`, `#A02B93`, `#4EA72E`.
  `ggthemes_data$excel$themes` now has 51 themes.

- BREAKING CHANGE:
  [`excel_new_pal()`](https://jrnold.github.io/ggthemes/reference/excel_new_pal.md),
  [`scale_colour_excel_new()`](https://jrnold.github.io/ggthemes/reference/scale_excel_new.md)
  and
  [`scale_fill_excel_new()`](https://jrnold.github.io/ggthemes/reference/scale_excel_new.md)
  now default to `theme = "Office"` instead of `"Office Theme"`, so they
  again match a default chart in current Excel. Plots that relied on the
  default will change appearance. Pass `theme = "Office 2013"` to keep
  the previous colors.

- The Excel themes `"Office Theme"` and `"Office 2007-2010"` have been
  renamed `"Office 2013"` and `"Office 2007"`, following Microsoft’s own
  renaming of the built-in themes. The old names still work and select
  the same colors as before.

- Add
  [`bank_slopes_multiscale()`](https://jrnold.github.io/ggthemes/reference/bank_slopes_multiscale.md)
  and
  [`bank_plot_multiscale()`](https://jrnold.github.io/ggthemes/reference/bank_plot_multiscale.md),
  implementing multi-scale banking to 45 degrees (Heer and Agrawala
  2006, section 3). Single-scale banking considers all of the data at
  once, so it accentuates local features and can obscure larger-scale
  trends. Multi-scale banking uses spectral analysis to identify the
  frequency scales that carry real energy, low-pass filters the data to
  each scale, and banks the resulting trend curve, returning one aspect
  ratio per scale.
  [`bank_slopes_multiscale()`](https://jrnold.github.io/ggthemes/reference/bank_slopes_multiscale.md)
  returns a tibble of frequencies and ratios;
  [`bank_plot_multiscale()`](https://jrnold.github.io/ggthemes/reference/bank_plot_multiscale.md)
  returns one `ggplot` per scale, reproducing the small-multiples
  display used in the paper. On `sunspot.year` the implementation
  selects the same frequency scales the paper reports.

- [`stata_shape_pal()`](https://jrnold.github.io/ggthemes/reference/stata_shape_pal.md)
  now fails with a message naming the offending symbolstyles when
  Stata’s shape data does not contain the ten the palette selects. It
  previously looked them up with a bare
  [`match()`](https://rdrr.io/r/base/match.html), so a renamed or
  missing `symbolstyle` produced an all-`NA` row that was silently
  dropped as “no font-independent equivalent”, leaving `max_n` quietly
  below the documented ten. The list of ten now lives in one place and
  `data-raw/build.R` sources it, so the build’s duplicate-pch check
  cannot run over a stale copy.

- BREAKING CHANGE:
  [`stata_shape_pal()`](https://jrnold.github.io/ggthemes/reference/stata_shape_pal.md),
  [`calc_shape_pal()`](https://jrnold.github.io/ggthemes/reference/calc_shape_pal.md),
  [`tableau_shape_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_shape_pal.md)
  and
  [`cleveland_shape_pal()`](https://jrnold.github.io/ggthemes/reference/cleveland_shape_pal.md)
  now return base pch codes by default instead of pch codes derived from
  Unicode glyphs. R draws a negative pch by asking the device font for
  that codepoint, so these palettes rendered as blank boxes in a font
  without coverage — R’s default `sans` covers one of the eight
  codepoints they relied on — and aborted outright on base
  [`pdf()`](https://rdrr.io/r/grDevices/pdf.html)/[`postscript()`](https://rdrr.io/r/grDevices/postscript.html).
  Pass `unicode = TRUE` to restore the previous values.
  [`scale_shape_stata()`](https://jrnold.github.io/ggthemes/reference/scale_shape_stata.md),
  [`scale_shape_calc()`](https://jrnold.github.io/ggthemes/reference/scale_shape_calc.md),
  [`scale_shape_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_shape_tableau.md)
  and
  [`scale_shape_cleveland()`](https://jrnold.github.io/ggthemes/reference/scale_shape_cleveland.md)
  gain the same argument.

- BREAKING CHANGE: `max_n` is reduced on the default branch for the
  palettes whose source symbols have no font-independent equivalent:
  `calc` 13 to 7, `tableau_shape_pal("filled")` 10 to 6,
  `tableau_shape_pal("default")` 10 to 8,
  `cleveland_shape_pal(overlap = FALSE)` 5 to 3 and
  `tableau_shape_pal("proportions")` 5 to 2. Those shapes are dropped
  rather than approximated by a different shape.
  [`stata_shape_pal()`](https://jrnold.github.io/ggthemes/reference/stata_shape_pal.md)
  and
  [`few_shape_pal()`](https://jrnold.github.io/ggthemes/reference/few_shape_pal.md)
  are unaffected — their symbol sets map exactly.

- BREAKING CHANGE: the `pch` column of the shape tables in
  `ggthemes_data` now holds the font-independent base pch, `NA` where
  there is none. The previous Unicode-derived values move to a new
  `pch_unicode` column, and a new `shape` column carries the canonical
  shape name both are derived from.

- BREAKING CHANGE:
  [`tremmel_shape_pal()`](https://jrnold.github.io/ggthemes/reference/tremmel_shape_pal.md)
  returned symbol sets that did not match Tremmel (1995). `n = 2` now
  returns a solid circle and a plus sign (was two circles),
  `overlap = TRUE` returns an empty circle and a plus sign (was a square
  and a plus sign), and `alt = TRUE` returns a solid circle, plus sign
  and empty triangle (was identical to `alt = FALSE`, making the
  argument a no-op).

- Fix
  [`scale_shape_tremmel()`](https://jrnold.github.io/ggthemes/reference/scale_shape_tremmel.md)
  defaulting to `alt = TRUE` while
  [`tremmel_shape_pal()`](https://jrnold.github.io/ggthemes/reference/tremmel_shape_pal.md)
  defaulted to `alt = FALSE`, so a palette and its own scale disagreed
  at `n = 3`. Both now default to `FALSE`, the variant Tremmel’s
  Experiment 1 measured.

- Fix `cleveland_shape_pal(overlap = TRUE)` drawing a `W` where an `S`
  was intended; the stored row paired the name `LATIN CAPITAL LETTER S`
  with pch 87.

- Fix mislabelled and corrupted shape data: LibreOffice’s
  `BLACK DOWN-POINTING CHARACTER` (now `TRIANGLE`), Google Docs’ star
  named `MULTIPLICATION X`, Excel’s em dash declared as `U+2013`, and
  Tableau’s `CLOUD WITH RAIN`, stored as a mojibake sequence rather than
  `U+1F327`.

- The shape tables are now validated as they are built: a shape name
  outside the vocabulary, a `character` that disagrees with its own
  `unicode`, or two shapes in one palette sharing a pch all fail the
  build, and the same checks run as tests against the built data.

- `warn_unicode_pch()`’s locale guess is joined by a real font-coverage
  check using
  [`systemfonts::glyph_info()`](https://systemfonts.r-lib.org/reference/glyph_info.html)
  when `systemfonts` is installed, naming the glyphs the device font
  cannot draw. `systemfonts` is used in `Suggests`. The locale and
  coverage checks are independent failure modes and both run: a UTF-8
  session can still meet a font with no glyph, and a font with full
  coverage still fails with `mbcsToSbcs` on a non-UTF-8 session. Note
  that R exposes no way to read back a device’s `family=`, so the probe
  measures the default font and the warning names the font it actually
  measured.

- Discrete color palettes now reject a negative `n` with an error naming
  the argument and the palette that was called. Palettes built on
  [`scales::manual_pal()`](https://scales.r-lib.org/reference/pal_manual.html)
  — including
  [`calc_pal()`](https://jrnold.github.io/ggthemes/reference/calc_pal.md),
  [`canva_pal()`](https://jrnold.github.io/ggthemes/reference/canva_pal.md),
  [`colorblind_pal()`](https://jrnold.github.io/ggthemes/reference/colorblind.md),
  [`excel_pal()`](https://jrnold.github.io/ggthemes/reference/excel_pal.md),
  [`excel_new_pal()`](https://jrnold.github.io/ggthemes/reference/excel_new_pal.md),
  [`fivethirtyeight_pal()`](https://jrnold.github.io/ggthemes/reference/fivethirtyeight_pal.md),
  [`gdocs_pal()`](https://jrnold.github.io/ggthemes/reference/gdocs_pal.md),
  [`hc_pal()`](https://jrnold.github.io/ggthemes/reference/hc_pal.md),
  [`stata_pal()`](https://jrnold.github.io/ggthemes/reference/stata_pal.md)
  and
  [`wsj_pal()`](https://jrnold.github.io/ggthemes/reference/wsj_pal.md)
  — previously failed with R’s internal
  `argument must be coercible to non-negative integer` from
  [`seq_len()`](https://rdrr.io/r/base/seq.html). This raises the
  minimum version of scales to 1.4.0, which is where
  [`scales::new_discrete_palette()`](https://scales.r-lib.org/reference/new_continuous_palette.html)
  was introduced.

- [`bank_slopes()`](https://jrnold.github.io/ggthemes/reference/bank_slopes.md)
  and
  [`bank_plot()`](https://jrnold.github.io/ggthemes/reference/bank_plot.md)
  report an invalid `method`, and
  [`tableau_shape_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_shape_pal.md)
  an invalid `palette`, with a message naming the argument and the value
  supplied instead of
  [`match.arg()`](https://rdrr.io/r/base/match.arg.html)’s
  `'arg' should be one of ...`. Misspellings now get a “Did you mean”
  hint.

- Deprecate
  [`ptol_pal()`](https://jrnold.github.io/ggthemes/reference/ptol_pal.md),
  [`scale_colour_ptol()`](https://jrnold.github.io/ggthemes/reference/scale_ptol.md),
  [`scale_color_ptol()`](https://jrnold.github.io/ggthemes/reference/scale_ptol.md)
  and
  [`scale_fill_ptol()`](https://jrnold.github.io/ggthemes/reference/scale_ptol.md).
  Use the [khroma](https://CRAN.R-project.org/package=khroma) package
  instead, which tracks Paul Tol’s color schemes as he revises them. The
  ggthemes palette is the original 12-color qualitative scheme from
  Tol’s 2012 technical note and has not followed the revisions on his
  current site, <https://sronpersonalpages.nl/~pault/>; the closest
  successor is `khroma::colour("muted")`. The functions still work, but
  warn.

- BREAKING CHANGE: The Tableau palette `"Red-Blue-Brown"` has been
  renamed to `"Blue-Red-Brown"`, matching both the name Tableau uses and
  the palette’s actual color order (blue, red, brown). The old name
  still works but warns.

- BREAKING CHANGE: The Tableau palette `"Classic Area-Brown"` has been
  renamed to `"Classic Area Brown"`, for consistency with its siblings
  `"Classic Area Red"` and `"Classic Area Green"`. The old name still
  works but warns.

- Fix two corrupted colors in the `"Gray Warm"` ordered-sequential
  Tableau palette. Position 7 was `#b047a4` (a magenta, in a warm-gray
  ramp) and is now `#b0a8a4`; position 18 was `#665c51`, which broke the
  ramp’s monotonic blue channel, and is now `#665c5a`. Plots using
  `scale_colour_gradient_tableau("Gray Warm")` will change appearance.

- Fix a duplicated color (`#fa9d4f`) in the `"Red-Gold"`
  ordered-sequential Tableau palette, which gave it 21 colors where
  every other 20-step Tableau sequential palette has 20. Plots using
  `"Red-Gold"` will change appearance.

- Remove `data-raw/theme-data/tableau-new.yml`, an unused duplicate of
  `tableau.yml`.

- The test suite no longer requires suggested packages to be installed.
  `expect_hexcolor()` used **stringr** and **glue** on every palette
  test, and stringr had moved from `Imports` to `Suggests`; it now uses
  base equivalents. The tests that genuinely need **withr** or
  **farver** skip when those are absent instead of erroring.

- [`geom_rangeframe()`](https://jrnold.github.io/ggthemes/reference/geom_rangeframe.md)
  now errors on a `sides` value that names no side, rather than silently
  drawing nothing. `sides` packs side letters into one string, so a typo
  such as `sides = "xy"` previously produced an empty layer with no
  message. Valid values are strings made up of `"t"`, `"r"`, `"b"` and
  `"l"`.

- Fix the
  [`?extended_range_breaks`](https://jrnold.github.io/ggthemes/reference/range_breaks.md)
  help page, which described a function `scales_extended_range_breaks()`
  that does not exist and attributed the wrong return value to each
  function.
  [`extended_range_breaks_()`](https://jrnold.github.io/ggthemes/reference/extended_range_breaks_.md)
  returns the break values;
  [`extended_range_breaks()`](https://jrnold.github.io/ggthemes/reference/range_breaks.md)
  returns a breaks function. The page now also warns that ggplot2 passes
  a `breaks` function the expanded scale limits, so
  `breaks = extended_range_breaks()` labels the panel edges rather than
  the data extremes; apply the function to the data to label the
  extremes.

- Fix
  [`theme_economist_white()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
  failing on installations without **dplyr**. The internal
  `get_colors()` helper called
  [`dplyr::filter()`](https://dplyr.tidyverse.org/reference/filter.html),
  but dplyr is a suggested package, not an import; it now uses base
  subsetting. The test suite no longer uses dplyr either, so
  `R CMD check` passes with only the hard dependencies installed.

- Fix the `@family` tags that split related help pages apart. Word-order
  and singular/plural inconsistencies (`stata colour`,
  `solarized colour`, `shape stata`, `shape tableau`) each put one page
  in a family of its own, so it linked to nothing.
  [`?extended_range_breaks`](https://jrnold.github.io/ggthemes/reference/range_breaks.md)
  had no family at all and was unreachable from
  [`theme_tufte()`](https://jrnold.github.io/ggthemes/reference/theme_tufte.md),
  [`geom_rangeframe()`](https://jrnold.github.io/ggthemes/reference/geom_rangeframe.md)
  and
  [`geom_tufteboxplot()`](https://jrnold.github.io/ggthemes/reference/geom_tufteboxplot.md),
  which it is meant to be used with; those four now cross-reference each
  other.

- Add vdiffr visual regression baselines for every exported theme, and
  swatch baselines plus property assertions (valid hex, no duplicate
  colors, stable lengths, monotone lightness, no out-of-family color,
  monotone gray ramps) for the Tableau palette families. These are
  development-only tests and do not run on CRAN; `vdiffr (>= 1.0.6)` and
  `farver` are now used in `Suggests`
  ([\#219](https://github.com/jrnold/ggthemes/issues/219)).

- Add support for Stata’s `st` scheme family, which has been Stata’s
  factory default since Stata 18.
  [`stata_pal()`](https://jrnold.github.io/ggthemes/reference/stata_pal.md)
  and
  [`scale_colour_stata()`](https://jrnold.github.io/ggthemes/reference/scale_stata.md)
  gain the `"stcolor"` scheme (the `stc1`–`stc15` colors), and
  [`theme_stata()`](https://jrnold.github.io/ggthemes/reference/theme_stata.md)
  gains the `"stcolor"`, `"stcolor_alt"`, `"stmono1"`, `"stmono2"` and
  `"stsj"` schemes. `stgcolor` and `stgcolor_alt` are not included: they
  differ from `stcolor` only in physical graph dimensions, which a
  ggplot2 theme does not carry.

- The 19 named colors Stata 18 added (`stc1`–`stc15` plus the `stblue`,
  `stred`, `stgreen` and `styellow` aliases) are now in
  `ggthemes_data$stata$colors$names`.

- Omitting `scheme` in
  [`stata_pal()`](https://jrnold.github.io/ggthemes/reference/stata_pal.md),
  [`scale_colour_stata()`](https://jrnold.github.io/ggthemes/reference/scale_stata.md),
  [`scale_fill_stata()`](https://jrnold.github.io/ggthemes/reference/scale_stata.md)
  and
  [`theme_stata()`](https://jrnold.github.io/ggthemes/reference/theme_stata.md)
  is now soft-deprecated. It still resolves to `"s2color"`, but the
  default will change to `"stcolor"` in ggthemes 8.0.0, following Stata.
  Pass `scheme` explicitly to keep the current appearance.

- BEHAVIOR CHANGE: `stata_pal("mono")` returned the wrong colors at
  positions 6 and 12 (`gs14` and `gs15` instead of `gs12` and `gs5`). It
  now matches Stata’s `s1mono`/`s2mono` exactly, including the fact that
  Stata repeats `gs12` and `gs5` at positions 14 and 15. Plots using
  `"mono"` with six or more levels will change.

- Fix `stata_pal("economist")`, which returned `NA` as its first color
  because the scheme referred to a non-existent color `dkblue`. It is
  now `edkblue`, matching Stata’s `scheme-economist.scheme`.

- Fix `attr(stata_pal(scheme), "max_n")`, which reported `2` rather than
  `15` because it measured the columns of the palette table instead of
  its rows.

- Add Apple Numbers support:
  [`numbers_pal()`](https://jrnold.github.io/ggthemes/reference/numbers_pal.md),
  [`scale_colour_numbers()`](https://jrnold.github.io/ggthemes/reference/scale_numbers.md),
  [`scale_color_numbers()`](https://jrnold.github.io/ggthemes/reference/scale_numbers.md),
  [`scale_fill_numbers()`](https://jrnold.github.io/ggthemes/reference/scale_numbers.md),
  and
  [`theme_numbers()`](https://jrnold.github.io/ggthemes/reference/theme_numbers.md).
  All 12 Numbers chart palettes are available by their Numbers names
  (`"Classic"`, the default, through `"Spectrum"`), each providing six
  series colors.
  [`theme_numbers()`](https://jrnold.github.io/ggthemes/reference/theme_numbers.md)
  follows the chart style defaults that ship inside Numbers: no panel
  fill, gridlines in the value direction only, a bottom chart border,
  and no tick marks.

- The palettes are generated from Apple Numbers 14.5 by
  `data-raw/reference/numbers/fetch.sh` and
  `data-raw/numbers_palettes.R`; see
  `data-raw/reference/numbers/SOURCES.md`. This replaces
  `data-raw/theme-data/numbers-charts.yml`, an unused file added in 2018
  that was never wired into `data-raw/build.R` and held iWork-era colors
  matching no current Numbers palette.

- Fix two incorrect colors in the Google Docs palette, checked against
  the series colors a current Google Sheets chart actually renders.
  `teal 2` was `#ff994d`, a duplicate of `orange 2`, and is now
  `#7ed1d7`; `teal 3` was `#c9e4e7` and is now `#b5e5e8`. This changes
  the output of
  [`gdocs_pal()`](https://jrnold.github.io/ggthemes/reference/gdocs_pal.md),
  [`scale_colour_gdocs()`](https://jrnold.github.io/ggthemes/reference/scale_gdocs.md),
  and
  [`scale_fill_gdocs()`](https://jrnold.github.io/ggthemes/reference/scale_gdocs.md)
  for more than 11 colors. The other 22 colors were already correct.

- [`theme_gdocs()`](https://jrnold.github.io/ggthemes/reference/theme_gdocs.md)
  now matches the text colors Google Sheets uses. Sheets applies a
  graded hierarchy rather than one gray: axis tick labels are black,
  legend labels `#1a1a1a`, and axis titles and the x-axis line
  `#333333`. The chart title (`#757575`) and gridlines (`#cccccc`) are
  unchanged.

- BREAKING CHANGE: `hc_pal("default")` now returns the palette
  Highcharts has used by default since v11.0.0 (`#2caffe`, `#544fc5`,
  `#00e272`, …). It previously returned the palette used before v11
  (`#7cb5ec`, `#434348`, …), which Highcharts replaced in April 2023.
  Plots using
  [`scale_colour_hc()`](https://jrnold.github.io/ggthemes/reference/scale_hc.md)
  or
  [`scale_fill_hc()`](https://jrnold.github.io/ggthemes/reference/scale_hc.md)
  without an explicit `palette` will change appearance. The old palette
  is still available as `hc_pal("classic")`.

- BEHAVIOR CHANGE: two colors in that older palette were wrong, and are
  corrected in `"classic"`. Position 8 was `#8085e8` (a near-duplicate
  of `#8085e9` at position 5, differing by one hex digit) and is now
  `#2b908f`; position 9 was `#8d4653` and is now `#f45b5b`. The old
  values match Highcharts 4.x; every Highcharts release from v5.0.0 to
  v10.x shipped the corrected pair.

- [`hc_pal()`](https://jrnold.github.io/ggthemes/reference/hc_pal.md)
  and
  [`scale_colour_hc()`](https://jrnold.github.io/ggthemes/reference/scale_hc.md)/[`scale_fill_hc()`](https://jrnold.github.io/ggthemes/reference/scale_hc.md)
  gain the palettes bundled with Highcharts 13: `"default_dark"` (the
  dark-mode form of the default, which Highcharts selects via CSS
  `light-dark()`), `"high_contrast_light"` and `"high_contrast_dark"`
  (Highcharts’ own palette, tested for color blindness and tailored to
  3:1 contrast), `"grid_light"`, `"sand_signika"`, `"avocado"` and
  `"sunset"`. Note that `"avocado"` and `"sunset"` have only four
  colors.

- [`hc_pal()`](https://jrnold.github.io/ggthemes/reference/hc_pal.md)
  now reports a `max_n` attribute and warns when asked for more colors
  than the palette holds, matching the other ggthemes palettes.

- [`theme_hc()`](https://jrnold.github.io/ggthemes/reference/theme_hc.md)‘s
  horizontal grid lines are now `#e6e6e6`, matching Highcharts’
  `--highcharts-neutral-color-10`, rather than `#D8D8D8`.

- [`theme_hc()`](https://jrnold.github.io/ggthemes/reference/theme_hc.md)
  gains the `"default_dark"`, `"grid_light"` and `"sand_signika"`
  styles. `"grid_light"` is the one Highcharts theme that draws vertical
  grid lines. The `"high_contrast"`, `"avocado"` and `"sunset"` themes
  are not included as styles: upstream they change nothing but the
  series colors, so they are available through
  [`hc_pal()`](https://jrnold.github.io/ggthemes/reference/hc_pal.md)
  and are meant to be combined with `theme_hc("default")` or
  `theme_hc("default_dark")`.

- BEHAVIOR CHANGE: `theme_hc("darkunica")` drew all text in `#A0A0A3`
  and titles in `#FFFFFF`. Highcharts uses `#E0E0E3` for axis labels,
  titles and axis titles in this theme, so text is now `#E0E0E3`
  throughout. The grid color `#707073` was already correct and is
  unchanged.

- Fix unreadable axis labels in `theme_hc("darkunica")`.
  [`theme_hc()`](https://jrnold.github.io/ggthemes/reference/theme_hc.md)
  is a partial theme, and it never set `axis.text`, so the axis labels
  kept
  [`theme_grey()`](https://ggplot2.tidyverse.org/reference/ggtheme.html)’s
  `"grey30"` and were drawn in dark gray on the near-black background.
  They now use the same color as the rest of the theme’s text.

- Remove `data-raw/theme-data/highcharts.yml`, an unused duplicate of
  `hc.yml` that still held the palettes from before v11.

- [`theme_hc()`](https://jrnold.github.io/ggthemes/reference/theme_hc.md)’s
  examples now pass `style` rather than the deprecated `bgcolor`, and
  the last example uses
  [`scale_colour_hc()`](https://jrnold.github.io/ggthemes/reference/scale_hc.md)
  instead of
  [`scale_fill_hc()`](https://jrnold.github.io/ggthemes/reference/scale_hc.md),
  which had no effect on its color-mapped lines.

- BREAKING CHANGE:
  [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
  and
  [`economist_pal()`](https://jrnold.github.io/ggthemes/reference/economist_pal.md)
  now follow the chart design *The Economist* introduced in 2017 and
  still publishes, replacing the pre-2017 style ggthemes had shipped
  since 2013. Existing plots will change appearance. The new look draws
  a white panel on a pale `#e9edf0` ground with light horizontal
  gridlines, a black x-axis baseline with tick marks *below* it (they
  previously pointed inward), and no y-axis rule or ticks.
  [`economist_pal()`](https://jrnold.github.io/ggthemes/reference/economist_pal.md)
  returns the nine current chart colors (`#006ba2`, `#3ebcd2`,
  `#379a8b`, `#ebb434`, `#b4ba39`, `#9a607f`, `#d1b07c`, `#758d99`,
  `#db444b`) in place of the old blues and greens. Colors and geometry
  are transcribed from *The Economist visual styleguide* v1.2 (4 May
  2017); see `data-raw/reference/economist/`.

- `ggthemes_data$economist` is restructured to match: `main` (the nine
  series colors plus “Econ red”), `scales` (the styleguide’s “equal
  lightness colour scales”, six ordered steps for each of the nine
  hues), `bg`, and `text`. The former `fg` and `bg` entries are gone;
  their values are recorded in a comment in
  `data-raw/theme-data/economist.yml`.

- Add
  [`economist_seq_pal()`](https://jrnold.github.io/ggthemes/reference/economist_seq_pal.md)
  and
  [`economist_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_seq_pal.md),
  plus
  [`scale_colour_economist_c()`](https://jrnold.github.io/ggthemes/reference/scale_economist_seq.md)/[`scale_fill_economist_c()`](https://jrnold.github.io/ggthemes/reference/scale_economist_seq.md)
  for continuous data and
  [`scale_colour_economist_ordinal()`](https://jrnold.github.io/ggthemes/reference/scale_economist_seq.md)/[`scale_fill_economist_ordinal()`](https://jrnold.github.io/ggthemes/reference/scale_economist_seq.md)
  for ordered factors, built from the equal-lightness scales.

- Deprecate
  [`theme_economist_white()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
  ([`lifecycle::deprecate_warn()`](https://lifecycle.r-lib.org/reference/deprecate_soft.html));
  the current design already draws a white panel, so it no longer
  differs from
  [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md),
  to which it now forwards.

- Deprecate the `dkpanel` argument of
  [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
  and the `fill` argument of
  [`economist_pal()`](https://jrnold.github.io/ggthemes/reference/economist_pal.md).
  Both were features of the pre-2017 design and are now ignored.

- Fix:
  [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
  previously looked up a background color named `"ebg"`, which
  `economist.yml` did not define, so `rect` and `strip.background`
  silently received a fill of `NA`. The rewritten theme sets both
  explicitly.

## ggthemes 6.0.0

CRAN release: 2026-08-30

- [`circlefill_shape_pal()`](https://jrnold.github.io/ggthemes/reference/circlefill_shape_pal.md)
  and
  [`scale_shape_circlefill()`](https://jrnold.github.io/ggthemes/reference/scale_shape_circlefill.md),
  soft-deprecated since ggthemes 5.0.0, now always warn on use
  ([`lifecycle::deprecate_warn()`](https://lifecycle.r-lib.org/reference/deprecate_soft.html))
  instead of only when called directly by the user
- BREAKING CHANGE: Bump minimum supported R version to 4.1.0, and use
  the base pipe (`|>`) instead of the magrittr pipe (`%>%`) in
  `data-raw/` and examples, to match the current Tidyverse Style Guide
  (lintr’s `pipe_consistency_linter` is now a default linter requiring
  `|>`, which was failing CI)
- chore: Modernize GitHub Actions workflows: bump `actions/checkout`,
  `actions/upload-artifact`, and the pkgdown deploy action to their
  current pinned versions; add explicit `permissions:` blocks; migrate
  `test-coverage.yaml` from
  [`covr::codecov()`](https://covr.r-lib.org/reference/codecov.html) to
  [`covr::package_coverage()`](https://covr.r-lib.org/reference/package_coverage.html) +
  the official `codecov/codecov-action`
- Fix stale `branch/master` Codecov badge in README (now points at
  `main`)
- Add `"ao"` (Average Absolute Orientation) and `"was"` (Weighted
  Average Absolute Slope) methods to
  [`bank_slopes()`](https://jrnold.github.io/ggthemes/reference/bank_slopes.md),
  following Heer and Agrawala (2006). Also declare `stats` as an
  explicit `Imports` dependency, since
  [`bank_slopes()`](https://jrnold.github.io/ggthemes/reference/bank_slopes.md)
  calls
  [`stats::median()`](https://rdrr.io/r/stats/median.html)/[`stats::uniroot()`](https://rdrr.io/r/stats/uniroot.html)/
  [`stats::weighted.mean()`](https://rdrr.io/r/stats/weighted.mean.html),
  and fix the
  [`bank_slopes()`](https://jrnold.github.io/ggthemes/reference/bank_slopes.md)
  example so each method’s ratio is actually applied via
  [`coord_fixed()`](https://ggplot2.tidyverse.org/reference/coord_fixed.html)
  instead of just computed and discarded
- Add
  [`bank_plot()`](https://jrnold.github.io/ggthemes/reference/bank_plot.md),
  a wrapper around
  [`bank_slopes()`](https://jrnold.github.io/ggthemes/reference/bank_slopes.md)
  that extracts `x`/`y` directly from an already-built `ggplot`
  (respecting stats, position adjustments, groups, and facets) and
  returns the plot with
  [`coord_fixed()`](https://ggplot2.tidyverse.org/reference/coord_fixed.html)
  applied, so banking a plot no longer requires manually reconstructing
  its plotted vectors
- Bugfix: `bank_slopes(method = "ao")` now returns `NaN` (matching the
  other methods) instead of erroring when there is no vertical variation
  (e.g. a flat line) or too few points to compute a slope
- Bugfix:
  [`bank_plot()`](https://jrnold.github.io/ggthemes/reference/bank_plot.md)
  now rejects a non-positive `layer` with the intended `cli_abort()`
  message instead of falling through to a raw subsetting error
- Bugfix: Fix
  [`excel_new_pal()`](https://jrnold.github.io/ggthemes/reference/excel_new_pal.md)
  example so it actually generates output
  ([\#199](https://github.com/jrnold/ggthemes/issues/199))
- Bugfix:
  [`extended_range_breaks_()`](https://jrnold.github.io/ggthemes/reference/extended_range_breaks_.md)
  now respects the `n` argument instead of silently ignoring it
  ([\#139](https://github.com/jrnold/ggthemes/issues/139))
- Add `black` argument to
  [`colorblind_pal()`](https://jrnold.github.io/ggthemes/reference/colorblind.md),
  [`scale_colour_colourblind()`](https://jrnold.github.io/ggthemes/reference/colorblind.md),
  [`scale_color_colorblind()`](https://jrnold.github.io/ggthemes/reference/colorblind.md),
  [`scale_fill_colorblind()`](https://jrnold.github.io/ggthemes/reference/colorblind.md),
  and
  [`scale_fill_colourblind()`](https://jrnold.github.io/ggthemes/reference/colorblind.md);
  set `black = FALSE` to drop black from the colorblind-safe palette
  ([\#178](https://github.com/jrnold/ggthemes/issues/178))
- Add `ink`, `paper`, and `accent` arguments to
  [`theme_foundation()`](https://jrnold.github.io/ggthemes/reference/theme_foundation.md),
  matching ggplot2’s own `theme_gray(ink=, paper=, accent=)`. Branded
  themes
  (e.g. [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md),
  [`theme_excel()`](https://jrnold.github.io/ggthemes/reference/theme_excel.md))
  intentionally replicate a fixed published style and do not expose
  these ([\#183](https://github.com/jrnold/ggthemes/issues/183))
- Bugfix:
  [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)/[`theme_economist_white()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
  and
  [`theme_excel()`](https://jrnold.github.io/ggthemes/reference/theme_excel.md)
  now respect the `base_family` and `base_size` arguments
  ([\#135](https://github.com/jrnold/ggthemes/issues/135))
- Bugfix:
  [`theme_excel_new()`](https://jrnold.github.io/ggthemes/reference/theme_excel_new.md)
  now scales `axis.text`, `strip.text`, `legend.text`, and `plot.title`
  with `base_size`, and no longer blanks out axis titles by default
  ([\#176](https://github.com/jrnold/ggthemes/issues/176))
- Bugfix:
  [`geom_rangeframe()`](https://jrnold.github.io/ggthemes/reference/geom_rangeframe.md)
  no longer silently drops the entire range line for an aesthetic when
  the data contains missing values; `na.rm` now behaves as documented
  ([\#177](https://github.com/jrnold/ggthemes/issues/177))
- Clarify in
  [`geom_rangeframe()`](https://jrnold.github.io/ggthemes/reference/geom_rangeframe.md)
  docs (and add an example) that `sides = "trbl"` already draws
  correctly-positioned frames on panels with a secondary axis, since
  [`ggplot2::sec_axis()`](https://ggplot2.tidyverse.org/reference/sec_axis.html)
  only relabels the existing scale rather than introducing a separate
  data range ([\#179](https://github.com/jrnold/ggthemes/issues/179))
- Add `midpoint` argument to
  [`scale_colour_gradient2_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_colour_gradient2_tableau.md),
  [`scale_fill_gradient2_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_colour_gradient2_tableau.md),
  and
  [`scale_color_gradient2_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_colour_gradient2_tableau.md)
  to control which data value maps to the middle color of the diverging
  palette ([\#136](https://github.com/jrnold/ggthemes/issues/136))
- `cleveland_shape_pal(overlap = FALSE)` and
  [`tableau_shape_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_shape_pal.md)
  now warn with an actionable message when their Unicode-derived pch
  codes are likely to fail to render (non-UTF-8 locale), instead of only
  surfacing a cryptic low-level “conversion failure … in ‘mbcsToSbcs’”
  error at draw time
  ([\#164](https://github.com/jrnold/ggthemes/issues/164))
- chore: Replace base
  [`stop()`](https://rdrr.io/r/base/stop.html)/[`warning()`](https://rdrr.io/r/base/warning.html)
  with
  [`cli::cli_abort()`](https://cli.r-lib.org/reference/cli_abort.html)/
  [`cli::cli_warn()`](https://cli.r-lib.org/reference/cli_abort.html)
  throughout, matching current tidyverse convention (used by
  ggplot2/dplyr). Error/warning text is largely the same information,
  reformatted for clarity; a few tests were updated to match. Add `cli`
  and `rlang` to Imports.
- chore: Use
  [`rlang::check_installed()`](https://rlang.r-lib.org/reference/is_installed.html)
  instead of a manual
  [`requireNamespace()`](https://rdrr.io/r/base/ns-load.html) +
  [`stop()`](https://rdrr.io/r/base/stop.html) check for the `quantreg`
  dependency in
  [`stat_fivenumber()`](https://jrnold.github.io/ggthemes/reference/stat_fivenumber.md)’s
  weighted case, which prompts an interactive install instead of just
  erroring. The genuinely optional `pander`-availability checks in
  [`theme_pander()`](https://jrnold.github.io/ggthemes/reference/theme_pander.md)/[`palette_pander()`](https://jrnold.github.io/ggthemes/reference/palette_pander.md)
  are left as
  [`requireNamespace()`](https://rdrr.io/r/base/ns-load.html), since
  `check_installed()` is for hard requirements.
- Bugfix: Fix 301 error in link
  ([\#196](https://github.com/jrnold/ggthemes/issues/196))

## ggthemes 5.2.0

CRAN release: 2025-11-30

- Renamed
  [`scale_colour_colorblind()`](https://jrnold.github.io/ggthemes/reference/colorblind.md)
  to
  [`scale_colour_colourblind()`](https://jrnold.github.io/ggthemes/reference/colorblind.md)
  ([\#180](https://github.com/jrnold/ggthemes/issues/180)).
- Updated `theme_solarized` to fix `key.background` color.
- Bugfix: Fix documentation cross-links
  ([\#186](https://github.com/jrnold/ggthemes/issues/186))
- Bugfix: Removed usage of deprecated ggplot functions

## ggthemes 5.1.0

CRAN release: 2024-02-09

- Updated `scale_color_gdocs` and `gdocs_pal` to use current colors.
  Palette extended from 10 to 24 colors.
- Updated tests to be compatible with ggplot 3.5.0
  ([\#153](https://github.com/jrnold/ggthemes/issues/153))
- Removed `legend.title.align` and `legend.text.align` from themes.
  ([\#153](https://github.com/jrnold/ggthemes/issues/153))

## ggthemes 5.0.0

CRAN release: 2023-11-21

- Deprecate `circlefill_shape_pal` and `scale_shape_circlefill`
- Bugfix: Fix failing CRAN tests. Shape scales and palettes could fail
  if glyphs unavailable in graphics devices.
- Bugfix: Add alias to `ggthemes-package`
- Add `quantreg` to suggested packages

## ggthemes 4.2.3

- Fixing URLs for CRAN submission again.

## ggthemes 4.2.2

- Fixing URLs for CRAN submission.

## ggthemes 4.2.1

- Conditionally use the vdiffr package in tests so it complies with
  suggested package policy
  ([\#124](https://github.com/jrnold/ggthemes/issues/124))
- Fix error in `expect_equal` functions
  ([\#123](https://github.com/jrnold/ggthemes/issues/123))
- Fix errors in `geom_tufteboxplot` and `stat_fivenumber` due to missing
  imported objects from ggplot2
  ([\#117](https://github.com/jrnold/ggthemes/issues/117),
  [\#121](https://github.com/jrnold/ggthemes/issues/121))
- Fix text labels in top axis in `theme_economist`
  ([\#115](https://github.com/jrnold/ggthemes/issues/115))
- Update documentation on `geom_rangeframe`; it should be used with
  `coord_cartesian(clip="off")`.
  ([\#120](https://github.com/jrnold/ggthemes/issues/120))

## ggthemes 4.2.0

CRAN release: 2019-05-13

- Add
  [`theme_clean()`](https://jrnold.github.io/ggthemes/reference/theme_clean.md)
  (Thanks [@konradzdeb](https://github.com/konradzdeb),
  [\#105](https://github.com/jrnold/ggthemes/issues/105))
- Add `direction` argument to
  [`scale_color_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_color_tableau.md)
  and
  [`scale_fill_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_color_tableau.md)
  (Thanks [@vadimus202](https://github.com/vadimus202),
  [\#112](https://github.com/jrnold/ggthemes/issues/112))

## ggthemes 4.1.1

CRAN release: 2019-04-09

- Fix bugs in `geom_rangeframe` and `geom_tufteboxplot` caused by
  failing to import `alpha`. (Thanks
  [@flying-sheep](https://github.com/flying-sheep),
  [\#110](https://github.com/jrnold/ggthemes/issues/110))

## ggthemes 4.1.0

CRAN release: 2019-02-19

- Add `type` argument to `scale_color_tableau` so that sequential and
  diverging palettes can be used in discrete scales. (Thanks
  [@onesandzeroes](https://github.com/onesandzeroes),
  [\#108](https://github.com/jrnold/ggthemes/issues/108))
- Fix colors in “Purple” and “Blue-Teal” palettes in
  [`tableau_color_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_color_pal.md).
  (Thanks [@leonawicz](https://github.com/leonawicz),
  [\#109](https://github.com/jrnold/ggthemes/issues/109))

## ggthemes 4.0.1

CRAN release: 2018-08-24

- Fix bugs in
  [`tableau_color_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_color_pal.md).
  Wrong colors in “Tableau 20” theme (Thanks
  [@friskin](https://github.com/friskin),
  [\#95](https://github.com/jrnold/ggthemes/issues/95)), and incorrect
  order of classic color palettes (Thanks
  [@luca-scr](https://github.com/luca-scr),
  [\#96](https://github.com/jrnold/ggthemes/issues/96)).
- Fix fatal bug in
  [`theme_solarized()`](https://jrnold.github.io/ggthemes/reference/theme_solarized.md)
  and
  [`solarized_rebase()`](https://jrnold.github.io/ggthemes/reference/solarized_rebase.md).
  (Thanks [@mdodrill-usgs](https://github.com/mdodrill-usgs),
  [\#97](https://github.com/jrnold/ggthemes/issues/97))

## ggthemes 4.0.0

CRAN release: 2018-07-19

- Added palettes and based on current versions of Excel:
  `excel_pal_new()`,
  [`scale_colour_excel_new()`](https://jrnold.github.io/ggthemes/reference/scale_excel_new.md),
  and
  [`scale_fill_excel_new()`](https://jrnold.github.io/ggthemes/reference/scale_excel_new.md).
  Excel ’97 based scales keep the same names.

- Added
  [`theme_excel_new()`](https://jrnold.github.io/ggthemes/reference/theme_excel_new.md)
  which is based on the chart defaults of current versions of Excel.

- Added Tableau 10 palettes and renamed old palettes in
  [`tableau_color_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_color_pal.md),
  [`scale_color_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_color_tableau.md),
  [`scale_fill_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_color_tableau.md),
  and others. The continuous sequential and diverging palettes are
  improved by including more intermediate steps.

- Updated
  [`theme_gdocs()`](https://jrnold.github.io/ggthemes/reference/theme_gdocs.md)
  to current look.

- Updated
  [`scale_color_gdocs()`](https://jrnold.github.io/ggthemes/reference/scale_gdocs.md)
  and `fill_color_gdocs()` to current color.

- Added `scale_shapes_few()` and
  [`few_shape_pal()`](https://jrnold.github.io/ggthemes/reference/few_shape_pal.md)
  with a shape scale and palette from Stephen Few’s “Show Me the
  Numbers”.

- Removed `stata` argument from `scale_*_economist()` and
  [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md).

- Changed the format of the `ggthemes_data` object.

- Changed behavior of
  [`few_pal()`](https://jrnold.github.io/ggthemes/reference/few_pal.md).
  If `n = 1`, use gray. If `n > 1` use non-gray colors.

- Changed `tremmel_shape_scale()` to use `alt = TRUE` by default

- Deprecated `tremmel_shape_scale()` argument `n3alt`. Use the `alt`
  argument instead.

- Added a pkgdown site.

- Removed vignette. Move all examples to man pages.

- Bugfix: Fix
  [`theme_few()`](https://jrnold.github.io/ggthemes/reference/theme_few.md)
  ([\#91](https://github.com/jrnold/ggthemes/issues/91))

- Bugfix: Update themes to be consistent with `ggplot>=3.2.0`

## ggthemes 3.5.0

CRAN release: 2018-05-07

- Bugfix: Fix RGB colors in
  [`scale_color_few()`](https://jrnold.github.io/ggthemes/reference/scale_few.md),
  [`scale_fill_few()`](https://jrnold.github.io/ggthemes/reference/scale_few.md),
  and
  [`few_pal()`](https://jrnold.github.io/ggthemes/reference/few_pal.md)
  ([\#89](https://github.com/jrnold/ggthemes/issues/89),
  [@bpbraun](https://github.com/bpbraun))

- Update documentation to include mentions of the maximum number of
  values that discrete scales support
  ([\#85](https://github.com/jrnold/ggthemes/issues/85))

## ggthemes 3.4.2

CRAN release: 2018-04-03

- Bugfix: Fix example code in
  [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md).
  Thanks [@carlganz](https://github.com/carlganz)
  [\#81](https://github.com/jrnold/ggthemes/issues/81).
- Remove suggests dependencies: `reshape2`, `plyr`, `tidyverse`

## ggthemes 3.4.1

- Bugfix: Resolve duplicate palette names in
  [`canva_palettes()`](https://jrnold.github.io/ggthemes/reference/canva_palettes.md).
  Thanks [@Eluvias](https://github.com/Eluvias)
  ([\#78](https://github.com/jrnold/ggthemes/issues/78))

## ggthemes 3.4.0

CRAN release: 2017-02-19

- Add color palettes from canva.com:
  [`canva_palettes()`](https://jrnold.github.io/ggthemes/reference/canva_palettes.md),
  [`canva_pal()`](https://jrnold.github.io/ggthemes/reference/canva_pal.md),
  [`scale_colour_canva()`](https://jrnold.github.io/ggthemes/reference/scale_colour_canva.md).

- Use `NEWS.md` instead of `NEWS`

- Update Economist examples to put y-axis on the right side.

## ggthemes 3.3.0

CRAN release: 2016-11-24

- Update themes to changes in ggplot 2.1.0.9000. Thanks
  [@juliasilge](https://github.com/juliasilge)
  ([\#71](https://github.com/jrnold/ggthemes/issues/71))

- `tufte_boxplot()` uses `position="dodge"` by default. Thanks
  [@jgellar](https://github.com/jgellar)
  ([\#68](https://github.com/jrnold/ggthemes/issues/68))

- Bugfix: Fix errors in
  [`geom_rangeframe()`](https://jrnold.github.io/ggthemes/reference/geom_rangeframe.md)
  in new version of ggplot2. Thanks
  [@coulmont](https://github.com/coulmont)
  ([\#70](https://github.com/jrnold/ggthemes/issues/70))

## ggthemes 3.2.0

CRAN release: 2016-07-11

- Bugfix: In function
  [`bank_slopes()`](https://jrnold.github.io/ggthemes/reference/bank_slopes.md),
  remove methods `ao`, `gor`, and `lor`. These methods were not
  producing reliable results, and should not produce results much
  different than `ms` or `as`. If used, they will produce a warning, and
  `ms` will be used instead.
  ([\#68](https://github.com/jrnold/ggthemes/issues/68))

## ggthemes 3.1.0

- Add
  [`ptol_pal()`](https://jrnold.github.io/ggthemes/reference/ptol_pal.md),
  [`scale_colour_ptol()`](https://jrnold.github.io/ggthemes/reference/scale_ptol.md),
  and `scale_file_ptol()` based on Paul Tol’s qualitative color
  palettes. Thanks [@jmlondon](https://github.com/jmlondon).
  ([\#65](https://github.com/jrnold/ggthemes/issues/65))

## ggthemes 3.0.4

- Fix panel.grid.major.y colors for
  [`theme_hc()`](https://jrnold.github.io/ggthemes/reference/theme_hc.md).
  Thanks [@flying-sheep](https://github.com/flying-sheep)!
  ([\#64](https://github.com/jrnold/ggthemes/issues/64))

## ggthemes 3.0.3

CRAN release: 2016-04-09

- Bugfix: remove `lintr` tests that broke with new `testthat`.

## ggthemes 3.0.2

CRAN release: 2016-02-26

- Bugfix: export
  [`ggthemes_data()`](https://jrnold.github.io/ggthemes/reference/ggthemes_data.md)

## ggthemes 3.0.1

CRAN release: 2016-01-10

- Bugfix: Remove border around legends in
  [`theme_gdocs()`](https://jrnold.github.io/ggthemes/reference/theme_gdocs.md).
  Thanks SandyMuspratt! Pull request
  [\#53](https://github.com/jrnold/ggthemes/issues/53).

- Bugfix: Remove border around legends in
  [`theme_calc()`](https://jrnold.github.io/ggthemes/reference/theme_calc.md).

- Bugfix: Add color and fill values to
  [`theme_foundation()`](https://jrnold.github.io/ggthemes/reference/theme_foundation.md).
  This restores its behavior to version 2.2.1. Fixes Issue
  [\#56](https://github.com/jrnold/ggthemes/issues/56).

## ggthemes 3.0.0

CRAN release: 2015-12-20

- For
  [`geom_tufteboxplot()`](https://jrnold.github.io/ggthemes/reference/geom_tufteboxplot.md)
  and `GeomTufteboxplot`, option `median.type` supports only `line` and
  `point` options. Added option `whisker.type` which allows for whiskers
  to be specified by lines or points.

- Changed default stat for
  [`geom_tufteboxplot()`](https://jrnold.github.io/ggthemes/reference/geom_tufteboxplot.md)
  to
  [`stat_fivenumber()`](https://jrnold.github.io/ggthemes/reference/stat_fivenumber.md).

- Added
  [`theme_base()`](https://jrnold.github.io/ggthemes/reference/theme_base.md)
  and
  [`theme_par()`](https://jrnold.github.io/ggthemes/reference/theme_par.md)

- Removed `scale_(x|y)_tufte()`. See issue
  [\#49](https://github.com/jrnold/ggthemes/issues/49)

- [`theme_foundation()`](https://jrnold.github.io/ggthemes/reference/theme_foundation.md)
  rewritten. Removed `use_sizes` argument.

- Import rather than depend on `ggplot2`

- Update geoms, scales, and themes to ggplot \>= 2.0.0

## ggthemes 2.2.1

CRAN release: 2015-07-01

- bugfix: fix R CMD check notes due to change in how it handles non-base
  default packages:
  <https://developer.r-project.org/blosxom.cgi/R-devel/2015/06/29>

- bugfix: fix bad URLs

## ggthemes 2.2.0

- Added
  [`theme_map()`](https://jrnold.github.io/ggthemes/reference/theme_map.md)
  from [@hrbrmstr](https://github.com/hrbrmstr)

## ggthemes 2.1.1

- bugfix: use title case in package title; refer to ggplot2 in title
- bugfix: fix non-escaped URLs in colorblind.R
- bugfix: fix broken URL in few.R
- bugfix: remove non-ascii characters in shapes.R
- bugfix: use
  [`requireNamespace()`](https://rdrr.io/r/base/ns-load.html) instead of
  [`require()`](https://rdrr.io/r/base/library.html)

## ggthemes 2.1.0

CRAN release: 2014-12-18

- New theme and scale based on Highcharts JS: `scale_*_hc()`,
  [`theme_hc()`](https://jrnold.github.io/ggthemes/reference/theme_hc.md).
  Thanks jbkunst!

## ggthemes 2.0.0

- New options for
  [`geom_tufteboxplot()`](https://jrnold.github.io/ggthemes/reference/geom_tufteboxplot.md).
  `median.type` takes values “point”, “box”, or “line”. Option `usebox`
  is no longer supported, and equivalent to `median.type="box"`. Thanks
  weitzner! Issue [\#13](https://github.com/jrnold/ggthemes/issues/13),
  PR [\#19](https://github.com/jrnold/ggthemes/issues/19).

- All theme functions have `base_size` and `base_family` as first two
  arguments. This affects
  [`theme_economist_white()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md),
  [`theme_excel()`](https://jrnold.github.io/ggthemes/reference/theme_excel.md),
  [`theme_pander()`](https://jrnold.github.io/ggthemes/reference/theme_pander.md),
  [`theme_solid()`](https://jrnold.github.io/ggthemes/reference/theme_solid.md),
  and
  [`theme_tufte()`](https://jrnold.github.io/ggthemes/reference/theme_tufte.md).
  Thanks ptoche! Issue
  [\#25](https://github.com/jrnold/ggthemes/issues/25).

- [`theme_pander()`](https://jrnold.github.io/ggthemes/reference/theme_pander.md):
  Options `ff` and `fs` are deprecated; use `base_family` and
  `base_size` options instead, respectively.

## ggthemes 1.9.0

- added vignette

- added themes / scales based on factory defaults of pander package:
  `pander_palette()`,
  [`scale_color_pander()`](https://jrnold.github.io/ggthemes/reference/scale_pander.md),
  [`scale_fill_pander()`](https://jrnold.github.io/ggthemes/reference/scale_pander.md),
  [`theme_pander()`](https://jrnold.github.io/ggthemes/reference/theme_pander.md).
  Thanks daroczig.

- added additional fill and gradient color scales:
  [`scale_fill_fivethirtyeight()`](https://jrnold.github.io/ggthemes/reference/scale_fivethirtyeight.md),
  [`scale_colour_gradient_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_colour_gradient_tableau.md),
  [`scale_fill_gradient_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_colour_gradient_tableau.md),
  [`scale_fill_continuous_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_colour_gradient_tableau.md),
  [`scale_colour_gradient2_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_colour_gradient2_tableau.md),
  [`scale_fill_gradient2_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_colour_gradient2_tableau.md).
  Thanks bowerth.

## ggthemes 1.8.0

- added themes and color scale from fivethirtyeight.com:
  [`theme_fivethirtyeight()`](https://jrnold.github.io/ggthemes/reference/theme_fivethirtyeight.md),
  [`fivethirtyeight_pal()`](https://jrnold.github.io/ggthemes/reference/fivethirtyeight_pal.md),
  [`scale_color_fivethirtyeight()`](https://jrnold.github.io/ggthemes/reference/scale_fivethirtyeight.md)

## ggthemes 1.7.0

CRAN release: 2014-04-22

- added a new breaks algorithm: `scales_extended_range_breaks()`,
  [`extended_range_breaks()`](https://jrnold.github.io/ggthemes/reference/range_breaks.md)
- added scales which implement the breaks algorithm: `scale_x_tufte()`,
  `scale_y_tufte()`
- added new label format:
  [`smart_digits()`](https://jrnold.github.io/ggthemes/reference/smart_digits.md),
  [`smart_digits_format()`](https://jrnold.github.io/ggthemes/reference/smart_digits.md)

## ggthemes 1.6.1

- fix bug in
  [`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md)
  (issue [\#17](https://github.com/jrnold/ggthemes/issues/17))

## ggthemes 1.6.0

CRAN release: 2013-12-14

- added
  [`theme_solid()`](https://jrnold.github.io/ggthemes/reference/theme_solid.md)

## ggthemes 1.5.1

CRAN release: 2013-10-20

- fix failures in R CMD check

## ggthemes 1.5.0

- added alternative Solarized theme:
  [`theme_solarized_2()`](https://jrnold.github.io/ggthemes/reference/theme_solarized.md)
- [`theme_solarized()`](https://jrnold.github.io/ggthemes/reference/theme_solarized.md):
  adjusted the colors
- added LibreOffice Calc themes and palettes:
  [`theme_calc()`](https://jrnold.github.io/ggthemes/reference/theme_calc.md),
  [`calc_pal()`](https://jrnold.github.io/ggthemes/reference/calc_pal.md),
  [`scale_fill_calc()`](https://jrnold.github.io/ggthemes/reference/scale_calc.md),
  [`scale_colour_calc()`](https://jrnold.github.io/ggthemes/reference/scale_calc.md),
  [`calc_shape_pal()`](https://jrnold.github.io/ggthemes/reference/calc_shape_pal.md),
  [`scale_shape_calc()`](https://jrnold.github.io/ggthemes/reference/scale_shape_calc.md)
- added Google Docs themes and palettes:
  [`theme_gdocs()`](https://jrnold.github.io/ggthemes/reference/theme_gdocs.md),
  [`gdocs_pal()`](https://jrnold.github.io/ggthemes/reference/gdocs_pal.md),
  [`scale_fill_gdocs()`](https://jrnold.github.io/ggthemes/reference/scale_gdocs.md),
  [`scale_colour_gdocs()`](https://jrnold.github.io/ggthemes/reference/scale_gdocs.md)
- fixed some examples

## ggthemes 1.4.0

- fix bug in default palettes of
  [`scale_colour_excel()`](https://jrnold.github.io/ggthemes/reference/scale_excel.md)
  and
  [`scale_fill_excel()`](https://jrnold.github.io/ggthemes/reference/scale_excel.md).

## ggthemes 1.3.4

- added Tableau sequential color palettes:
  [`tableau_seq_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_gradient_pal.md),
  [`scale_colour_gradient_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_colour_gradient_tableau.md),
  [`scale_fill_gradient_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_colour_gradient_tableau.md).
- added Tableau diverging color palettes:
  [`tableau_div_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_gradient_pal.md),
  [`scale_colour_gradient2_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_colour_gradient2_tableau.md),
  [`scale_fill_gradient2_tableau()`](https://jrnold.github.io/ggthemes/reference/scale_colour_gradient2_tableau.md).
- [`tableau_colour_pal()`](https://jrnold.github.io/ggthemes/reference/tableau_color_pal.md):
  added palette “cyclical

## ggthemes 1.3.3

CRAN release: 2013-03-25

- fix issue [\#11](https://github.com/jrnold/ggthemes/issues/11): error
  with fonts and
  [`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md)
  in Windows

## ggthemes 1.3.1

CRAN release: 2012-12-22

- [`bank_slopes()`](https://jrnold.github.io/ggthemes/reference/bank_slopes.md)
  returns y/x aspect ratio to be compatible with
  [`coord_fixed()`](https://ggplot2.tidyverse.org/reference/coord_fixed.html)
- improved documentation

## ggthemes 1.3.0

- renamed `theme_excel2003()` to
  [`theme_excel()`](https://jrnold.github.io/ggthemes/reference/theme_excel.md)
- replace `scale_fill_excel2003()` and `scale_fill_excel10()` with
  [`scale_fill_excel()`](https://jrnold.github.io/ggthemes/reference/scale_excel.md)
- replaced `scale_colour_excel2003()` and `scale_colour_excel10()` with
  [`scale_colour_excel()`](https://jrnold.github.io/ggthemes/reference/scale_excel.md)
- replaced `excel2003_pal()` and `excel10_pal()` with
  [`excel_pal()`](https://jrnold.github.io/ggthemes/reference/excel_pal.md)
- renamed
  [`theme_base()`](https://jrnold.github.io/ggthemes/reference/theme_base.md)
  to
  [`theme_foundation()`](https://jrnold.github.io/ggthemes/reference/theme_foundation.md)

## ggthemes 1.2.0

- added colorblind scales:
  [`colorblind_pal()`](https://jrnold.github.io/ggthemes/reference/colorblind.md),
  `scale_*_colorblind()`.

## ggthemes 1.1.0

- added Wall Street Journal themes, palettes, scales:
  [`theme_wsj()`](https://jrnold.github.io/ggthemes/reference/theme_wsj.md),
  [`wsj_pal()`](https://jrnold.github.io/ggthemes/reference/wsj_pal.md),
  [`scale_colour_wsj()`](https://jrnold.github.io/ggthemes/reference/scale_wsj.md),
  and
  [`scale_fill_wsj()`](https://jrnold.github.io/ggthemes/reference/scale_wsj.md).
- added function
  [`bank_slopes()`](https://jrnold.github.io/ggthemes/reference/bank_slopes.md)
  : methods for determining the optimal slope ratio.
- added `theme-foundation()`: a theme designed to be easy to extend into
  new themes.
- added NEWS file
