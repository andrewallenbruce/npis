library(slam)
x <- matrix(rep.int(1:9, 3), nrow = 9)
x
s <- slam::as.simple_triplet_matrix(x)
unclass(s)
row_sums(s)
row_sums(s, na.rm = TRUE)
col_sums(s)
col_sums(s, na.rm = TRUE)
M
ind <- which(e >= 1L, arr.ind = TRUE)
dimnames(ind) <- NULL
simple_triplet_matrix(
  ind[, 1L],
  ind[, 2L],
  M[ind],
  nrow = nrow(x),
  ncol = ncol(x),
  dimnames = dimnames(x)
)

# i = column index
# j = row index
# v = values
x
str(s)
s$v[s$j %% 2L != 0L]

s$v[s$j %% 2L != 0L] <- minus_nine(s$v[s$j %% 2L != 0L] * 2L)
ss <- slam::row_sums(s) + 24L
ss <- as.integer(cheapr::ceiling_(ss / 10L) * 10L - ss)

x

x <- open_rdz(1)


x <- explode(generate() %/% 10L)
vctrs::vec_split(x, vctrs::vec_rep_each(1:10, 9L))

slam::simple_triplet_matrix(
  i = vctrs::vec_rep(seq(vctrs::vec_size(x)), vctrs::vec_size(x)),
  j = vctrs::vec_rep_each(1:9, vctrs::vec_size(x)),
  v = explode(x %/% 10L)
)

M <- matrix(
  explode(x %/% 10L),
  nrow = vctrs::vec_size(x),
  ncol = 9L,
  byrow = TRUE
)
unclass(slam::as.simple_triplet_matrix(M))

x <- generate()

# unclass(slam::as.simple_triplet_matrix(M))
x <- triplet_matrix(x)
x$v[c(1, 11, 21, 31, 41, 51, 61, 71, 81)]
tm$v[tm$j %% 2L != 0L] <- minus_nine(x$v[x$j %% 2L != 0L] * 2L)
vctrs::vec_split(tm$v, tm$j)
M

matrix(
  explode(x %/% 10L),
  nrow = vctrs::vec_size(x),
  ncol = 9L
)

#' @noRd
check_digit2 <- function(x, call = rlang::current_env()) {
  if (!all_in_range(x)) {
    cli::cli_abort(
      "All input must be 10 digits",
      call = call
    )
  }

  triplet_matrix <- function(x) {
    x <- generate()
    n <- vctrs::vec_size(x)
    v <- list(
      x = explode(x %/% 10L),
      i = vctrs::vec_rep(seq(9L), n),
      j = vctrs::vec_rep_each(seq(n), 9L)
    )
    i <- v$i %% 2L == 1L
    v$v[i] <- minus_nine(v$v[i] * 2L)
    v$x <- collapse::fsum(vctrs::vec_split(v$v, v$j)$val) + 24L
    as.integer(cheapr::ceiling_(v$x / 10L) * 10L - v$x)
  }
}

#' @noRd
explode2 <- function(x) {
  as.integer(
    unlist_(
      collapse::t_list(
        strsplit(
          as.character(x),
          split = "",
          fixed = TRUE
        )
      )
    )
  )
}

#' @noRd
minus_nine <- function(x) {
  cheapr::if_else_(x > 9L, x - 9L, x)
}
