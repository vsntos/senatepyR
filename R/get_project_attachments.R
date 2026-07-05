#' Fetch Attachments of a Legislative Project
#'
#' This function retrieves attached files (documents) for a specific legislative project.
#'
#' @param project_id Integer. The ID of the legislative project.
#'
#' @return A tibble with metadata of attached files (download URLs, types, etc.).
#'
#' @examples
#' \dontrun{
#' attachments <- get_project_attachments(101629)
#' print(attachments)
#' }
#'
#' @export
get_project_attachments <- function(project_id) {
  url <- paste0("https://datos.congreso.gov.py/opendata/api/data/proyecto/", project_id, "/adjuntos")

  resp <- httr2::request(url) %>%
    httr2::req_perform()

  content <- httr2::resp_body_json(resp, simplifyVector = TRUE)

  # Extract only the attachments array
  attachments <- content$archivosAdjuntos

  if (is.null(attachments)) {
    return(tibble::tibble())
  }

  df <- tibble::as_tibble(attachments) %>%
    dplyr::rename(
      download_url = "appURL",
      attachment_id = "idAdjunto",
      project_id = "idProyecto",
      description = "infoAdjunto",
      attachment_type = "tipoAdjunto",
      mime_type = "tipoArchivo"
    )

  return(df)
}
