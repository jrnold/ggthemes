# The eight shapes with a font-independent equivalent.
show_shapes(tableau_shape_pal()(8))

# All ten need `unicode = TRUE`. geom_point_glyph() draws them from the font
# that ships with ggthemes, so they don't depend on the device font.
if (rlang::is_installed(c("systemfonts", "ragg"))) {
  library("ggplot2")
  shapes <- data.frame(x = 1:10, y = 1, shape = factor(1:10))
  p <- ggplot(shapes, aes(x, y, shape = shape)) +
    geom_point_glyph(size = 6) +
    scale_shape_tableau(unicode = TRUE) +
    theme_void() +
    theme(legend.position = "none")
  ragg::agg_png(tempfile(fileext = ".png"), width = 640, height = 120)
  print(p)
  dev.off()
}

# Arrows, signs and pictographs have no base pch, so those palettes need
# `unicode = TRUE`. The font from `register_shapes_font()` draws the arrows at
# a common size.
if (rlang::is_installed(c("systemfonts", "ragg"))) {
  library("ggplot2")
  family <- register_shapes_font()
  directions <- data.frame(x = 1:8, y = 1, direction = factor(1:8))
  p <- ggplot(directions, aes(x, y, shape = direction)) +
    geom_point(size = 8) +
    scale_shape_tableau("arrows", unicode = TRUE) +
    theme_void() +
    theme(legend.position = "none")
  ragg::agg_png(tempfile(fileext = ".png"), width = 640, height = 160)
  print(p, vp = grid::viewport(gp = grid::gpar(fontfamily = family)))
  dev.off()
}
