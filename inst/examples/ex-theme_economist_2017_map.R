if (requireNamespace("maps", quietly = TRUE)) {
  library("ggplot2")

  states <- map_data("state")
  murder <- data.frame(region = tolower(rownames(USArrests)), murder = USArrests$Murder)
  states <- merge(states, murder, by = "region")
  states <- states[order(states$order), ]

  p <- ggplot(states, aes(long, lat, group = group, fill = cut_number(murder, 6))) +
    geom_polygon(colour = "white", linewidth = 0.2) +
    coord_quickmap() +
    scale_fill_economist_2017_map_d("red") +
    labs(
      title = "Murder most foul",
      subtitle = "Arrests for murder per 100,000 residents, 1973",
      caption = "Source: McNeil, D. R. (1977)",
      fill = NULL
    )

  ## A data-led map of one country on white, with the red tab and rule
  economist_2017_chart(p + theme_economist_2017_map("white"), "web")

  ## On the sea, with a key box
  p + theme_economist_2017_map("sea")
}
