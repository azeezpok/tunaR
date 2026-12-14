test_that("all five tuna RFMOs are represented", {
  x <- list_rfmos()
  expect_equal(nrow(x), 5L)
  expect_setequal(x$rfmo, c("IOTC", "ICCAT", "WCPFC", "IATTC", "CCSBT"))
})

test_that("data domains include FAD and core science", {
  x <- list_datasets()
  expect_true(all(c("nominal_catch", "catch_effort", "size_frequency",
                    "biological_morphometric", "stock_assessment",
                    "fad_catch", "fad_buoy_tracking") %in% x))
})

test_that("source registry includes GTA separately", {
  expect_true("GTA" %in% rfmo_sources()$rfmo)
})
