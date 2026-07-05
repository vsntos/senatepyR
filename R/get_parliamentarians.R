#' Fetch All Current Members of Parliament
#'
#' This function retrieves metadata for all current members of both chambers (Senate and Deputies).
#'
#' @return A tibble with personal and political information of current parliamentarians.
#'
#' @examples
#' \dontrun{
#' members <- get_parliamentarians()
#' glimpse(members)
#' }
#'
#' @export
get_parliamentarians <- function() {
  url <- "https://datos.congreso.gov.py/opendata/api/data/parlamentario"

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
