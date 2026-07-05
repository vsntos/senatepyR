test_that("get_sessions_by_chamber is exported and callable", {
  expect_true(is.function(get_sessions_by_chamber))
  expect_true("chamber" %in% names(formals(get_sessions_by_chamber)))
})

test_that("get_sessions_by_chamber returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  sessions <- skip_if_source_unreachable(get_sessions_by_chamber("S"))

  expect_s3_class(sessions, "tbl_df")
  expect_true(all(c("session_id", "chamber", "session_date") %in% names(sessions)))
})
