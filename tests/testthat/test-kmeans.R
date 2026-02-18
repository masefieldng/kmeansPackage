test_that("run_kmeans returns correct object", {
  data <- matrix(rnorm(20), ncol = 2)
  result <- run_kmeans(data, 2)

  expect_true("kmeans" %in% class(result))
  expect_equal(length(result$cluster), nrow(data))
})

test_that("plot_kmeans runs without error", {
  data <- matrix(rnorm(20), ncol = 2)
  result <- run_kmeans(data, 2)

  expect_no_error(plot_kmeans(data, result))
})
