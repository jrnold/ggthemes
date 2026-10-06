economist_2017_map_text("river")

library("ggplot2")

labels <- data.frame(
  x = 1,
  y = 5:1,
  label = c("Kinshasa", "Katanga", "Congo", "Lake Tanganyika", "Atlantic Ocean"),
  type = c("capital", "area", "river", "sea", "ocean")
)
p <- ggplot(labels, aes(x, y)) + xlim(0.9, 1.6) + theme_economist_2017_map("white")
for (i in seq_len(nrow(labels))) {
  p <- p +
    rlang::inject(geom_text(
      data = labels[i, ],
      aes(label = economist_2017_map_label(label, type)),
      hjust = 0,
      !!!economist_2017_map_text(labels$type[i], base_size = 20)
    ))
}
p
