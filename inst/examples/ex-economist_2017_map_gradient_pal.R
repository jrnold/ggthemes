library("scales")

## The six steps of a ramp, and any number of classes picked from them
show_col(economist_2017_map_steps_pal("green")(6))
show_col(economist_2017_map_steps_pal("green")(3))

## Two hues for data that diverge, twelve steps
show_col(economist_2017_map_steps_pal("blue_red")(12))

## A smooth gradient for continuous data
show_col(economist_2017_map_gradient_pal("yellow_blue")(seq(0, 1, length.out = 6)))

if (requireNamespace("maps", quietly = TRUE)) {
  library("ggplot2")

  states <- map_data("state")
  murder <- data.frame(region = tolower(rownames(USArrests)), murder = USArrests$Murder)
  states <- merge(states, murder, by = "region")
  states <- states[order(states$order), ]

  p <- ggplot(states, aes(long, lat, group = group, fill = cut_number(murder, 6))) +
    geom_polygon(colour = "white", linewidth = 0.2) +
    coord_quickmap() +
    labs(fill = "Murders per 100,000") +
    theme_economist_2017_map("white")

  ## Classes, as the guide draws them, and a continuous gradient
  p + scale_fill_economist_2017_map_d("red")
  p + aes(fill = murder) + scale_fill_economist_2017_map_c("red")
}
