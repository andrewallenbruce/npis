check_digit(1000000000L)
check_digit(2000000000L)
check_digit(1999999992L)

library(collapse)
x <- cheapr::sequence_(size = 100000000L, from = 1000000000L)
length(x) <- 100000000L
x[length(x)]
x - 1000000004L
"1_000_000_004"
"100_000_000"
"10_000_001"

i <- last_digit(x)
d <- check_digit(x)
i %!=% d |> length()
i %==% d |> length()

x <- cheapr::sequence_(size = 1000L, from = 1000000000L)
x <- x + 1000L
i <- last_digit(x)
d <- check_digit(x)
i %!=% d |> length()
i %==% d |> length()
dt <- cheapr::fast_df(
  .args = list(
    npi = x,
    i = i,
    d = d
  )
)
dt |> head()
dt$v <- dt$i - dt$d
# dt$N <- dt$npi - dt$v
head(dt, 100)
dt[dt$v == 0L, ]

vctrs::vec_run_sizes(d) |>
  vctrs::vec_count(sort = "location")
vctrs::vec_count(d, sort = "location")

cheapr::rep_each_(c(4L, 2L, 0L, 8L, 6L, 3L, 1L, 9L, 7L, 5L), 10L)
# The check digit appears to follow this repeating pattern, in runs of 10
# Even: 4-2-0-8-6 | Odd: 3-1-9-7-5
#
#      key    count
#   1    4 10000000
#   2    2 10000000
#   3    0 10000000
#   4    8 10000000
#   5    6 10000000
#   6    3 10000000
#   7    1 10000000
#   8    9 10000000
#   9    7 10000000
#   10   5 10000000
