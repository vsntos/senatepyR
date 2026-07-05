#' Run a live-network expression, skipping the test if the source is
#' unreachable (network error, HTTP error, timeout) rather than failing.
#' Government open-data endpoints can be intermittently blocked or down;
#' CRAN policy requires tests to skip rather than fail when a third-party
#' resource is unavailable.
skip_if_source_unreachable <- function(expr) {
  result <- tryCatch(
    suppressWarnings(list(value = force(expr))),
    error = function(e) {
      testthat::skip(paste("Congress source unreachable:", conditionMessage(e)))
    }
  )
  result$value
}
