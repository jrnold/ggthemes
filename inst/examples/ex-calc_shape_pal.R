# The seven shapes with a font-independent equivalent.
show_shapes(calc_shape_pal()(7))

# All thirteen need `unicode = TRUE`. geom_point_glyph() draws them from the
# font that ships with ggthemes, so they don't depend on the device font.
if (rlang::is_installed(c("systemfonts", "ragg"))) {
  library("ggplot2")
  shapes <- data.frame(x = 1:13, y = 1, shape = factor(1:13))
  p <- ggplot(shapes, aes(x, y, shape = shape)) +
    geom_point_glyph(size = 6) +
    scale_shape_calc(unicode = TRUE) +
    theme_void() +
    theme(legend.position = "none")
  ragg::agg_png(tempfile(fileext = ".png"), width = 640, height = 120)
  print(p)
  dev.off()
}
