library(npis)
library(bench)
library(ggplot2)

x1 <- generate(1000L)
x2 <- generate(10000L)
x3 <- generate(100000L)
x4 <- generate(1000000L)
x5 <- generate(10000000L)

x <- mark(
  `1K` = npis:::npi2(x1),
  `10K` = npis:::npi2(x2),
  `100K` = npis:::npi2(x3),
  `1M` = npis:::npi2(x4),
  `10M` = npis:::npi2(x5),
  check = FALSE
)

summary(x)[, c(1, 3:8)]

autoplot(x, type = "beeswarm")

x <- npis:::npi2(x1)
x[x %% 10L %!=% get_luhn(x)]
x[x %% 10L %==% get_luhn(x)]

library(npis)
library(bench)
library(microbenchmark)
library(ggplot2)

x0 <- generate(100L, valid = TRUE)
x1 <- generate(1000L)
x2 <- generate(10000L)
x3 <- generate(100000L)
x4 <- generate(1000000L)

res <- microbenchmark::microbenchmark(
  luhn_check(x0),
  npis:::npi2(x0),
  times = 1000L
)
print(res)
boxplot(res, horizontal = TRUE)
autoplot(res)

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
