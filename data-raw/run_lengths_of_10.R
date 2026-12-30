check_digit(1000000000L)
check_digit(2000000000L)
check_digit(1999999992L)

library(collapse)
x <- cheapr::sequence_(size = 100000000L, from = 1000000004L)
x <- cheapr::c_(1000000000:1000000003, x)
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

dt <- cheapr::fast_df(
  .args = list(
    x = x[1:10000],
    i = i[1:10000],
    d = d[1:10000]
  )
)

dt$v <- dt$i - dt$d
dt$N <- dt$x - dt$v
head(dt, 70)

vctrs::vec_run_sizes(d) |>
  vctrs::vec_count() |>
  head(50)

vctrs::vec_count(d)
vctrs::vec_count(d[1:10000])
# The check digit appears to follow this repeating pattern, in runs of 10
# Even numbers: 4-2-0-8-6 | Odd numbers: 3-1-9-7-5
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
