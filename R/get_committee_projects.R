#' Get Projects Studied by a Congressional Committee
#'
#' This function retrieves all legislative projects that have been studied by a specified congressional committee.
#'
#' @param id Numeric or character. The unique ID of the committee.
#'
#' @return A tibble containing projects (bills) studied by the committee, including project ID, title, state, origin, initiative, and commission assignments.
#'
#' @examples
#' \dontrun{
#' # Get projects studied by the Constitutional Affairs Committee (ID 5)
#' projects <- get_committee_projects(5)
#' head(projects)
#' }
#'
#' @export
get_committee_projects <- function(id) {
  url <- paste0("https://datos.congreso.gov.py/opendata/api/data/comision/", id, "/proyectos")
  resp <- httr::GET(url)
  httr::stop_for_status(resp)

  data <- httr::content(resp, as = "parsed", simplifyVector = TRUE)

  tibble::tibble(data$proyectos) %>%
    dplyr::rename(
      id = "idProyecto",
      title = "acapite",
      chamber_file = "expedienteCamara",
      received_at = "fechaIngresoExpediente",
      stage = "descripcionEtapa",
      substage = "descripcionSubEtapa",
      status = "estadoProyecto",
      initiative = "iniciativa",
      origin = "origenProyecto",
      type = "tipoProyecto",
      urgency = "urgencia",
      commissions = "giradosComision",
      url = "appURL"
    )
}
