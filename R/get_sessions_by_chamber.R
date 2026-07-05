#' Get All Parliamentary Sessions by Chamber
#'
#' Retrieves all parliamentary sessions for a given chamber (Senate or Deputies).
#'
#' @param chamber Character. Use "S" for Senate or "D" for Deputies.
#'
#' @return A tibble with one row per session, including:
#' \describe{
#'   \item{session_id}{Unique identifier of the session}
#'   \item{chamber}{Chamber of the session}
#'   \item{session_date}{Date of the session}
#'   \item{start_time}{Start time of the session}
#'   \item{end_time}{End time of the session}
#'   \item{session_number}{Sequential number of the session}
#'   \item{parliamentary_term}{Legislative term}
#'   \item{session_type}{Session type (ordinary, extraordinary, etc.)}
#'   \item{app_url}{URL to the official record of the session}
#' }
#'
#' @examples
#' \dontrun{
#' senate_sessions <- get_sessions_by_chamber("S")
#' glimpse(senate_sessions)
#' }
#'
#' @export
get_sessions_by_chamber <- function(chamber) {
  url <- sprintf("https://datos.congreso.gov.py/opendata/api/data/sesion/camara/%s", chamber)
  resp <- httr::GET(url)
  httr::stop_for_status(resp)
  sessions <- httr::content(resp, as = "parsed", simplifyVector = TRUE)

  tibble::tibble(
    session_id = vapply(sessions, `[[`, numeric(1), "idSesion"),
    chamber = vapply(sessions, `[[`, character(1), "camaraSesion"),
    session_date = lubridate::dmy(vapply(sessions, `[[`, character(1), "fechaSesion")),
    start_time = vapply(sessions, `[[`, character(1), "horaInicio"),
    end_time = vapply(sessions, `[[`, character(1), "horaFin"),
    session_number = vapply(sessions, `[[`, character(1), "numeroSesion"),
    parliamentary_term = vapply(sessions, `[[`, character(1), "periodoParlamentario"),
    session_type = vapply(sessions, `[[`, character(1), "tipoSesion"),
    app_url = vapply(sessions, `[[`, character(1), "appURL")
  )
}
