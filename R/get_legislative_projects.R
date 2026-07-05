#' Fetch Legislative Projects from Paraguayan Congress API
#'
#' This function retrieves legislative projects using the Open Data API.
#'
#' @param offset Integer. The pagination offset (default is 1).
#' @param limit Integer. Number of records to retrieve (default is 50).
#'
#' @return A data frame with legislative project metadata, with column names in English.
#'
#' @examples
#' \dontrun{
#' df <- get_legislative_projects(limit = 10)
#' glimpse(df)
#'
#' head(df$summary)
#' unique(df$project_origin)
#' }
#'
#' @export
get_legislative_projects <- function(offset = 1, limit = 50) {
  base_url <- "https://datos.congreso.gov.py/opendata/api/data/proyecto"

  resp <- httr2::request(base_url) %>%
    httr2::req_url_query(offset = offset, limit = limit) %>%
    httr2::req_perform()

  content <- httr2::resp_body_json(resp, simplifyVector = TRUE)
  df <- as.data.frame(content)

  # Rename columns to English
  df <- df %>%
    dplyr::rename(
      summary = "acapite",
      url = "appURL",
      stage_description = "descripcionEtapa",
      substage_description = "descripcionSubEtapa",
      project_status = "estadoProyecto",
      chamber_file = "expedienteCamara",
      submission_date = "fechaIngresoExpediente",
      project_id = "idProyecto",
      initiative = "iniciativa",
      project_origin = "origenProyecto",
      project_type = "tipoProyecto",
      urgency = "urgencia"
    )

  return(df)
}
