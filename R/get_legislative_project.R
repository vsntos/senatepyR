#' Fetch a Specific Legislative Project by ID
#'
#' This function retrieves detailed information about a specific legislative project.
#'
#' @param project_id Integer. The ID of the legislative project.
#'
#' @return A one-row tibble with metadata about the legislative project.
#'
#' @examples
#' \dontrun{
#' project <- get_legislative_project(101629)
#' glimpse(project)
#' }
#'
#' @export
get_legislative_project <- function(project_id) {
  url <- paste0("https://datos.congreso.gov.py/opendata/api/data/proyecto/", project_id)

  resp <- httr2::request(url) %>%
    httr2::req_perform()

  content <- httr2::resp_body_json(resp, simplifyVector = TRUE)

  names(content) <- c(
    "summary", "url", "stage_description", "substage_description",
    "project_status", "chamber_file", "submission_date", "committees",
    "project_id", "initiative", "project_origin", "project_type", "urgency"
  )

  return(tibble::as_tibble(content))
}
