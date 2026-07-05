#' List All Parliamentary Periods
#'
#' This function retrieves all parliamentary periods from the Paraguayan Congress open data API.
#'
#' @return A tibble with details about each parliamentary and legislative period, including start and end dates.
#' @export
#'
#' @examples
#' \dontrun{
#' get_parliamentary_periods()
#' }
get_parliamentary_periods <- function() {
  url <- "https://datos.congreso.gov.py/opendata/api/data/periodo"
  resp <- httr::GET(url)
  httr::stop_for_status(resp)
  data <- httr::content(resp, as = "parsed", simplifyVector = TRUE)

  tibble::tibble(
    id_legislative_period = data$idPeriodoLegislativo,
    id_parliamentary_period = data$idPeriodoParlamentario,
    legislative_period = data$periodoLegislativo,
    parliamentary_period = data$periodoParlamentario,
    start_date = lubridate::dmy(data$fechaInicio),
    end_date = lubridate::dmy(data$fechaTermino)
  )
}
