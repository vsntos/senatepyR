test_that("get_committee_projects is exported and callable", {
  expect_true(is.function(get_committee_projects))
  expect_true("id" %in% names(formals(get_committee_projects)))
})

test_that("get_committee_projects returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  projects <- skip_if_source_unreachable(get_committee_projects(5))

  expect_s3_class(projects, "data.frame")
})
