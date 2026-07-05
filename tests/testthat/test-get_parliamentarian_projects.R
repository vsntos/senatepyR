test_that("get_parliamentarian_projects is exported and callable", {
  expect_true(is.function(get_parliamentarian_projects))
  expect_true("parliamentarian_id" %in% names(formals(get_parliamentarian_projects)))
})

test_that("get_parliamentarian_projects returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  projects <- skip_if_source_unreachable(get_parliamentarian_projects(100081))

  expect_s3_class(projects, "data.frame")
})
