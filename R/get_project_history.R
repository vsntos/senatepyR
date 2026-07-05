#' Fetch Legislative Project Processing History
#'
#' This function retrieves the procedural history (tramitaciones) of a specific legislative project.
#'
#' @param project_id Integer. The ID of the legislative project.
#'
#' @return A tibble with the procedural stages the project has gone through.
#'
#' @examples
#' \dontrun{
#' history <- get_project_history(101629)
#' glimpse(history)
#' }
#'
#' @export
get_project_history <- function(project_id) {
  url <- paste0("https://datos.congreso.gov.py/opendata/api/data/proyecto/", project_id, "/tramitaciones")

  resp <- httr2::request(url) %>%
    httr2::req_perform()

  content <- httr2::resp_body_json(resp, simplifyVector = TRUE)
  df <- tibble::as_tibble(content)

  # Only rename if columns exist
  df <- df %>%
    dplyr::rename_with(~ gsub("camaraTramite", "chamber", .x)) %>%
    dplyr::rename_with(~ gsub("descripcionEtapa", "stage", .x)) %>%
    dplyr::rename_with(~ gsub("descripcionSubEtapa", "substage", .x)) %>%
    dplyr::rename_with(~ gsub("fechaTramite", "date", .x)) %>%
    dplyr::rename_with(~ gsub("numeroSesion", "session_number", .x)) %>%
    dplyr::rename_with(~ gsub("resultadoTramite", "result", .x)) %>%
    dplyr::rename_with(~ gsub("idTramitacion", "process_id", .x))

  return(df)
}
