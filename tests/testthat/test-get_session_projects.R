test_that("get_session_projects is exported and callable", {
  expect_true(is.function(get_session_projects))
  expect_true("session_id" %in% names(formals(get_session_projects)))
})

test_that("get_session_projects returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  projects <- skip_if_source_unreachable(get_session_projects(101194))

  expect_s3_class(projects, "data.frame")
})
