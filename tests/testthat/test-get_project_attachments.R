test_that("get_project_attachments is exported and callable", {
  expect_true(is.function(get_project_attachments))
  expect_true("project_id" %in% names(formals(get_project_attachments)))
})

test_that("get_project_attachments returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  attachments <- skip_if_source_unreachable(get_project_attachments(101629))

  expect_s3_class(attachments, "data.frame")
})
