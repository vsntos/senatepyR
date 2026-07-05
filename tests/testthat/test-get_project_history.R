test_that("get_project_history is exported and callable", {
  expect_true(is.function(get_project_history))
  expect_true("project_id" %in% names(formals(get_project_history)))
})

test_that("get_project_history returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  history <- skip_if_source_unreachable(get_project_history(101629))

  expect_s3_class(history, "tbl_df")
})
