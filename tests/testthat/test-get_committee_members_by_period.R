test_that("get_committee_members_by_period is exported and callable", {
  expect_true(is.function(get_committee_members_by_period))
  expect_true(all(c("commission_id", "period_id") %in% names(formals(get_committee_members_by_period))))
})

test_that("get_committee_members_by_period returns expected structure (live)", {
  skip_on_cran()
  skip_if_offline()

  members <- skip_if_source_unreachable(get_committee_members_by_period(5, 17))

  expect_s3_class(members, "data.frame")
})
