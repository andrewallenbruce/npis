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

library(npis)
library(bench)
library(ggplot2)
library(ggthemes)

x1 <- generate(1000L)
x2 <- generate(10000L)
x3 <- generate(100000L)
x4 <- generate(1000000L)

# identical(check_digit(x1), check_digit2(x1))

x <- mark(
  `v1:1K` = check_digit(x1),
  `v2:1K` = check_digit2(x1),
  `v1:10K` = check_digit(x2),
  `v2:10K` = check_digit2(x2),
  `v1:100K` = check_digit(x3),
  `v2:100K` = check_digit2(x3),
  `v1:1M` = check_digit(x4),
  `v2:1M` = check_digit2(x4),
  check = FALSE
)

summary(x)[, 1:9]
autoplot(x, type = "beeswarm") + theme_few()
