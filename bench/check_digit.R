library(npis)
library(bench)
library(ggplot2)

x1 <- generate(1000L)
x2 <- generate(10000L)
x3 <- generate(100000L)
x4 <- generate(1000000L)

x <- mark(
  `1K` = check_digit(x1),
  `10K` = check_digit(x2),
  `100K` = check_digit(x3),
  `1M` = check_digit(x4),
  check = FALSE
)

summary(x)[, 1:9]
autoplot(x, type = "jitter")
