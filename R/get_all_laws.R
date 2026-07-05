#' Get All Laws
#'
#' Fetches the complete list of laws passed by the Paraguayan Congress.
#'
#' @return A tibble with columns:
#' \describe{
#'   \item{law_id}{Internal law identifier}
#'   \item{project_id}{ID of the originating project}
#'   \item{law_number}{Official law number}
#'   \item{promulgation_date}{Date the law was promulgated (Date)}
#'   \item{publication_date}{Date the law was published (Date)}
#'   \item{sanction_date}{Date the law was sanctioned (Date)}
#'   \item{promulgation_type}{Type of promulgation}
#'   \item{decree_observation}{Decree observation, if any}
#' }
#'
#' @examples
#' \dontrun{
#' all_laws <- get_all_laws()
#' glimpse(all_laws)
#' }
#'
#' @export
get_all_laws <- function() {
  url <- "https://datos.congreso.gov.py/opendata/api/data/ley"
  resp <- httr::GET(url)
  httr::stop_for_status(resp)

  data <- httr::content(resp, as = "parsed", simplifyVector = FALSE)

  purrr::map_dfr(data, function(law) {
    tibble::tibble(
      law_id             = law$idLey %||% NA_integer_,
      project_id         = law$idProyecto %||% NA_integer_,
      law_number         = law$numeroLey %||% NA_character_,
      promulgation_date  = lubridate::dmy(law$fechaPromulgacion %||% NA_character_),
      publication_date   = lubridate::dmy(law$fechaPublicacion %||% NA_character_),
      sanction_date      = lubridate::dmy(law$fechaSancion %||% NA_character_),
      promulgation_type  = law$tipoPromulgacion %||% NA_character_,
      decree_observation = law$observacionDecreto %||% NA_character_
    )
  })
}
