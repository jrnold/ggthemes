library("ggplot2")

pts <- data.frame(
  x = c(1, 2, 3),
  y = c(1, 1, 1),
  label = c("ECB announces QE", "ECB announces\nQE beginning", "Done")
)
ggplot(pts, aes(x, y, label = label)) +
  geom_label_economist_2017_map(
    fill = economist_2017_map_colour("orange"),
    stem = 24
  ) +
  xlim(0, 4) +
  ylim(0, 3) +
  theme_economist_2017_map("white")
