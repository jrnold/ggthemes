economist_2017_map_icon("city")
economist_2017_map_icon("capital")

library("ggplot2")

cities <- data.frame(
  x = c(1, 2, 3),
  y = c(1, 2, 1),
  name = c("Town", "City", "Capital"),
  capital = c(FALSE, FALSE, TRUE)
)
ggplot(cities, aes(x, y)) +
  rlang::inject(geom_point(data = cities[!cities$capital, ], !!!economist_2017_map_icon("city"))) +
  rlang::inject(geom_point(
    data = cities[cities$capital, ],
    !!!economist_2017_map_icon("capital")
  )) +
  rlang::inject(geom_text(
    aes(label = name),
    hjust = 0,
    nudge_x = 0.1,
    !!!economist_2017_map_text("city")
  )) +
  xlim(0.5, 4) +
  theme_economist_2017_map("sea")
