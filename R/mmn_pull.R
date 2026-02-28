#' Pull data from My Market News
#'
#' Pulls data from the My Market News API for a given Slug ID and, if relevant,
#' report section name.
#'
#'
#' @param slugid A numeric. The slug ID for the desired report.
#' @param section A character. Where relevant, the section name for the desired
#'  report. Not all reports have section names, so the default value is `NULL`.
#' @param MMN_key Your My Market News API key. By default, invokes the
#'  [get_mmn_key()] function. If a key is stored as an environmental variable, it
#'  will be retrieved. If not, the user will be prompted to enter a key.
#'
#' @returns A tibble.
#'
#' @export
#'
#' @examples
#' \dontrun{
#' mmn_pull(1099)
#' }
mmn_pull <- function(
  slugid,
  section = NULL,
  MMN_key = get_mmn_key()
) {

  base_url <- "https://marsapi.ams.usda.gov/services/v1.2/reports"

  # URL Encode Section Name
  if (!is.null(section)) {
    section <- utils::URLencode(section)
  }

  req <- base_url %>%
    httr2::request() %>%
    httr2::req_url_path_append(slugid, section) %>%
    httr2::req_auth_basic(username = MMN_key,
                          password = MMN_key)

  resp <- req %>%
    httr2:: req_perform()

  data <- resp %>%
    httr2::resp_body_json(simplifyVector = TRUE) %>%
    purrr::pluck("results") %>%
    tibble::as_tibble()

}


