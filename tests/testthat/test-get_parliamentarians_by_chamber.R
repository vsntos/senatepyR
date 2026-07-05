test_that("get_parliamentarians_by_chamber is exported and callable", {
  expect_true(is.function(get_parliamentarians_by_chamber))
  expect_true("chamber" %in% names(formals(get_parliamentarians_by_chamber)))
})

test_that("get_parliamentarians_by_chamber returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  senators <- skip_if_source_unreachable(get_parliamentarians_by_chamber("S"))

  expect_s3_class(senators, "tbl_df")
  expect_true(all(c("last_name", "first_name", "chamber") %in% names(senators)))
})
