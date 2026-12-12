library(ggplot2)
pmi <- data.frame(
  month = seq(as.Date("2011-01-01"), by = "month", length.out = 20),
  index = c(
    54.5,
    51.7,
    51.8,
    51.8,
    51.6,
    50.1,
    49.3,
    49.9,
    49.9,
    51,
    47.7,
    48.7,
    48.8,
    49.6,
    48.3,
    48.7,
    48.4,
    49.3,
    48.5,
    47.8
  )
)
p <- ggplot(pmi, aes(month, index)) +
  geom_wsj_threshold(threshold = 50) +
  geom_hline(yintercept = 50) +
  geom_line() +
  theme_wsj()
p

# Label the two sides with a direction bar
p +
  geom_wsj_direction_bar(50, side = "left", offset = 22) +
  coord_cartesian(clip = "off") +
  theme(plot.margin = margin(12, 12, 12, 30))
