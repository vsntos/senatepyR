#' Fetch Metadata of a Specific Parliamentarian
#'
#' This function retrieves detailed metadata for a single parliamentarian by ID.
#'
#' @param parliamentarian_id Integer. The unique ID of the parliamentarian.
#'
#' @return A one-row tibble with detailed information about the parliamentarian.
#'
#' @examples
#' \dontrun{
#' senator <- get_parliamentarian(100081)
#' glimpse(senator)
#' }
#'
#' @export
get_parliamentarian <- function(parliamentarian_id) {
  url <- paste0("https://datos.congreso.gov.py/opendata/api/data/parlamentario/", parliamentarian_id)

  resp <- httr2::request(url) %>%
    httr2::req_perform()

  content <- httr2::resp_body_json(resp, simplifyVector = TRUE)

  names(content) <- c(
    "last_name", "profile_url", "coalition", "chamber",
    "role", "district", "email", "photo_url",
    "parliamentarian_id", "first_name", "political_party",
    "legislative_period", "phone", "member_type"
  )

  return(tibble::as_tibble(content))
}
