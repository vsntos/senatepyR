#' Retrieve All Bills Discussed in a Session
#'
#' Fetches all legislative projects discussed during a specified parliamentary session.
#'
#' @param session_id Integer. Session ID.
#'
#' @return A tibble with project details.
#'
#' @examples
#' \dontrun{
#' get_session_projects(101194)
#' }
#' @export
get_session_projects <- function(session_id) {
  url <- sprintf("https://datos.congreso.gov.py/opendata/api/data/sesion/%s/proyectos", session_id)
  response <- httr::GET(url)
  httr::stop_for_status(response)
  data <- httr::content(response, as = "parsed", simplifyVector = FALSE)

  if (!"proyectos" %in% names(data)) {
    warning("No 'proyectos' key in response.")
    return(tibble::tibble())
  }

  purrr::map_dfr(data$proyectos, function(p) {
    tibble::tibble(
      project_id = p$idProyecto %||% NA_integer_,
      chamber_origin = p$origenProyecto %||% NA_character_,
      type = p$tipoProyecto %||% NA_character_,
      status = p$estadoProyecto %||% NA_character_,
      stage_description = p$descripcionEtapa %||% NA_character_,
      substage_description = p$descripcionSubEtapa %||% NA_character_,
      initiative = p$iniciativa %||% NA_character_,
      entry_date = tryCatch(lubridate::dmy(p$fechaIngresoExpediente), error = function(e) as.Date(NA)),
      url = p$appURL %||% NA_character_
    )
  })
}
