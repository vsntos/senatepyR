test_that("get_legislative_projects is exported and callable", {
  expect_true(is.function(get_legislative_projects))
  expect_true(all(c("offset", "limit") %in% names(formals(get_legislative_projects))))
})

test_that("get_legislative_projects returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  projects <- skip_if_source_unreachable(get_legislative_projects(limit = 10))

  expect_s3_class(projects, "data.frame")
  expect_true(all(c("summary", "url", "project_id") %in% names(projects)))
})
