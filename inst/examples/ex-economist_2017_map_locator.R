if (requireNamespace("maps", quietly = TRUE)) {
  library("ggplot2")

  world <- map_data("world")
  congo <- map_data("world", region = "Democratic Republic of the Congo")

  ## A locator on its own, for Africa, with a box where the main map is
  economist_2017_map_locator(
    world,
    focus = congo,
    box = c(12, 32, -12, 4),
    xlim = c(-20, 55),
    ylim = c(-36, 38),
    orientation = "portrait"
  )

  ## And on a map, at the guide's size in the corner
  ggplot(congo, aes(long, lat, group = group)) +
    geom_polygon(fill = economist_2017_map_colour("focus 1.2"), colour = "white", linewidth = 0.2) +
    annotation_economist_2017_map_locator(
      world,
      focus = congo,
      box = c(12, 32, -12, 4),
      xlim = c(-20, 55),
      ylim = c(-36, 38)
    ) +
    coord_quickmap() +
    theme_economist_2017_map("sea")
}
