test_that("FAD classes include drifting and anchored devices", {
  expect_true(all(c("DFAD", "AFAD") %in% fad_operation_levels()$code))
})

test_that("ambiguous FAD label is not guessed", {
  expect_equal(classify_fad_operation("FAD"), "UNK")
})

test_that("known labels classify conservatively", {
  expect_equal(
    classify_fad_operation(c("Drifting FAD", "Anchored FAD", "Free-school")),
    c("DFAD", "AFAD", "FSC")
  )
})

test_that("reviewed mapping can map source-specific codes", {
  map <- c(code1 = "DFAD", code2 = "AFAD")
  expect_equal(classify_fad_operation(c("code1", "code2"), map),
               c("DFAD", "AFAD"))
})
