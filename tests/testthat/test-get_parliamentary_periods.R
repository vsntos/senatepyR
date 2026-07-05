test_that("get_parliamentary_periods is exported and callable", {
  expect_true(is.function(get_parliamentary_periods))
  expect_equal(length(formals(get_parliamentary_periods)), 0)
})

test_that("get_parliamentary_periods returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  periods <- skip_if_source_unreachable(get_parliamentary_periods())

  expect_s3_class(periods, "tbl_df")
  expect_true(all(c("legislative_period", "parliamentary_period", "start_date") %in% names(periods)))
})
