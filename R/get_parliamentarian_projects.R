#' Fetch Legislative Projects by Parliamentarian
#'
#' This function retrieves legislative projects authored or sponsored by a specific parliamentarian.
#'
#' @param parliamentarian_id Integer. The ID of the parliamentarian.
#'
#' @return A tibble with metadata of legislative projects, including fields such as project ID, type, status, stage, entry date, and URL.
#'
#' @examples
#' \dontrun{
#' # Example: Fetch projects by senator Mario Abdo Benitez
#' projects <- get_parliamentarian_projects(100081)
#' glimpse(projects)
#' }
#'
#' @export
get_parliamentarian_projects <- function(parliamentarian_id) {
  base_url <- "https://datos.congreso.gov.py/opendata/api/data"
  endpoint <- sprintf("/parlamentario/%s/proyectos", parliamentarian_id)
  url <- paste0(base_url, endpoint)

  resp <- httr::GET(url)
  httr::stop_for_status(resp)

  data <- httr::content(resp, as = "parsed", encoding = "UTF-8")
  proyectos <- data$proyectos

  if (is.null(proyectos) || length(proyectos) == 0) {
    return(tibble::tibble())
  }

  df <- purrr::map_df(proyectos, ~tibble::tibble(
    project_id         = .x$idProyecto,
    status             = .x$estadoProyecto,
    type               = .x$tipoProyecto,
    stage              = .x$descripcionEtapa,
    sub_stage          = .x$descripcionSubEtapa,
    entry_date         = lubridate::dmy(.x$fechaIngresoExpediente),
    title_snippet      = .x$acapite,
    camara_reference   = .x$expedienteCamara,
    commission         = .x$giradosComision,
    origin             = .x$origenProyecto,
    urgency            = .x$urgencia,
    initiative_authors = .x$iniciativa,
    project_url        = .x$appURL
  ))

  return(df)
}
