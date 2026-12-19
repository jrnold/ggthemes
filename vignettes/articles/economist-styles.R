# Shared code of "The Economist's charts, 2001 to 2024" (economist-styles.Rmd): the colours of the three styles, a
# layout that sets one chart per style side by side, and the article's example charts. Each example is its data
# (`ex_*`) and a function, `draw_*(style)`, that draws it in one of the three styles and returns the finished chart
# as a grob, so the style guides can reuse them. Nothing here is exported.

library(ggthemes)
library(ggplot2)
library(grid)

# The aesthetics of some layers are columns of their data.
.data <- rlang::.data

# ---- Sizes and layout ------------------------------------------------------------------------------------------------

# The axis-label size of a one-column chart (160pt across) in each style. `theme_economist()` scales everything from
# it, and 6.5pt is what the classic print charts used at that width; 7pt is the 2017 guide's.
classic_size <- 6.5
size_2017 <- 7
size_2024 <- 7

# The headings over each chart of a row, in points.
heading_pt <- 16

# Draw finished charts side by side, `ncol` to a row, each under its name. `charts` is a named list of grobs.
draw_eras <- function(charts, ncol = length(charts)) {
  nrow <- ceiling(length(charts) / ncol)
  heights <- rep(unit.c(unit(heading_pt, "pt"), unit(1, "null")), nrow)
  grid.newpage()
  pushViewport(viewport(layout = grid.layout(2 * nrow, ncol, heights = heights)))
  for (i in seq_along(charts)) {
    row <- (i - 1) %/% ncol
    col <- (i - 1) %% ncol + 1
    pushViewport(viewport(layout.pos.row = 2 * row + 1, layout.pos.col = col))
    grid.text(
      names(charts)[[i]],
      x = unit(2, "pt"),
      hjust = 0,
      gp = gpar(fontface = "bold", fontsize = 9, col = "#404040")
    )
    popViewport()
    pushViewport(viewport(layout.pos.row = 2 * row + 2, layout.pos.col = col))
    grid.draw(charts[[i]])
    popViewport()
  }
  popViewport()
  invisible(charts)
}

# One example in each of `styles`, named for the headings of `draw_eras()`.
style_names <- c(classic = "Classic", `2017` = "2017", `2024` = "2024")
eras <- function(draw, styles = c("classic", "2017", "2024")) {
  stats::setNames(lapply(styles, draw), style_names[styles])
}

# Chunk options: `econ_size` names one of the 2017 guide's chart sizes and `econ_height` its height in points, the
# size of each chart; `econ_n` is the number of charts in the figure and `econ_ncol` how many go in a row.
knitr::opts_chunk$set(econ_size = "one_column", econ_n = 3, econ_ncol = NULL)
knitr::opts_hooks$set(econ_size = function(options) {
  if (is.null(options$econ_height)) {
    return(options)
  }
  size <- economist_2017_size(options$econ_size, options$econ_height)
  ncol <- options$econ_ncol %||% options$econ_n
  nrow <- ceiling(options$econ_n / ncol)
  options$fig.width <- size[["width"]] * ncol
  options$fig.height <- (size[["height"]] + heading_pt / 72) * nrow
  options$out.width <- paste0(round(options$fig.width * 96), "px")
  options
})

# ggplot2 draws `linewidth` in mm as `lwd = linewidth * .pt`, and grid draws a `lwd` of 1 at 0.75pt.
lw <- function(pt) pt / (.pt * 0.75)
# A text size in points, for `geom_text()`.
pt <- function(x) x / .pt

# ---- Colours ---------------------------------------------------------------------------------------------------------

# Classic: the series colours and the grounds, by name. Some names repeat in the series table; the first is the one
# `economist_pal()` uses.
fg <- ggthemes_data$economist$fg
fg <- stats::setNames(fg$value, fg$name)[!duplicated(fg$name)]
bg <- ggthemes_data$economist$bg
bg <- stats::setNames(bg$value, bg$name)
econ_red <- bg[["economist red"]]

# 2017: the guide's swatches by name, and its colour orders by chart type.
print_17 <- ggthemes_data$economist_2017$print
web_17 <- ggthemes_data$economist_2017$web
swatch <- function(name) print_17$swatches$value[match(name, print_17$swatches$name)]
pal_bar <- economist_2017_pal("print", type = "bar_side")
pal_stack <- economist_2017_pal("print", type = "stacked")
pal_line <- economist_2017_pal("print", type = "line_side")
pal_dot <- economist_2017_pal("print", type = "dot")
pal_pie <- economist_2017_pal("print", type = "pie")
ink_17 <- theme_economist_2017("print", base_size = size_2017)$text$colour

# 2024: the six qualitative colours of print by name, the brighter red of a lone series and the deeper red of
# emphasis.
e24 <- ggthemes_data$economist_2024
p24 <- stats::setNames(
  economist_2024_pal("print")(6),
  c("red", "salmon", "blue", "light blue", "dark gray", "light gray")
)
single_24 <- e24$print$single
accent_24 <- e24$print$accent
ink_24 <- e24$print$text
note_24 <- e24$print$source
ground_24 <- e24$print$bg$value[1]

# ---- Shared pieces of each style -------------------------------------------------------------------------------------

# Classic charts tick the years on minor breaks as long as the labelled ones, and cut years after the first to two
# digits.
classic_years <- economist_2017_year_format()
classic_no_ticks <- function() theme(axis.ticks = element_blank())
classic_no_axis_line <- function() theme(axis.line.x = element_blank())
# A note under the time axis is set in italics, a little below the axis labels.
classic_x_title <- function() {
  theme(axis.title.x = element_text(face = "italic", margin = margin(t = classic_size * 0.4, unit = "pt")))
}
# Category labels in bold, for a highlighted bar.
bold_label <- function(which) {
  function(x) as.expression(lapply(x, function(l) if (l %in% which) bquote(bold(.(l))) else l))
}
# The title of a value axis, set horizontally above its end of the panel: italic on classic charts, plain in 2024.
# The plot needs `coord_cartesian(clip = "off")` and room under the subtitle.
axis_title_above <- function(label, size, side = c("right", "left"), face = "plain", colour = "black", family = "") {
  side <- match.arg(side)
  annotation_custom(
    textGrob(
      label,
      x = unit(if (side == "right") 1 else 0, "npc"),
      y = unit(1, "npc") + unit(1.5 * size, "pt"),
      just = c(side, "bottom"),
      gp = gpar(fontsize = size, fontface = face, col = colour, fontfamily = family, lineheight = 0.95)
    )
  )
}

# Text drawn on the 2024 charts is set in the theme's typeface, as the 2024 guide sets it.
font_24 <- economist_2017_font()
e24_theme <- function(...) theme_economist_2024("print", base_size = size_2024, ...)
e24_value_axis <- function(...) scale_y_continuous(guide = guide_axis_economist_2017(), position = "right", ...)
# Rules at zero are as heavy as the 2024 baseline.
e24_rule <- 0.1 * size_2024 / .pt

# ---- Where Tokyo leads: two lines ------------------------------------------------------------------------------------

# Ten-year government-bond yields, monthly, in years since the start: the 2017 guide's anatomy chart (p.6).
ex_yields <- local({
  x <- c(1, seq(1.25, 13.5, by = 0.25), 13.7)
  list(
    data = data.frame(
      year = rep(x, 2),
      # fmt: skip
      yield = c(
        4.7, 5.0, 5.2, 5.1, 5.6, 6.6, 6.7, 7.9, 6.8, 6.5, 6.7, 6.2, 5.7, 5.5, 5.4, 4.9, 4.6, 4.2, 4.5, 4.0, 3.4, 3.9,
        4.1, 4.5, 4.5, 3.9, 3.0, 3.0, 2.9, 3.2, 3.2, 2.9, 2.5, 2.5, 2.6, 2.1, 1.9, 1.8, 1.6, 1.1, 1.5, 1.8, 1.6, 1.8,
        1.8, 1.8, 1.7, 1.9, 1.6, 1.2, 1.2, 1.25, 4.7, 5.2, 5.8, 5.9, 6.3, 6.2, 6.2, 5.8, 5.4, 5.0, 5.3, 4.7, 4.9,
        5.2, 4.8, 4.0, 4.0, 3.8, 3.6, 4.3, 4.2, 4.2, 4.6, 4.1, 4.2, 4.4, 4.1, 4.3, 4.4, 4.8, 5.1, 4.7, 4.6, 4.6, 5.0,
        4.5, 4.0, 3.6, 4.0, 3.7, 2.7, 2.8, 3.6, 3.4, 3.6, 3.7, 3.2, 2.6, 3.1, 3.4, 3.0, 2.3
      ),
      period = rep(c("January 1989 (Japan)", "January 1999 (US)"), each = length(x))
    ),
    labels = labs(
      title = "Where Tokyo leads",
      subtitle = "Ten-year government-bond yields, %",
      caption = "Source: Thomson Reuters",
      x = "Years since start",
      y = NULL
    )
  )
})

draw_yields <- function(style = c("classic", "2017", "2024")) {
  style <- match.arg(style)
  base <- ggplot(ex_yields$data, aes(.data$year, .data$yield, colour = .data$period)) + ex_yields$labels
  # Only the 2017 guide's own example labels every thirteenth year; the later styles follow it.
  year_axis <- scale_x_continuous(
    limits = c(1, 13.7),
    breaks = 1:13,
    labels = ifelse(1:13 %in% c(1, 5, 10, 13), 1:13, ""),
    expand = c(0, 0)
  )
  switch(
    style,
    classic = {
      p <- base +
        geom_line(linewidth = 0.8) +
        # Two lines are named beside them, not by a key.
        annotate(
          "text",
          x = c(5.3, 7.8),
          y = c(1.9, 7.3),
          vjust = c(0.5, 1),
          hjust = 0,
          label = c("Japan, from\nJanuary 1989", "United States,\nfrom January 1999"),
          size = pt(classic_size),
          lineheight = 0.9
        ) +
        scale_colour_manual(values = economist_pal()(2), guide = "none") +
        scale_x_continuous(limits = c(1, 13.7), breaks = c(1, 5, 10, 13), expand = c(0, 0)) +
        scale_y_continuous(limits = c(0, 8), breaks = seq(0, 8, 2), expand = c(0, 0), position = "right") +
        theme_economist(base_size = classic_size) +
        classic_x_title()
      economist_chart(p)
    },
    `2017` = {
      p <- base +
        geom_line(linewidth = 0.8) +
        scale_y_continuous(
          guide = guide_axis_economist_2017(),
          position = "right",
          limits = c(0, 8),
          breaks = seq(0, 8, 2),
          expand = c(0, 0)
        ) +
        year_axis +
        scale_colour_economist_2017("print", type = "line_side") +
        labs(colour = "Period beginning:") +
        # The substitute font is wider than Econ Sans, so the keys take two rows.
        guides(colour = guide_legend(nrow = 2)) +
        theme_economist_2017("print", base_size = size_2017)
      economist_2017_chart(p, media = "print")
    },
    `2024` = {
      p <- base +
        geom_line(linewidth = lw(1.5)) +
        e24_value_axis(limits = c(0, 8), breaks = seq(0, 8, 2), expand = c(0, 0)) +
        year_axis +
        scale_colour_economist_2024("print") +
        labs(colour = "Period beginning:") +
        e24_theme()
      economist_2024_chart(p, "print")
    }
  )
}

# ---- Salud: one series of bars, one highlighted ----------------------------------------------------------------------

ex_salud <- list(
  data = data.frame(
    country = factor(
      c("Sweden", "Denmark", "Britain", "Portugal", "Luxembourg", "France", "Austria", "Spain", "Germany"),
      levels = c("Sweden", "Denmark", "Britain", "Portugal", "Luxembourg", "France", "Austria", "Spain", "Germany")
    ),
    visits = c(2.9, 4.6, 5.0, 5.7, 6.3, 6.9, 6.9, 7.5, 8.2)
  ),
  highlight = "Spain",
  labels = labs(
    title = "Salud",
    subtitle = "Doctors’ consultations per person\nSelected countries, 2009",
    caption = "Source: OECD",
    x = NULL,
    y = NULL
  )
)

draw_salud <- function(style = c("classic", "2017", "2024")) {
  style <- match.arg(style)
  d <- ex_salud$data
  d$highlight <- d$country == ex_salud$highlight
  base <- ggplot(d, aes(.data$country, .data$visits)) +
    ex_salud$labels +
    coord_flip() +
    scale_x_discrete(labels = bold_label(ex_salud$highlight))
  switch(
    style,
    # Classic bar charts never recolour a bar: the highlight is the bold label alone.
    classic = {
      p <- base +
        geom_col(fill = economist_pal()(1), width = 0.6) +
        geom_hline(yintercept = 0, colour = "black", linewidth = lw(0.5)) +
        scale_y_continuous(position = "right", limits = c(0, 8.4), breaks = seq(0, 8, 2), expand = expansion(0)) +
        theme_economist(base_size = classic_size, horizontal = FALSE) +
        classic_no_ticks() +
        classic_no_axis_line()
      economist_chart(p)
    },
    `2017` = {
      p <- base +
        geom_col(aes(fill = .data$highlight), width = 0.6, show.legend = FALSE) +
        geom_hline(yintercept = 0, colour = print_17$baseline, linewidth = 0.3) +
        scale_y_continuous(
          guide = guide_axis_economist_2017(),
          position = "right",
          expand = expansion(mult = c(0, 0.02))
        ) +
        scale_fill_manual(values = c(`FALSE` = pal_bar(1), `TRUE` = pal_bar(2)[2])) +
        theme_economist_2017("print", horizontal = FALSE, base_size = size_2017)
      economist_2017_chart(p, media = "print")
    },
    `2024` = {
      p <- base +
        geom_col(aes(fill = .data$highlight), width = 0.7, show.legend = FALSE) +
        geom_hline(yintercept = 0, colour = ink_24, linewidth = e24_rule) +
        e24_value_axis(limits = c(0, 8.4), breaks = seq(0, 8, 2), expand = expansion(0)) +
        scale_fill_manual(values = c(`FALSE` = p24[["salmon"]], `TRUE` = accent_24)) +
        e24_theme(horizontal = FALSE) +
        theme(axis.ticks.y = element_blank(), axis.line.y = element_blank(), axis.text.y.right = element_blank())
      economist_2024_chart(p, "print")
    }
  )
}

# ---- The Fed says no to nuptials: stacked bars -----------------------------------------------------------------------

ex_carriers <- local({
  d <- data.frame(
    band = rep(c("All mobiles", "Smartphones"), each = 5),
    carrier = rep(c("AT&T", "T-Mobile", "Sprint Nextel", "Verizon", "Other"), 2),
    # The 2017 guide draws its segments at widths that disagree with the values it prints; here each segment is as
    # long as its value. The guide's smartphone shares sum to 105.1, so that bar runs a little longer.
    share = c(30.4, 10.0, 31.4, 11.1, 16.8, 44.1, 9.6, 30.5, 12.9, 8.0)
  )
  d$carrier <- factor(d$carrier, levels = unique(d$carrier))
  d$band <- factor(d$band, levels = c("Smartphones", "All mobiles"))
  list(
    data = d,
    bands = data.frame(band = levels(d$band), row = 1:2),
    labels = labs(
      title = "The Fed says no to nuptials",
      subtitle = "Mobile operators' US market share\nJuly 2011, %",
      caption = "Source: comScore",
      x = NULL,
      y = NULL,
      fill = NULL
    )
  )
})

draw_carriers <- function(style = c("classic", "2017", "2024")) {
  style <- match.arg(style)
  d <- ex_carriers$data
  size <- switch(style, classic = classic_size, `2017` = 6.5, `2024` = size_2024)
  base <- ggplot(d, aes(.data$band, .data$share, fill = .data$carrier)) +
    ex_carriers$labels +
    # Each bar is named above it, ranged left, in place of axis labels.
    geom_text(
      data = ex_carriers$bands,
      aes(x = .data$row + 0.29, y = 0, label = .data$band),
      inherit.aes = FALSE,
      hjust = 0,
      vjust = 0,
      fontface = if (style == "2024") "plain" else "bold",
      family = if (style == "2024") font_24 else "",
      size = pt(size)
    ) +
    coord_flip(clip = "off") +
    scale_y_continuous(limits = c(0, NA), expand = expansion(0))
  # Values centred in their segments, white on the dark ones and black on the light.
  centred_values <- function(fills, dark) {
    d$ink <- ifelse(fills[as.character(d$carrier)] %in% dark, "white", "black")
    geom_text(
      aes(label = sprintf("%.1f", .data$share), colour = I(.data$ink), group = .data$carrier),
      data = d,
      position = position_stack(vjust = 0.5, reverse = TRUE),
      family = if (style == "2024") font_24 else "",
      size = pt(size)
    )
  }
  switch(
    style,
    classic = {
      fills <- stats::setNames(fg[c("blue-gray", "dark blue", "blue", "light blue", "gray")], levels(d$carrier))
      p <- base +
        geom_col(width = 0.5, position = position_stack(reverse = TRUE)) +
        centred_values(fills, dark = fg[c("blue-gray", "dark blue", "blue")]) +
        scale_x_discrete(expand = expansion(add = c(0.3, 0.5))) +
        scale_fill_manual(values = fills) +
        guides(fill = guide_legend(nrow = 2, byrow = TRUE)) +
        theme_economist(base_size = classic_size, horizontal = FALSE) +
        classic_no_ticks() +
        theme(axis.text = element_blank(), axis.line = element_blank(), panel.grid = element_blank())
      economist_chart(p)
    },
    `2017` = {
      p <- base +
        geom_col(width = 0.55, position = position_stack(reverse = TRUE)) +
        # Values start at the segment's left edge.
        geom_text(
          aes(label = sprintf("%.1f", .data$share)),
          position = position_stack(vjust = 0, reverse = TRUE),
          hjust = -0.12,
          colour = "white",
          fontface = "bold",
          size = pt(6.8)
        ) +
        scale_x_discrete(expand = expansion(add = c(0.3, 0.45))) +
        # The key is alphabetical, down its columns, not in bar order.
        scale_fill_economist_2017(
          "print",
          type = "stacked",
          breaks = c("AT&T", "Sprint Nextel", "T-Mobile", "Verizon", "Other")
        ) +
        guides(fill = guide_legend(nrow = 2, byrow = FALSE)) +
        theme_economist_2017("print", base_size = size_2017) +
        theme(
          axis.text = element_blank(),
          axis.ticks = element_blank(),
          axis.line = element_blank(),
          panel.grid.major = element_blank()
        )
      economist_2017_chart(p, media = "print")
    },
    `2024` = {
      fills <- stats::setNames(p24[c("red", "salmon", "blue", "light blue", "light gray")], levels(d$carrier))
      p <- base +
        geom_col(width = 0.55, position = position_stack(reverse = TRUE)) +
        centred_values(fills, dark = p24[c("red", "blue")]) +
        scale_x_discrete(expand = expansion(add = c(0.3, 0.5))) +
        scale_fill_manual(values = fills) +
        guides(fill = guide_legend(nrow = 2, byrow = TRUE)) +
        e24_theme(horizontal = FALSE) +
        no_axes()
      economist_2024_chart(p, "print")
    }
  )
}

# ---- Coming down everywhere: seven lines, labelled in place ----------------------------------------------------------

ex_suicides <- local({
  # fmt: skip
  rates <- list(
    Hungary = c(
      25.2, 25.4, 25.2, 26.7, 28.7, 29.7, 29.8, 31.4, 33.5, 33.4, 34.8, 36.1, 36.9, 37.4, 40, 38.9, 40.4, 40.7, 43.1,
      44.6, 44.9, 45.3, 44, 45.7, 45.8, 44.6, 45.3, 44.6, 41.9, 41.7, 40, 38.7, 38.6, 36.7, 34.9, 33.1, 33, 31.5,
      31.7, 32.4, 31.7, 29.5, 28.1, 27.6, 27.1, 26, 24.7, 24.7, 24.7, 24.8, 25, 24.4, 23.5, 22.1
    ),
    Lithuania = c(
      34, 34, 34, 34.1, 32.4, 26.9, 28.5, 27, 27.1, 27.1, 30.8, 35.5, 42.3, 46.1, 46.8, 47.4, 45.7, 44, 44.3, 46.2,
      44.6, 44.7, 42.6, 41, 38.7, 33.4, 32.2, 34.6, 35.6, 33.3, 33.3, 31.6
    ),
    Russia = c(
      34.3, 34.4, 34.7, 33.2, 32.4, 28.7, 24, 23.4, 24.4, 25.8, 26.5, 27.2, 31.1, 37.6, 41.2, 41, 39, 37.1, 35.8,
      38.3, 38.9, 39.1, 37.9, 35.8, 34.2, 32.2, 30.3, 28.8, 27.4, 26, 24.1
    ),
    Japan = c(
      20.8, 19.6, 17.7, 16.2, 15.2, 14.8, 15.1, 14.2, 14.4, 14.6, 15.2, 15.7, 16.8, 17.4, 17.4, 17.9, 17.6, 17.8,
      17.6, 17.9, 17.6, 17.1, 18, 20.5, 20.3, 19.7, 20.9, 19.6, 18.6, 17.2, 16.3, 16.1, 16.7, 16.5, 16.8, 17.1, 17.7,
      19.7, 24.2, 24.8, 23.8, 23.1, 23.7, 25, 23.8, 23.9, 23.5, 24.2, 23.8, 24, 23.1, 22.4, 21, 20.6
    ),
    `South Korea` = c(
      8, 7.6, 7.2, 7, 7.2, 7.1, 8.7, 9.4, 9.6, 10.7, 12.8, 14, 17.6, 15.6, 13.9, 15.1, 18.3, 22.4, 24.6, 24.9, 22.4,
      25.2, 27, 30.6, 31.6, 31.3, 29.1
    ),
    US = c(
      10.2, 10.1, 10.6, 10.9, 10.5, 11.3, 11, 10.8, 10.7, 11.1, 11.5, 11.7, 12, 11.9, 12.1, 12.6, 12.4, 13, 12.4,
      12.1, 11.9, 12.1, 12.2, 12.1, 12.5, 12.5, 12.9, 12.8, 12.5, 12.3, 12.4, 12.2, 12, 12.1, 11.9, 11.8, 11.5, 11.2,
      11.1, 10.6, 10.4, 10.8, 11, 10.9, 11.1, 11.1, 11.2, 11.5, 11.9, 12.1
    ),
    Britain = c(
      10.7, 10.9, 11.5, 11.7, 11.2, 10.5, 10.1, 9.6, 9.2, 8.7, 8, 7.9, 7.6, 7.8, 7.9, 7.5, 7.8, 7.9, 8.1, 8.5, 8.8,
      9, 8.8, 8.8, 8.8, 9, 8.6, 8.1, 8.7, 7.8, 8.1, 8, 8.1, 7.8, 7.6, 7.5, 7.2, 7.2, 7.5, 7.6, 7.4, 7, 7, 6.7, 7,
      6.7, 6.9, 6.5, 6.9, 6.9, 6.7, 7, 7.1, 7.4
    )
  )
  first <- c(
    Hungary = 1960,
    Lithuania = 1981,
    Russia = 1980,
    Japan = 1960,
    `South Korea` = 1986,
    US = 1960,
    Britain = 1960
  )
  data <- do.call(
    rbind,
    lapply(names(rates), function(country) {
      data.frame(
        year = first[[country]] + seq_along(rates[[country]]) - 1,
        country = factor(country, levels = names(rates)),
        rate = rates[[country]]
      )
    })
  )
  list(
    data = data,
    # Where each country is named, as the 2017 guide sets the names.
    names = data.frame(
      x = c(1971.6, 2009.1, 1980.5, 1966.7, 2010.7, 1985.4, 1982.2),
      y = c(45.4, 46, 27.1, 19.8, 16.5, 15.1, 4.9),
      label = names(rates)
    ),
    labels = labs(
      title = "Coming down everywhere",
      subtitle = "Suicides per 100,000 population",
      caption = "Sources: ONS; Eurostat",
      x = NULL,
      y = NULL
    )
  )
})

draw_suicides <- function(style = c("classic", "2017", "2024")) {
  style <- match.arg(style)
  d <- ex_suicides$data
  nm <- ex_suicides$names
  # The later styles extend the axis to 2013, the last year of the data, and label it.
  later_axis <- scale_x_continuous(
    limits = c(1956.9, 2023.3),
    expand = c(0, 0),
    minor_breaks = seq(1960, 2010, 5),
    breaks = c(1960, 1970, 1980, 1990, 2000, 2013),
    labels = c("1960", "70", "80", "90", "2000", "13"),
    guide = guide_axis(minor.ticks = TRUE)
  )
  switch(
    style,
    classic = {
      # Two names move so that they fit inside the classic chart's shorter axis.
      nm$x[c(2, 5)] <- c(2014, 2013)
      nm$y[c(2, 5)] <- c(48.6, 16)
      nm$label[5] <- "South\nKorea"
      p <- ggplot(d, aes(.data$year, .data$rate, colour = .data$country)) +
        geom_line(linewidth = 0.7, show.legend = FALSE) +
        geom_text(
          aes(.data$x, .data$y, label = .data$label),
          data = nm,
          inherit.aes = FALSE,
          hjust = c(0.5, 1, 0.5, 0.5, 1, 0.5, 0.5),
          lineheight = 0.9,
          size = pt(classic_size)
        ) +
        scale_y_continuous(position = "right", limits = c(0, 50), expand = c(0, 0)) +
        scale_x_continuous(
          limits = c(1958.5, 2014.5),
          expand = c(0, 0),
          breaks = seq(1960, 2010, 10),
          minor_breaks = seq(1960, 2010, 5),
          labels = classic_years,
          guide = guide_axis(minor.ticks = TRUE)
        ) +
        # Past four series the classic palette adds light blue, then greens; the names do the identifying.
        scale_colour_economist() +
        ex_suicides$labels +
        theme_economist(base_size = classic_size) +
        theme(axis.minor.ticks.length.x.bottom = rel(1))
      economist_chart(p)
    },
    `2017` = {
      # The guide's line colours, with mint for the US.
      cols <- c(
        Hungary = pal_line(6)[2],
        Lithuania = pal_line(6)[1],
        Russia = pal_line(6)[3],
        Japan = pal_line(6)[4],
        `South Korea` = pal_line(6)[6],
        US = pal_stack(6)[5],
        Britain = pal_line(6)[5]
      )
      p <- ggplot(d, aes(.data$year, .data$rate, colour = .data$country)) +
        geom_line(linewidth = 0.8, show.legend = FALSE) +
        geom_text(
          aes(.data$x, .data$y, label = .data$label),
          data = nm,
          inherit.aes = FALSE,
          colour = ink_17,
          size = 2.6,
          fontface = ifelse(nm$label == "Japan", "bold", "plain")
        ) +
        scale_y_continuous(guide = guide_axis_economist_2017(), position = "right", limits = c(0, 50)) +
        later_axis +
        scale_colour_manual(values = cols) +
        ex_suicides$labels +
        theme_economist_2017("print", base_size = size_2017)
      economist_2017_chart(p, media = "print")
    },
    `2024` = {
      # Japan, the focus, is red and drawn on top; the rest take the order after it, and Britain shares Russia's
      # light blue.
      cols <- c(
        Japan = p24[["red"]],
        Hungary = p24[["salmon"]],
        Lithuania = p24[["blue"]],
        Russia = p24[["light blue"]],
        `South Korea` = p24[["dark gray"]],
        US = p24[["light gray"]],
        Britain = p24[["light blue"]]
      )
      d$country <- factor(d$country, levels = c(setdiff(levels(d$country), "Japan"), "Japan"))
      p <- ggplot(d, aes(.data$year, .data$rate, colour = .data$country)) +
        geom_line(linewidth = lw(1.5), show.legend = FALSE) +
        geom_text(
          aes(.data$x, .data$y, label = .data$label),
          data = nm,
          inherit.aes = FALSE,
          colour = ink_24,
          family = font_24,
          size = pt(size_2024),
          fontface = ifelse(nm$label == "Japan", "bold", "plain")
        ) +
        e24_value_axis(limits = c(0, 50), expand = c(0, 0)) +
        later_axis +
        scale_colour_manual(values = cols) +
        ex_suicides$labels +
        e24_theme()
      economist_2024_chart(p, "print")
    }
  )
}

# ---- Divergent: a scatter of two periods, with trend lines -----------------------------------------------------------

ex_metro <- local({
  # Simulated, as in the 2017 guide: a tight, steep cloud for 1990-2007 and a wide, flat one for 2012-16, with five
  # outliers of the first period out to the right.
  set.seed(2017)
  old <- data.frame(employment = stats::rnorm(240, 1.6, 1.1))
  old$house_prices <- 1.3 + 2.2 * old$employment + stats::rnorm(240, 0, 1.8)
  old <- rbind(old, data.frame(employment = c(4.4, 4.8, 5.1, 5.9, 8.2), house_prices = c(2.8, 8.2, 7.9, 7.6, 6.6)))
  new <- data.frame(employment = stats::rnorm(210, 2.1, 1.6))
  new$house_prices <- 3.5 + 0.67 * new$employment + stats::rnorm(210, 0, 3.9)
  periods <- c("Q1 1990 - Q1 2007", "Q1 2012 - Q1 2016")
  data <- rbind(cbind(period = periods[2], new), cbind(period = periods[1], old))
  data$period <- factor(data$period, levels = periods)
  list(
    data = data,
    trends = data.frame(
      period = factor(periods, levels = periods),
      x = c(-1.5, -0.7),
      xend = c(5.8, 8.2),
      y = c(-2, 3),
      yend = c(14.2, 9)
    ),
    labels = labs(
      title = "Divergent",
      subtitle = "United States, housing and employment\nMetro areas*, average annual change, %",
      x = "Employment",
      y = NULL,
      colour = NULL
    )
  )
})

draw_metro <- function(style = c("classic", "2017", "2024")) {
  style <- match.arg(style)
  d <- ex_metro$data
  tr <- ex_metro$trends
  window <- coord_cartesian(xlim = c(-2.4, 8.8), ylim = c(-5, 20), expand = FALSE, clip = "off")
  switch(
    style,
    classic = {
      p <- ggplot(d, aes(.data$employment, .data$house_prices, colour = .data$period)) +
        geom_hline(yintercept = 0, colour = econ_red, linewidth = lw(0.5)) +
        geom_point(size = 0.85) +
        geom_segment(
          aes(x = .data$x, xend = .data$xend, y = .data$y, yend = .data$yend),
          data = tr,
          linewidth = lw(1.6),
          show.legend = FALSE
        ) +
        axis_title_above("House prices", classic_size, face = "italic") +
        window +
        scale_x_continuous(breaks = seq(-2, 8, 2), labels = economist_plus_minus_format("horizontal")) +
        scale_y_continuous(position = "right", breaks = seq(-5, 20, 5), labels = economist_plus_minus_format()) +
        scale_colour_manual(values = unname(fg[c("pink", "blue")])) +
        guides(colour = guide_legend(ncol = 1, override.aes = list(size = 2.2))) +
        ex_metro$labels +
        labs(
          colour = "Period:",
          caption = "*At least 100,000 population\nSources: Freddie Mac; US Bureau of\nLabour Statistics"
        ) +
        theme_economist(base_size = classic_size) +
        classic_x_title() +
        theme(
          legend.title = element_text(face = "bold"),
          legend.box.spacing = unit(classic_size * 3, "pt")
        )
      economist_chart(p)
    },
    `2017` = {
      p <- ggplot(d, aes(.data$employment, .data$house_prices, colour = .data$period)) +
        geom_point(size = 1.4, alpha = 0.5) +
        geom_segment(aes(x = .data$x, xend = .data$xend, y = .data$y, yend = .data$yend), data = tr, linewidth = 0.5) +
        geom_segment(
          aes(x = .data$x, xend = .data$xend, y = .data$y, yend = .data$yend),
          data = tr,
          colour = "black",
          linewidth = 0.3,
          linetype = "31"
        ) +
        geom_hline(yintercept = 0, colour = print_17$accent, linewidth = 0.2) +
        geom_vline(xintercept = 0, colour = print_17$accent, linewidth = 0.2) +
        window +
        scale_x_continuous(breaks = seq(-2, 8, 2)) +
        scale_y_continuous(guide = guide_axis_economist_2017(), position = "right", breaks = seq(-5, 20, 5)) +
        scale_colour_manual(values = c(pal_dot(2)[2], pal_dot(1))) +
        guides(colour = guide_legend(ncol = 1, override.aes = list(size = 2.2, alpha = 1))) +
        ex_metro$labels +
        labs(y = "House prices", caption = "Sources: Freddie Mac;\nUS Bureau of Labour Statistics") +
        theme_economist_2017("print", base_size = size_2017) +
        theme(
          panel.grid.major.x = element_line(colour = print_17$grid),
          axis.line.x = element_blank(),
          axis.ticks.x = element_blank()
        )
      economist_2017_chart(p, media = "print", footnote = "*At least\n100,000 population")
    },
    `2024` = {
      # The story's period is red and the earlier one gray; dots are translucent and unoutlined.
      p <- ggplot(d, aes(.data$employment, .data$house_prices)) +
        geom_hline(yintercept = 0, colour = "black", linewidth = e24_rule) +
        geom_vline(xintercept = 0, colour = "black", linewidth = e24_rule) +
        geom_point(aes(colour = .data$period), size = 1.3, alpha = 0.6, stroke = 0) +
        geom_segment(
          aes(x = .data$x, xend = .data$xend, y = .data$y, yend = .data$yend),
          data = tr,
          colour = c(p24[["dark gray"]], p24[["red"]]),
          linewidth = lw(1),
          linetype = "42"
        ) +
        axis_title_above("House prices", size_2024, colour = ink_24, family = economist_2017_font()) +
        window +
        scale_x_continuous(breaks = seq(-2, 8, 2)) +
        e24_value_axis(breaks = seq(-5, 20, 5)) +
        scale_colour_manual(values = c(p24[["dark gray"]], single_24)) +
        guides(colour = guide_legend(nrow = 1, override.aes = list(size = 2.1, alpha = 1))) +
        ex_metro$labels +
        labs(caption = "*At least 100,000 population\nSources: Freddie Mac; US Bureau of Labour Statistics") +
        e24_theme() +
        theme(
          panel.grid.major.x = element_line(colour = e24$print$grid),
          axis.line.x = element_blank(),
          axis.ticks.x = element_blank(),
          axis.title.x = element_text(hjust = 0.5),
          plot.subtitle = element_text(margin = margin(b = size_2024)),
          legend.box.spacing = unit(size_2024 * 3.2, "pt")
        )
      economist_2024_chart(p, "print")
    }
  )
}

# ---- The Philippines: a timeline without data ------------------------------------------------------------------------

ex_philippines <- list(
  events = data.frame(
    year = c(1965.89, 1983.58, 1986.22, 1987.20, 1988.46, 1997.45, 2001.10, 2007.63, 2009.44, 2011.76),
    label = c(
      "Ferdinand\nMarcos\nelected",
      "Benigno Aquino Jr.\nassassinated on\nreturn from US exile",
      "Marcos ousted",
      "New constitution",
      "Duterte first\nelected mayor\nof Davao",
      "Asian\nfinancial\ncrisis\nstarts",
      "Joseph Estrada resigns\nduring impeachment\nproceedings",
      "Estrada\nconvicted of\ncorruption",
      "Corazon Aquino\ndies",
      "Ms Arroyo\narrested"
    ),
    # The heights of the 2017 chart's labels, in points above its year band.
    height = c(39.7, 56, 64.7, 48.4, 36.4, 17.8, 69.1, 31.4, 46.6, 26.8),
    hjust = c(0, 1, 0, 0, 0, 0.5, 0, 1, 0, 0)
  ),
  presidents = data.frame(
    start = c(1965.96, 1985.68, 1991.91, 1997.83, 2000.46, 2009.66),
    end = c(1985.53, 1991.76, 1997.68, 2000.31, 2009.51, 2016.23),
    name = c("Marcos", "Corazon Aquino", "Ramos", "Estrada", "Gloria Macapagal Arroyo", "Benigno Aquino III")
  ),
  coups = c(1986.62, 1987.06, 1987.58, 1989.75, 1990.23, 1990.76, 2003.50, 2006.24, 2007.80),
  reelected = c(1969.60, 1981.30, 2004.51),
  # Martial law and "People Power".
  periods = data.frame(start = c(1972.46, 1983.50), end = c(1981.19, 1986.26)),
  labels = labs(
    title = "The Philippines",
    subtitle = "Selected events",
    caption = "Source: The Economist",
    x = NULL,
    y = NULL
  )
)

# The 2024 theme sets the text of each side's axis itself, so blanking `axis.text` alone does not reach it.
no_axes <- function() {
  theme(
    axis.text = element_blank(),
    axis.text.x.bottom = element_blank(),
    axis.text.x.top = element_blank(),
    axis.text.y.left = element_blank(),
    axis.text.y.right = element_blank(),
    axis.ticks = element_blank(),
    axis.line = element_blank(),
    panel.grid = element_blank(),
    panel.grid.major = element_blank()
  )
}

draw_philippines <- function(style = c("classic", "2017", "2024")) {
  style <- match.arg(style)
  ev <- ex_philippines$events
  pres <- ex_philippines$presidents
  per <- ex_philippines$periods
  coups <- ex_philippines$coups
  switch(
    style,
    # The classic chart borrows the ruler of "The Geithner record", bars of "Rust in space" and pale spans of
    # "Aerial atrocities": there was no single classic timeline to copy.
    classic = {
      # Label heights and alignments of this chart's own, to keep the labels clear of each other and of the rules.
      ev$to <- c(30, 40, 64, 72, 40, 12, 66, 30, 46, 18)
      ev$hjust <- c(0, 1, 1, 0, 0, 0.5, 0, 1, 0, 0)
      # Estrada's bar is too short for his name, and Arroyo's name is cut to fit hers.
      pres$label <- c("Marcos", "Corazon\nAquino", "Ramos", "", "Gloria Arroyo", "Benigno\nAquino III")
      text <- pt(classic_size)
      years <- seq(1965, 2015, 5)
      band <- c(-7, 0)
      p <- ggplot() +
        annotate("rect", xmin = per$start, xmax = per$end, ymin = 0, ymax = 92, fill = "white", alpha = 0.45) +
        annotate(
          "text",
          x = (per$start + per$end) / 2,
          y = 92,
          vjust = 1.3,
          label = c("MARTIAL LAW", "PEOPLE\nPOWER"),
          colour = fg[["dark blue"]],
          size = text * 0.85,
          lineheight = 0.9
        ) +
        geom_segment(
          aes(x = .data$year, xend = .data$year, y = 0, yend = .data$to),
          data = ev,
          colour = econ_red,
          linewidth = lw(0.6)
        ) +
        geom_text(
          aes(x = .data$year, y = .data$to, label = .data$label, hjust = .data$hjust),
          data = ev,
          vjust = -0.25,
          size = text,
          lineheight = 0.9
        ) +
        annotate("point", x = coups, y = 1.6, colour = econ_red, size = 0.9) +
        # The ruler: a dark band with the years in white and a tick for every year.
        annotate("rect", xmin = 1963.6, xmax = 2017.6, ymin = band[1], ymax = band[2], fill = "#5D6063") +
        annotate(
          "segment",
          x = 1964:2017,
          y = band[2],
          yend = band[2] - 1.2,
          colour = "white",
          linewidth = lw(0.4)
        ) +
        annotate(
          "text",
          x = years,
          y = mean(band) - 0.4,
          label = classic_years(years),
          colour = "white",
          fontface = "bold",
          size = text
        ) +
        geom_rect(
          aes(xmin = .data$start, xmax = .data$end, fill = I(rep_len(fg[c("dark blue", "blue")], nrow(pres)))),
          data = pres,
          ymin = -19,
          ymax = -9
        ) +
        geom_text(
          aes(x = (.data$start + .data$end) / 2, label = .data$label),
          data = pres,
          y = -14,
          colour = "white",
          fontface = "bold",
          size = text * 0.8,
          lineheight = 0.85
        ) +
        annotate(
          "text",
          x = 1963.6,
          y = -22,
          hjust = 0,
          vjust = 1,
          label = "PRESIDENTS",
          size = text * 0.85,
          colour = fg[["dark blue"]]
        ) +
        annotate("point", x = 1972.6, y = -24.2, colour = econ_red, size = 0.9) +
        annotate("text", x = 1973.2, y = -22, hjust = 0, vjust = 1, label = "Coup attempts", size = text * 0.85) +
        coord_cartesian(xlim = c(1963.6, 2017.6), ylim = c(-27, 92), expand = FALSE, clip = "off") +
        ex_philippines$labels +
        theme_economist(base_size = classic_size) +
        no_axes()
      economist_chart(p)
    },
    `2017` = {
      blue1 <- swatch("blue1")
      maroon <- swatch("maroon")
      # Two events start above the span of martial law.
      ev$from <- c(2, 27.8, 27.8, 2, 2, 2, 2, 2, 2, 2)
      # Gloria Arroyo's name starts a line down, clear of Estrada's.
      pres$label <- c(
        "Marcos",
        "Corazon\nAquino",
        "Ramos",
        "Estrada",
        "\nGloria\nMacapagal\nArroyo",
        "Benigno\nAquino III"
      )
      p <- ggplot() +
        annotate(
          "span_economist_2017",
          xmin = per$start,
          xmax = per$end,
          ymin = 1.6,
          ymax = 2.6,
          label = c("Marcos imposes\nmartial law", "“People\nPower”\nrevolution"),
          fill = blue1,
          colour = blue1,
          text_colour = blue1,
          linewidth = 0
        ) +
        geom_event_economist_2017(
          aes(x = .data$year, y = .data$from, yend = .data$height, label = .data$label, hjust = .data$hjust),
          data = ev,
          colour = blue1
        ) +
        geom_year_band_economist_2017(from = 1965, to = 2016, height = 15) +
        # Coup attempts are keyed, not labelled: a dot on the band for each.
        annotate(
          "point",
          x = coups,
          y = -15,
          shape = 21,
          size = pt(4.5),
          stroke = 0.3,
          fill = swatch("grey text"),
          colour = print_17$ground
        ) +
        geom_period_economist_2017(
          aes(xmin = .data$start, xmax = .data$end, y = -18.7, label = .data$label),
          data = pres,
          fontface = "bold"
        ) +
        annotate(
          "point",
          x = ex_philippines$reelected,
          y = -22.4,
          shape = 25,
          size = pt(4.8),
          fill = maroon,
          colour = maroon,
          stroke = 0
        ) +
        annotate(
          "text",
          x = c(1985.68, 2009.66) + 0.1,
          y = -38.6,
          vjust = 1,
          hjust = 0,
          label = c("Wife of Benigno Jr", "Son of Corazon\n& Benigno Jr"),
          fontface = "italic",
          colour = swatch("mauve"),
          size = pt(6.5),
          lineheight = 0.9
        ) +
        annotate(
          "event_economist_2017",
          x = 2016.57,
          y = -21.6,
          yend = -62,
          label = "Duterte President Elect",
          hjust = 1,
          colour = maroon,
          text_colour = maroon,
          fontface = "bold",
          arrow = FALSE
        ) +
        annotate(
          "text",
          x = 1966,
          y = -33.8,
          label = "PRESIDENTS",
          hjust = 0,
          vjust = 1,
          colour = maroon,
          fontface = "bold",
          size = pt(6.5)
        ) +
        annotate(
          "point",
          x = 1966.38,
          y = -47.7,
          shape = 25,
          size = pt(4.8),
          fill = maroon,
          colour = maroon,
          stroke = 0
        ) +
        annotate(
          "text",
          x = 1967.37,
          y = -43,
          label = "Re-elected",
          hjust = 0,
          vjust = 1,
          colour = maroon,
          size = pt(6.5)
        ) +
        annotate(
          "point",
          x = 1974.25,
          y = -38.1,
          shape = 21,
          size = pt(4.5),
          fill = swatch("grey text"),
          colour = print_17$ground,
          stroke = 0.3
        ) +
        annotate("text", x = 1974.84, y = -33.5, label = "Coup attempts", hjust = 0, vjust = 1, size = pt(6.5)) +
        coord_cartesian(xlim = c(1964.9, 2017.04), ylim = c(-64, 74), expand = FALSE, clip = "off") +
        ex_philippines$labels +
        theme_economist_2017("print", base_size = size_2017) +
        no_axes()
      economist_2017_chart(p, media = "print")
    },
    `2024` = {
      shade <- e24$print$sequential_gray$value[2]
      # Duterte, the subject, gets a rule of his own, labelled in bold black.
      ev <- rbind(ev, data.frame(year = 2016.57, label = "Rodrigo Duterte elected president", height = 82, hjust = 1))
      ev$label[9] <- "Corazon\nAquino dies"
      ev$face <- rep(c("plain", "bold"), c(10, 1))
      ev$ink <- rep(c(note_24, "black"), c(10, 1))
      # The label's first line is level with the dot, or its last line for a centred label.
      ev$lx <- ev$year + 0.35 * (1 - 2 * ev$hjust)
      ev$ly <- ifelse(ev$hjust == 0.5, ev$height + 1.3, ev$height + 2.6)
      ev$lv <- as.numeric(ev$hjust != 0.5)
      pres$label <- c("Marcos", "Corazon\nAquino", "Ramos", "", "Gloria\nMacapagal Arroyo", "Benigno\nAquino III")
      edges <- c(pres$start[1], (pres$end[-nrow(pres)] + pres$start[-1]) / 2, pres$end[nrow(pres)])
      years <- 1965:2016
      labelled <- years[years %% 5 == 0 | years == 1965]
      coup <- function(x, y) {
        annotate("point", x = x, y = y, shape = 21, size = pt(4), stroke = 0.3, fill = accent_24, colour = ground_24)
      }
      reelection <- function(x, y) {
        annotate("point", x = x, y = y, shape = 25, size = pt(3.5), fill = "black", colour = "black", stroke = 0)
      }
      p <- ggplot() +
        annotate("rect", xmin = per$start, xmax = per$end, ymin = 0, ymax = 74, fill = shade) +
        annotate(
          "text",
          family = font_24,
          x = (per$start + per$end) / 2,
          y = 75.5,
          label = c("Martial law", "“People Power”"),
          vjust = 0,
          colour = note_24,
          size = pt(6.5)
        ) +
        # Events: a thin gray rule up to a dot, labelled in gray beside it.
        geom_segment(
          aes(.data$year, 0, xend = .data$year, yend = .data$height),
          data = ev,
          colour = note_24,
          linewidth = lw(0.5)
        ) +
        geom_point(aes(.data$year, .data$height), data = ev, colour = note_24, size = pt(2.5), stroke = 0) +
        geom_text(
          family = font_24,
          aes(
            .data$lx,
            .data$ly,
            label = .data$label,
            hjust = .data$hjust,
            vjust = .data$lv,
            colour = I(.data$ink),
            fontface = .data$face
          ),
          data = ev,
          size = pt(6.5),
          lineheight = 0.9
        ) +
        coup(coups, 0) +
        # The year axis: a black baseline with a tick hanging from each year.
        annotate("segment", x = 1964.9, xend = 2017.04, y = 0, yend = 0, colour = "black", linewidth = lw(0.75)) +
        annotate("segment", x = years, xend = years, y = 0, yend = -2.5, colour = "black", linewidth = lw(0.5)) +
        annotate(
          "text",
          family = font_24,
          x = labelled,
          y = -4,
          label = economist_2017_year(labelled),
          vjust = 1,
          size = pt(size_2024)
        ) +
        # Presidents in a row below the years, divided by rules.
        annotate("segment", x = edges, xend = edges, y = -13, yend = -31, colour = "black", linewidth = lw(0.5)) +
        annotate(
          "text",
          family = font_24,
          x = (head(edges, -1) + edges[-1]) / 2,
          y = -22,
          label = pres$label,
          size = pt(6.5),
          lineheight = 0.9
        ) +
        reelection(ex_philippines$reelected, -13.2) +
        annotate(
          "text",
          family = font_24,
          x = c(1988.72, 2012.95),
          y = -32.5,
          vjust = 1,
          label = c("Wife of\nBenigno Jr", "Son of Corazon\n& Benigno Jr"),
          fontface = "italic",
          colour = note_24,
          size = pt(6.5),
          lineheight = 0.9
        ) +
        # Estrada's term is too short for his name, which hangs below it.
        annotate("text", family = font_24, x = 1999.07, y = -32.5, label = "Estrada", vjust = 1, size = pt(6.5)) +
        coup(1965.4, 92) +
        reelection(1974.1, 92.6) +
        annotate(
          "text",
          family = font_24,
          x = c(1966.1, 1974.8),
          y = 92,
          label = c("Coup attempts", "President re-elected"),
          hjust = 0,
          size = pt(size_2024)
        ) +
        coord_cartesian(xlim = c(1964.9, 2017.04), ylim = c(-43, 96), expand = FALSE, clip = "off") +
        ex_philippines$labels +
        e24_theme() +
        no_axes()
      economist_2024_chart(p, "print")
    }
  )
}

# ---- Naan bigger: a labelled doughnut (classic and 2017 only) --------------------------------------------------------

# Tata's British workforce, '000, clockwise from 12 o'clock. The chart is drawn in the 2017 guide's own coordinates
# (points from its top left, y negated), so that the labels and leader lines can be placed as it places them.
ex_workforce <- list(
  data = c(
    "Jaguar Land Rover" = 19.0,
    "Tata Consultancy Services" = 4.9,
    "TGB (drinks)" = 0.7,
    "Tata Chemicals" = 0.5,
    "Taj (hotels)" = 0.4,
    "Others" = 0.6,
    "Tata Steel" = 19.4
  ),
  names = data.frame(
    label = c(
      "Jaguar Land\nRover 19.0",
      "Tata\nConsultancy\nServices 4.9",
      "TGB (drinks) 0.7",
      "Tata Chemicals 0.5",
      "Taj (hotels)\n0.4",
      "Others\n0.6",
      "Tata Steel\n19.4"
    ),
    x = c(628, 628, 628, 58, 58, 58, 58),
    y = c(234, 438, 565, 565, 456, 344, 234),
    hjust = c(1, 1, 1, 0, 0, 0, 0),
    block_x = c(640, 640, 640, 35, 35, 35, 35),
    block_lo = c(205, 390, 552, 552, 430, 318, 205),
    block_hi = c(240, 425, 576, 576, 465, 350, 240)
  ),
  leaders = data.frame(
    id = rep(1:7, c(3, 4, 4, 4, 4, 6, 3)),
    # fmt: skip
    x = c(
      652, 652, 475, 652, 652, 380, 380, 652, 652, 318, 318, 35, 35, 305, 305, 35, 35, 296, 296, 35, 35, 205, 205,
      288, 288, 35, 35, 212
    ),
    # fmt: skip
    y = c(
      240, 287, 287, 425, 530, 530, 495, 576, 589, 589, 487, 576, 589, 589, 486, 465, 497, 497, 484, 350, 383, 383,
      489, 489, 484, 240, 287, 287
    )
  ),
  labels = labs(
    title = "Naan bigger",
    subtitle = "Tata's workforce in Britain,\nSeptember 2011, '000",
    caption = "Source: Tata",
    x = NULL,
    y = NULL
  )
)

draw_workforce <- function(style = c("classic", "2017")) {
  style <- match.arg(style)
  values <- ex_workforce$data
  nm <- ex_workforce$names
  nm$segment <- names(values)
  edge <- 2 * pi * c(0, cumsum(values)) / sum(values)
  ring <- do.call(
    rbind,
    lapply(seq_along(values), function(i) {
      arc <- seq(edge[i], edge[i + 1], length.out = 40)
      data.frame(
        segment = names(values)[i],
        x = c(344 + 143 * sin(arc), 344 + 71 * sin(rev(arc))),
        y = -c(340 - 143 * cos(arc), 340 - 71 * cos(rev(arc)))
      )
    })
  )
  fills <- switch(
    style,
    # The classic palette's seventh colour is its gray, so "Others" goes last to take it.
    classic = stats::setNames(economist_pal()(7), c(setdiff(names(values), "Others"), "Others")),
    `2017` = c(
      "Jaguar Land Rover" = pal_pie(1),
      "Tata Consultancy Services" = pal_pie(6)[6],
      "TGB (drinks)" = pal_pie(4)[4],
      "Tata Chemicals" = pal_pie(3)[3],
      "Taj (hotels)" = pal_pie(5)[5],
      "Others" = "#97AFBA",
      "Tata Steel" = pal_pie(2)[2]
    )
  )
  p <- ggplot() +
    geom_path(
      aes(.data$x, -.data$y, group = .data$id),
      data = ex_workforce$leaders,
      colour = if (style == "classic") "white" else print_17$grid,
      linewidth = 0.25
    ) +
    geom_polygon(aes(.data$x, .data$y, group = .data$segment, fill = .data$segment), data = ring) +
    geom_rect(
      aes(
        xmin = .data$block_x,
        xmax = .data$block_x + 12,
        ymin = -.data$block_hi,
        ymax = -.data$block_lo,
        fill = .data$segment
      ),
      data = nm
    ) +
    geom_text(
      aes(.data$x, -.data$y, label = .data$label, hjust = .data$hjust),
      data = nm,
      size = 2.1,
      lineheight = 0.95
    ) +
    annotate("text", x = 344, y = -340, label = "Total\n45.4", size = 2.4, fontface = "bold", lineheight = 1) +
    scale_fill_manual(values = fills, guide = "none") +
    coord_fixed(xlim = c(35, 655), ylim = c(-600, -190), expand = FALSE) +
    ex_workforce$labels
  switch(
    style,
    classic = economist_chart(p + theme_economist(base_size = classic_size) + no_axes()),
    `2017` = economist_2017_chart(p + theme_economist_2017("print", base_size = size_2017) + no_axes(), media = "print")
  )
}
