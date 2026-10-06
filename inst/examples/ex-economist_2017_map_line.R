economist_2017_map_line("regional_border")
economist_2017_map_line("lake")

if (requireNamespace("maps", quietly = TRUE)) {
  library("ggplot2")

  states <- map_data("state")
  usa <- map_data("usa")

  ## A national border, over regional ones, on the guide's land colour
  ## (rlang::inject() splices the line's aesthetics into the layer.)
  ggplot() +
    rlang::inject(geom_polygon(
      data = states,
      aes(long, lat, group = group),
      fill = economist_2017_map_colour("land"),
      !!!economist_2017_map_line("regional_border")
    )) +
    rlang::inject(geom_path(
      data = usa,
      aes(long, lat, group = group),
      !!!economist_2017_map_line("national_border")
    )) +
    coord_quickmap() +
    theme_economist_2017_map("sea")
}
