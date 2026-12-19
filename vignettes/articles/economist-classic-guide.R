# Shared setup of "The classic Economist chart style" (economist-classic-styleguide.Rmd) and its child documents,
# `_classic-guide-*.Rmd`. Sourced from the article's setup chunk; nothing here is exported.

library(ggthemes)
library(ggplot2)

# The aesthetics of some helper functions are columns of their data.
.data <- rlang::.data

# ---- Figure sizes ---------------------------------------------------------------------------------------------------
# `econ_size` names one of the print edition's widths and `econ_height` gives the height in points, so a figure is
# drawn at the size of the chart it imitates.
knitr::opts_chunk$set(econ_size = "one_column")
knitr::opts_hooks$set(econ_size = function(options) {
  size <- tryCatch(economist_2017_size(options$econ_size, options$econ_height), error = function(e) NULL)
  if (is.null(size)) {
    return(options)
  }
  options$fig.width <- size[["width"]]
  options$fig.height <- size[["height"]]
  options$out.width <- paste0(round(size[["width"]] * 96), "px")
  options
})

# `base_size` of `theme_economist()` is the size of the axis labels; one-column classic charts set them at about 6.5pt.
classic_size <- 6.5

# ---- The evidence ---------------------------------------------------------------------------------------------------
# One row per claim measured on the chart corpus, and the archived image and article of every chart a claim cites
# (`export_guide.py` of the corpus pipeline writes both). `periods.csv` has pixel measurements of every print chart by
# half-year, 2012 to 2016; `years.csv` the shares of some conventions in the sample read chart by chart, by year.
ev <- read.csv("economist-classic/evidence.csv", stringsAsFactors = FALSE)
charts <- read.csv("economist-classic/charts.csv", stringsAsFactors = FALSE)
# Charts cited outside the sample read chart by chart (the 2016 measurements, torn bars); checked by eye.
charts <- rbind(charts, read.csv("economist-classic/charts-extra.csv", stringsAsFactors = FALSE))
periods <- read.csv("economist-classic/periods.csv", stringsAsFactors = FALSE)
years <- read.csv("economist-classic/years.csv", stringsAsFactors = FALSE)
# Counts on the titles and subtitles of the print charts, as the corpus read them; the kinds of title were classified
# by Claude from each title and its subtitle.
words <- read.csv("economist-classic/words.csv", stringsAsFactors = FALSE)
# The time axes of sampled charts and of charts of daily data, read from their images, and how the end years of the
# axes with labels on the ticks were handled.
time_axes <- read.csv("economist-classic/time-axes.csv", stringsAsFactors = FALSE)
time_axes_ends <- read.csv("economist-classic/time-axes-ends.csv", stringsAsFactors = FALSE)
# The marks given on the review page to the charts the reading put under each claim, counted by section: "good" and
# "ok" charts show the claim, "poor" ones show it but not cleanly, "wrong" ones do not.
verification <- read.csv("economist-classic/verification.csv", stringsAsFactors = FALSE)

# The strength of a convention from its share: a rule at 90% or more, a default from 60%, an option from 15%, and
# rare below that or when it could apply to fewer than 15 panels or charts.
strength_cuts <- c(rule = 0.9, default = 0.6, option = 0.15, cases = 15)
strength_of <- function(n, of) {
  s <- n / of
  breaks <- c(-Inf, strength_cuts[c("option", "default", "rule")], Inf)
  out <- as.character(cut(s, breaks, labels = c("Rare", "Option", "Default", "Rule"), right = FALSE))
  out[of < strength_cuts[["cases"]]] <- "Rare"
  out
}

claim <- function(id) {
  r <- ev[ev$claim_id == id & ev$medium == "print", ]
  if (nrow(r) == 0) {
    stop("no claim ", id, call. = FALSE)
  }
  r[1, ]
}
# "98%, 319 of 325 panels": no parentheses of its own, so it reads inside the prose's parentheses too.
share <- function(id, unit = NULL) {
  r <- claim(id)
  sprintf("%s%%, %s of %s %s", round(100 * r$n / r$of), r$n, r$of, unit %||% r$unit)
}
pct <- function(id) {
  r <- claim(id)
  paste0(round(100 * r$n / r$of), "%")
}
# A share by year from `years.csv`: "62% in 2012, 55% in 2013, ...".
by_year <- function(measure) {
  d <- years[years$measure == measure, ]
  if (nrow(d) == 0) {
    stop("no yearly measure ", measure, call. = FALSE)
  }
  paste0(round(100 * d$n / d$of), "% in ", d$year, collapse = ", ")
}
# The same from the yearly rows of `words.csv`, whose measures end in the year: "title.stories.wordplay.2012".
words_by_year <- function(measure) {
  d <- words[grepl(paste0("^", measure, "\\.[0-9]{4}$"), words$measure), ]
  paste0(round(100 * d$n / d$of), "% in ", sub(".*\\.", "", d$measure), collapse = ", ")
}
# A count from `words.csv`, as "53% (341 of 644 titles)", or without the parentheses inside the prose's own.
word_share <- function(measure, unit = "charts", paren = TRUE) {
  r <- words[words$measure == measure, ]
  if (nrow(r) != 1) {
    stop("no words measure ", measure, call. = FALSE)
  }
  sprintf(if (paren) "%s%% (%s of %s %s)" else "%s%%, %s of %s %s", round(100 * r$n / r$of), r$n, r$of, unit)
}

# The sections of the evidence this guide covers, under the names it gives them. Claims of other sections (tables,
# pies, blob heads and the rarer chart types) were measured but are not part of the guide.
section_names <- c(
  Scope = "Scope",
  `Chart sizes` = "Chart sizes",
  Anatomy = "Anatomy",
  Layout = "Layout",
  `Chart types` = "Chart types",
  `Colour: ground` = "Color: ground",
  `Colour: palette` = "Color: palette",
  `Colour: order` = "Color: sets and order",
  bar_column_side_by_side = "Bar / column, side by side",
  bar_column_stacked = "Bar / column, stacked",
  lines = "Lines",
  lines_stacked_area = "Stacked areas",
  double_scale = "Double-scale charts",
  scatter = "Scatter plots",
  thermometer = "Thermometers"
)
# Every claim of the guide's sections as a table for the appendix. Sections that count how common something is
# (chart types, sizes, series colors, layouts) are prevalence, not conventions, and get no strength.
conventions_table <- function() {
  prevalence <- c("Scope", "Chart sizes", "Layout", "Chart types", "Colour: palette")
  d <- ev[ev$medium == "print" & ev$section %in% names(section_names), ]
  d <- d[order(match(d$section, names(section_names)), -d$n / d$of), ]
  ## "lines: gridlines = horizontal" reads as "gridlines: horizontal" under its section's heading.
  what <- sub("^[a-z_]+: ", "", d$statement)
  what <- sub(" = ", ": ", what, fixed = TRUE)
  data.frame(
    Section = unname(section_names[d$section]),
    Convention = what,
    Share = sprintf("%s%%", round(100 * d$n / d$of)),
    Count = sprintf("%s of %s %s", d$n, d$of, d$unit),
    Strength = ifelse(d$section %in% prevalence, "", strength_of(d$n, d$of)),
    check.names = FALSE
  )
}

# Links to charts by code: the title links to the archived image, "article" to the article it ran with.
format_issue <- function(issue) format(as.Date(as.character(issue), "%Y%m%d"), "%b %Y")
cite_codes <- function(codes) {
  ch <- charts[match(codes, charts$code), ]
  if (anyNA(ch$code)) {
    stop("no chart record for ", toString(codes[is.na(ch$code)]), call. = FALSE)
  }
  title <- ifelse(is.na(ch$title) | !nzchar(ch$title), ch$code, ch$title)
  title <- gsub("([][*_])", "\\\\\\1", title)
  paste0(
    "*",
    title,
    "*, ",
    format_issue(ch$issue),
    " ([chart](",
    ch$image,
    "), [article](",
    ch$article,
    "))",
    collapse = "; "
  )
}
# The first `k` charts a claim cites; every one was checked by eye on the review page.
cite <- function(id, k = 3) {
  cite_codes(head(strsplit(claim(id)$cite, ";", fixed = TRUE)[[1]], k))
}

# ---- Colors ---------------------------------------------------------------------------------------------------------
# The classic series colors, by name; the first of each repeated name, as economist_pal() looks them up.
fg <- ggthemes_data$economist$fg
fg <- stats::setNames(fg$value, fg$name)[!duplicated(fg$name)]
bg <- ggthemes_data$economist$bg
bg <- stats::setNames(bg$value, bg$name)
classic_palette <- ggthemes_data$economist$palette
cmyk <- function(name) classic_palette$cmyk[classic_palette$name == name]
conf <- function(name) classic_palette$confidence[classic_palette$name == name]
econ_red <- bg[["economist red"]]
ground <- bg[["blue-gray"]]

# ---- Drawing helpers ------------------------------------------------------------------------------------------------
# Line widths in points.
lw <- function(pt) pt / (ggplot2::.pt * 0.75)

# Bar and column charts have neither ticks nor, for horizontal bars, a line under the value axis; theme_economist()
# draws both, so the bar figures take them off.
classic_no_ticks <- function() theme(axis.ticks = element_blank())
classic_no_axis_line <- function() theme(axis.line.x = element_blank())

# The thin red rule at zero (or at an index value), drawn over the gridlines and under the data.
classic_zero_line <- function(yintercept = 0) {
  geom_hline(yintercept = yintercept, colour = econ_red, linewidth = lw(0.5))
}

# Years after the first labeled one are cut to two digits: 2004, 06, 08.
classic_years <- economist_2017_year_format()

# A footnote at the bottom right, its last line level with the source line, which is set as the caption. Add it after
# the theme, which would otherwise reset the position of the tag.
classic_footnote <- function(text, source) {
  n <- lengths(strsplit(text, "\n", fixed = TRUE))
  list(
    labs(tag = text, caption = paste0(strrep("\n", n - 1), source)),
    theme(
      plot.tag.position = c(1, 0),
      plot.tag = element_text(
        size = rel(0.95),
        hjust = 1,
        vjust = 0,
        face = "plain",
        margin = margin(r = classic_size * 1.9)
      )
    )
  )
}

# The classic dot: a filled circle with a dark outline, about 5.6pt across on a one-column chart. The thermometers of
# 2012-14 use these looks in this order: white in dark red, light blue in dark blue, white in dark blue.
classic_dot_looks <- list(
  fill = c("white", fg[["light blue"]], "white"),
  outline = c(fg[["dark red"]], fg[["dark blue"]], fg[["dark blue"]])
)
classic_dot_size <- 2.25
classic_dot <- function(mapping = NULL, data = NULL, size = classic_dot_size, stroke = 0.5, ...) {
  geom_point(mapping = mapping, data = data, shape = 21, size = size, stroke = stroke, ...)
}

# The thin black line along the top of a stacked area, over the total of the bands, which white rules part.
classic_stack_top <- function(x, y) {
  stat_summary(
    aes(x = .data[[x]], y = .data[[y]], group = 1),
    inherit.aes = FALSE,
    fun = sum,
    geom = "line",
    colour = "black",
    linewidth = 0.2
  )
}
