test_that("get_parliamentarians is exported and callable", {
  expect_true(is.function(get_parliamentarians))
  expect_equal(length(formals(get_parliamentarians)), 0)
})

test_that("get_parliamentarians returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  members <- skip_if_source_unreachable(get_parliamentarians())

  expect_s3_class(members, "tbl_df")
  expect_true(all(c("last_name", "first_name", "chamber") %in% names(members)))
})
