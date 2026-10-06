if (requireNamespace("maps", quietly = TRUE)) {
  library("ggplot2")

  ## The states of the northeast in a focus colour, and the rest in the land colour
  states <- map_data("state")
  focus <- c(
    "new york",
    "pennsylvania",
    "new jersey",
    "connecticut",
    "massachusetts",
    "vermont",
    "new hampshire",
    "maine",
    "rhode island"
  )

  ggplot(states, aes(long, lat, group = group, fill = region %in% focus)) +
    geom_polygon(colour = "white", linewidth = 0.2) +
    coord_quickmap() +
    scale_fill_manual(
      values = unname(economist_2017_map_colour(c("land", "focus 1.2"))),
      guide = "none"
    ) +
    theme_economist_2017_map("sea")

  ## Categories in the guide's highlight colours
  cities <- data.frame(
    long = c(-74, -87.6, -118.2, -95.4, -122.3, -80.2),
    lat = c(40.7, 41.9, 34.1, 29.8, 47.6, 25.8),
    region = c("Northeast", "Midwest", "West", "South", "West", "South")
  )
  ggplot() +
    geom_polygon(
      data = states,
      aes(long, lat, group = group),
      fill = economist_2017_map_colour("land"),
      colour = "white",
      linewidth = 0.2
    ) +
    geom_point(data = cities, aes(long, lat, colour = region), size = 2) +
    scale_colour_economist_2017_map() +
    coord_quickmap() +
    theme_economist_2017_map("sea")
}
