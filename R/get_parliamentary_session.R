#' Get Parliamentary Session by ID
#'
#' Retrieves detailed information about a specific parliamentary session in Paraguay.
#'
#' @param session_id Integer. The ID of the session to retrieve.
#'
#' @return A tibble containing:
#' \describe{
#'   \item{session_id}{Unique session identifier}
#'   \item{chamber}{Chamber where the session took place}
#'   \item{session_date}{Date of the session}
#'   \item{start_time}{Start time of the session}
#'   \item{end_time}{End time of the session}
#'   \item{session_number}{Sequential number of the session}
#'   \item{parliamentary_term}{Legislative term}
#'   \item{session_type}{Type of session (e.g., ordinary or extraordinary)}
#'   \item{app_url}{URL to the public record of the session}
#' }
#'
#' @examples
#' \dontrun{
#' session <- get_parliamentary_session(101194)
#' print(session)
#' }
#'
#' @export
get_parliamentary_session <- function(session_id) {
  url <- sprintf("https://datos.congreso.gov.py/opendata/api/data/sesion/%s", session_id)
  resp <- httr::GET(url)
  httr::stop_for_status(resp)

  session_data <- httr::content(resp, as = "parsed", simplifyVector = TRUE)

  tibble::tibble(
    session_id = session_data$idSesion,
    chamber = session_data$camaraSesion,
    session_date = lubridate::dmy(session_data$fechaSesion),
    start_time = session_data$horaInicio,
    end_time = session_data$horaFin,
    session_number = session_data$numeroSesion,
    parliamentary_term = session_data$periodoParlamentario,
    session_type = session_data$tipoSesion,
    app_url = session_data$appURL
  )
}
