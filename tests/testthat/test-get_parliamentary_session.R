test_that("get_parliamentary_session is exported and callable", {
  expect_true(is.function(get_parliamentary_session))
  expect_true("session_id" %in% names(formals(get_parliamentary_session)))
})

test_that("get_parliamentary_session returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  session <- skip_if_source_unreachable(get_parliamentary_session(101194))

  expect_s3_class(session, "tbl_df")
  expect_true(all(c("session_id", "chamber", "session_date") %in% names(session)))
})
