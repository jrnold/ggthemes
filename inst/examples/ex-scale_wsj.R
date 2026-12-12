library(ggplot2)

ggplot(mtcars, aes(x = wt, y = mpg, colour = factor(gear))) +
  geom_point(size = 3) +
  scale_colour_wsj("categorical")

ggplot(mtcars, aes(x = factor(cyl), fill = factor(gear))) +
  geom_bar() +
  scale_fill_wsj("categorical") +
  theme_wsj()
