#' Fetch Current Members of a Specific Chamber
#'
#' This function retrieves metadata for current parliamentarians of the specified chamber.
#'
#' @param chamber Character. Either "S" for Senate or "D" for Deputies.
#'
#' @return A tibble with data about the parliamentarians of the selected chamber.
#'
#' @examples
#' \dontrun{
#' senators <- get_parliamentarians_by_chamber("S")
#' deputies <- get_parliamentarians_by_chamber("D")
#' }
#'
#' @export
get_parliamentarians_by_chamber <- function(chamber = "S") {
  url <- paste0("https://datos.congreso.gov.py/opendata/api/data/parlamentario/camara/", chamber)

  resp <- httr2::request(url) %>%
    httr2::req_perform()

  content <- httr2::resp_body_json(resp, simplifyVector = TRUE)

  df <- tibble::as_tibble(content) %>%
    dplyr::rename(
      last_name = "apellidos",
      first_name = "nombres",
      chamber = "camaraParlamentario",
      political_party = "partidoPolitico",
      coalition = "bancada",
      legislative_period = "periodoLegislativo",
      district = "departamento",
      role = "cargoBancada",
      email = "emailParlamentario",
      phone = "telefonoParlamentario",
      profile_url = "appURL",
      photo_url = "fotoURL",
      parliamentarian_id = "idParlamentario",
      member_type = "tipoParlamentario"
    )

  return(df)
}
