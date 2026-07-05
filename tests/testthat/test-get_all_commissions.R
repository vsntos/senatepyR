test_that("get_all_commissions is exported and callable", {
  expect_true(is.function(get_all_commissions))
  expect_equal(length(formals(get_all_commissions)), 0)
})

test_that("get_all_commissions returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  commissions <- skip_if_source_unreachable(get_all_commissions())

  expect_s3_class(commissions, "tbl_df")
  expect_true(all(c("commission_id", "name", "chamber", "type") %in% names(commissions)))
})
