test_that("get_parliamentarian is exported and callable", {
  expect_true(is.function(get_parliamentarian))
  expect_true("parliamentarian_id" %in% names(formals(get_parliamentarian)))
})

test_that("get_parliamentarian returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  senator <- skip_if_source_unreachable(get_parliamentarian(100081))

  expect_s3_class(senator, "tbl_df")
  expect_true(all(c("last_name", "first_name", "parliamentarian_id") %in% names(senator)))
})
