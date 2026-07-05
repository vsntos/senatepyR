#' Get All Parliamentary Commissions
#'
#' This function retrieves all commissions from both chambers of the Paraguayan Congress.
#'
#' @return A tibble containing metadata of each commission, including name, chamber, type, status, email, and links to additional information.
#'
#' @examples
#' \dontrun{
#' commissions <- get_all_commissions()
#' head(commissions)
#' }
#'
#' @export
get_all_commissions <- function() {
  url <- "https://datos.congreso.gov.py/opendata/api/data/comision"
  resp <- httr::GET(url)
  httr::stop_for_status(resp)

  content <- httr::content(resp, as = "parsed", encoding = "UTF-8")

  df <- tibble::tibble(
    commission_id     = sapply(content, `[[`, "idComision"),
    name              = sapply(content, `[[`, "nombreComision"),
    chamber           = sapply(content, `[[`, "camaraComision"),
    type              = sapply(content, `[[`, "tipoComision"),
    active_status     = sapply(content, `[[`, "esComisionActiva"),
    email             = sapply(content, `[[`, "email"),
    app_url           = sapply(content, `[[`, "appURL"),
    projects_url      = sapply(content, `[[`, "appURLProyectos"),
    description       = sapply(content, `[[`, "informacionComision"),
    jurisdiction      = sapply(content, `[[`, "competenciaComision")
  )

  return(df)
}

