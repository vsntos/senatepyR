test_that("get_commission_by_id is exported and callable", {
  expect_true(is.function(get_commission_by_id))
  expect_true("id_comision" %in% names(formals(get_commission_by_id)))
})

test_that("get_commission_by_id returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  commission <- skip_if_source_unreachable(get_commission_by_id(5))

  expect_s3_class(commission, "tbl_df")
  expect_equal(nrow(commission), 1)
})
