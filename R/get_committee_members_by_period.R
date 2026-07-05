#' Get Members of a Parliamentary Committee in a Specific Period
#'
#' This function retrieves the list of members who served in a given parliamentary committee during a specific legislative period.
#'
#' @param commission_id Integer. The ID of the committee.
#' @param period_id Integer. The ID of the legislative period.
#'
#' @return A tibble with the committee members' details, including names, party, contact info, and role.
#'
#' @examples
#' \dontrun{
#' committee_members <- get_committee_members_by_period(5, 17)
#' glimpse(committee_members)
#' }
#'
#' @export
get_committee_members_by_period <- function(commission_id, period_id) {
  url <- paste0("https://datos.congreso.gov.py/opendata/api/data/comision/", commission_id, "/miembros/", period_id)
  resp <- httr::GET(url)
  httr::stop_for_status(resp)

  data <- httr::content(resp, as = "parsed", simplifyVector = TRUE)

  tibble::tibble(data$miembros) %>%
    dplyr::rename(
      id = "idParlamentario",
      first_name = "nombres",
      last_name = "apellidos",
      party = "partidoPolitico",
      chamber = "camaraParlamentario",
      role = "tipoParlamentario",
      committee_role = "cargoBancada",
      email = "emailParlamentario",
      phone = "telefonoParlamentario",
      profile_url = "appURL",
      photo_url = "fotoURL",
      period = "periodoLegislativo",
      department = "departamento"
    )
}
