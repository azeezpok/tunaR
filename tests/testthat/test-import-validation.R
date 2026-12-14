test_that("validation reports missing required columns", {
  x <- data.frame(year = 2020, catch = 100)
  result <- validate_rfmo_data(x, c("year", "species"))
  expect_false(result$valid)
  expect_equal(result$missing_required_columns, "species")
})
