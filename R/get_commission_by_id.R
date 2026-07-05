#' Get a Specific Parliamentary Commission as a Tibble
#'
#' Retrieves detailed information about a specific commission from the Paraguayan Congress API by its ID,
#' and returns it as a single-row tibble.
#'
#' @param id_comision Integer. The ID of the commission.
#'
#' @return A tibble with one row and the following columns: appURL, appURLProyectos, camaraComision,
#' competenciaComision, email, esComisionActiva, idComision, informacionComision,
#' nombreComision, numeroComision, tipoComision.
#'
#' @examples
#' \dontrun{
#' commission <- get_commission_by_id(5)
#' glimpse(commission)
#' }
#'
#' @export
get_commission_by_id <- function(id_comision) {
  url <- paste0("https://datos.congreso.gov.py/opendata/api/data/comision/", id_comision)
  resp <- httr::GET(url)
  httr::stop_for_status(resp)

  content <- httr::content(resp, as = "text", encoding = "UTF-8")
  data <- jsonlite::fromJSON(content, flatten = TRUE)

  return(tibble::as_tibble(data))
}
