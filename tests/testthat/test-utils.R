test_that("returns named numeric vector", {
  lambda <- 5
  probs <- poisson_probabilities(lambda)

  expect_type(probs, "double")
  expect_true(is.numeric(probs))
  expect_true(!is.null(names(probs)))
})

test_that("names are consecutive integers starting at 0", {
  lambda <- 5
  probs <- poisson_probabilities(lambda)

  depth_values <- as.integer(names(probs))
  expect_identical(depth_values, 0:max(depth_values))
})

test_that("probabilities match dpois exactly on support", {
  lambda <- 5
  probs <- poisson_probabilities(lambda)

  depth_values <- as.integer(names(probs))
  expected <- stats::dpois(depth_values, lambda = lambda)

  expect_equal(unname(probs), expected, tolerance = 1e-15)
})

test_that("probabilities sum close to 1", {
  lambda <- 5
  probs <- poisson_probabilities(lambda)

  expect_gt(sum(probs), 0.999)
})

test_that("lambda = 0 handled correctly", {
  probs <- poisson_probabilities(0)

  expect_identical(names(probs), "0")
  expect_equal(unname(probs), 1)
})

test_that("negative lambda throws informative error", {
  expect_error(
    poisson_probabilities(-1),
    "lambda can NOT be negative"
  )
})


test_that("lambda must be numeric", {
  expect_error(
    poisson_probabilities("5"),
    "lambda must be numeric"
  )
})

test_that("lambda must be length 1", {
  expect_error(
    poisson_probabilities(c(1, 2)),
    "lambda must be length 1"
  )
})

test_that("lambda must not be NA", {
  expect_error(
    poisson_probabilities(NA_real_),
    "lambda must not be NA"
  )
})

test_that("lambda can NOT be negative", {
  expect_error(
    poisson_probabilities(-1),
    "lambda can NOT be negative"
  )
})
