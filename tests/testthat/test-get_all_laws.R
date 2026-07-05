test_that("get_all_laws is exported and callable", {
  expect_true(is.function(get_all_laws))
  expect_equal(length(formals(get_all_laws)), 0)
})

test_that("get_all_laws returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  laws <- skip_if_source_unreachable(get_all_laws())

  expect_s3_class(laws, "tbl_df")
  expect_true(all(c("law_id", "project_id", "law_number", "promulgation_date") %in% names(laws)))
})
