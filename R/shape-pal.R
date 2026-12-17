#' Build a shape palette from a shape table
#'
#' The shared constructor behind every ggthemes shape palette. A shape table
#' carries two pch columns: `pch`, the font-independent base pch, which is `NA`
#' where the shape has no base equivalent, and `pch_unicode`, the negative
#' glyph pch that asks the device font for a codepoint.
#'
#' Truncation needs no special case. `NA` in `pch` *is* the "no font-independent
#' equivalent" signal, so the safe `max_n` is just the number of shapes that
#' survive the mapping.
#'
#' @param shapes A shape table from `ggthemes_data`.
#' @param unicode If `TRUE`, return the Unicode glyph pch instead of base pch.
#' @noRd
new_shape_pal <- function(shapes, unicode = FALSE) {
  check_unicode(unicode, call = rlang::caller_env())
  values <- shapes[[if (unicode) "pch_unicode" else "pch"]]
  values <- unname(values[!is.na(values)])
  max_n <- length(values)
  # The font check waits for the first call, which ggplot2 makes when the plot
  # is built, so that `register_shapes_font()` or `geom_point_glyph()` anywhere
  # in the plot's code counts, not only when it comes before the scale.
  font_checked <- !unicode
  f <- function(n) {
    if (!font_checked) {
      font_checked <<- TRUE
      warn_shape_font(shapes)
    }
    check_pal_n(n, max_n)
    values[seq_len(n)]
  }
  attr(f, "max_n") <- max_n
  f
}

# Font-coverage probes, keyed by font family and the characters probed. Probing
# costs a font match plus a glyph lookup per character, and a palette may be
# constructed more than once while a single plot is drawn.
shape_font_cache <- new.env(parent = emptyenv())

#' The font family a negative pch will be looked up in
#'
#' `""` means the device default. It is also the answer when no device is open,
#' as when a palette is called outside a plot.
#' Querying `grid` would open the default device as a side effect, so the null
#' device is short-circuited instead.
#'
#' Note that R exposes no way to read back a device's own `family=`: after
#' `png(family = "Times")` both `par("family")` and grid's `fontfamily` are
#' still `""`. So this returns `""` in almost every real call, and the probe
#' below measures whatever `""` resolves to. That is the right guess for a
#' default-font session and wrong for a session that set a family; the warning
#' text says which font it actually measured so the guess is visible.
#' @noRd
current_font_family <- function() {
  if (grDevices::dev.cur() == 1L) {
    return("")
  }
  grid::get.gpar("fontfamily")[["fontfamily"]]
}

#' Warn when the device font cannot draw a palette's glyphs
#'
#' R draws a negative pch by asking the font for that codepoint. A font that
#' lacks the glyph renders a blank box with no error, so a plot can be silently
#' wrong. `systemfonts::glyph_info()` reports glyph index 0 for a codepoint the
#' font does not cover, which is a direct measurement rather than the locale
#' guess it replaces.
#'
#' The check runs the first time the palette is called, usually while the plot
#' is built and before any viewport sets a font family. It probes the default
#' device family: the right guess, but a guess.
#' @noRd
warn_shape_font <- function(shapes) {
  # Locale and glyph coverage are independent failure modes, so both are
  # checked rather than one standing in for the other. A UTF-8 session can
  # still meet a font with no glyph, and a font with full coverage still hits
  # `mbcsToSbcs` on a non-UTF-8 session. Because `systemfonts` ships with
  # `ragg`, making these alternatives would drop the locale check on the
  # common path.
  warn_unicode_pch(shapes[["pch_unicode"]])
  if (!rlang::is_installed("systemfonts", version = "1.1.0")) {
    return(invisible(NULL))
  }
  ensure_shapes_font_registered()
  characters <- shapes[["character"]]
  # Points take their font from the device or a viewport, and a palette is
  # called before a viewport is in place, so it cannot see the font the plot
  # will be drawn with. Calling `register_shapes_font()` or
  # `geom_point_glyph()` is the one signal available that it will be the
  # shapes font.
  if (shapes_font_in_use() && !length(cached_missing_glyphs(characters, shapes_font_family))) {
    return(invisible(NULL))
  }
  family <- current_font_family()
  missing <- cached_missing_glyphs(characters, family)
  if (!length(missing)) {
    return(invisible(NULL))
  }
  # `family` is `""` in almost every call (see `current_font_family()`), and
  # interpolating that prints a bare `("")` at the reader.
  measured <- if (nzchar(family)) {
    "The current device font ({.val {family}})"
  } else {
    "The default device font"
  }
  cli::cli_warn(c(
    paste0(
      measured,
      " lacks glyphs for ",
      "{length(missing)} of {length(characters)} shapes in this palette: ",
      "{paste(missing, collapse = ' ')}"
    ),
    "i" = "These will render as blank boxes.",
    # The font has to be set on the *device*: `geom_point()` draws points
    # through `gg_par()`, which sets no `fontfamily`, so a ggplot2 theme's
    # `base_family` does not reach them. `ragg::agg_png()` takes no `family`
    # argument at all.
    "i" = paste0(
      "Set the device's font family to one with wider symbol coverage, e.g. ",
      "{.code png(family = \"DejaVu Sans\")} or ",
      "{.code cairo_pdf(family = \"DejaVu Sans\")}."
    ),
    "i" = paste0(
      "Or draw the points with {.fn geom_point_glyph}, which uses the font that ships with ggthemes ",
      "and has most of these shapes at a common size: see {.code ?register_shapes_font}."
    ),
    "i" = "Or use {.code unicode = FALSE} for font-independent base pch shapes."
  ))
}

check_unicode <- function(unicode, call = rlang::caller_env()) {
  if (!rlang::is_bool(unicode)) {
    cli::cli_abort(
      "{.arg unicode} must be {.code TRUE} or {.code FALSE}, not {.obj_type_friendly {unicode}}.",
      call = call
    )
  }
  invisible(unicode)
}

cached_missing_glyphs <- function(characters, family) {
  key <- paste0(family, "\r", paste(characters, collapse = ""))
  missing <- shape_font_cache[[key]]
  if (is.null(missing)) {
    missing <- missing_glyphs(characters, family)
    shape_font_cache[[key]] <- missing
  }
  missing
}

#' Characters the font does not cover
#'
#' `systemfonts::glyph_info()` returns glyph index 0 for an uncovered codepoint.
#' @noRd
missing_glyphs <- function(characters, family) {
  font <- systemfonts::match_fonts(family)
  info <- systemfonts::glyph_info(
    characters,
    path = font[["path"]],
    index = font[["index"]]
  )
  characters[is.na(info[["index"]]) | info[["index"]] == 0]
}
