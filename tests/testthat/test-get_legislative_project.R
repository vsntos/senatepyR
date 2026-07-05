test_that("get_legislative_project is exported and callable", {
  expect_true(is.function(get_legislative_project))
  expect_true("project_id" %in% names(formals(get_legislative_project)))
})

test_that("get_legislative_project returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  project <- skip_if_source_unreachable(get_legislative_project(101629))

  expect_s3_class(project, "tbl_df")
  expect_true(all(c("summary", "url", "project_id") %in% names(project)))
})
