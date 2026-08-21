#' Pull data from the Datamart API
#'
#' Pulls data from the Datamart API.
#'
#' @param slugid A numeric. The slug ID for the desired report.
#' @param section A character. Where relevant, the section name for the desired
#'  report. Not all reports have section names, so the default value is `NULL`.
#' @param lastReports A numeric. A query parameter that controls the number of
#'  reports that are pulled. Equal to 1 by default to avoid large pulls.
#'
#' @returns A tibble.
#'
#' @export
#'
#' @examples
#' \dontrun{
#' datamart_pull(2993, "Butter Prices and Sales")
#' }
datamart_pull <- function(
  slugid,
  section = NULL,
  sort = NULL,
  lastReports = NULL,
  lastDays = NULL,
  correctionsOnly = NULL,
  anyChangesSince = NULL,
  ...
) {

  # First identify the base URL for the Datamart/LMPR API
  base_url <- "https://mpr.datamart.ams.usda.gov/services/v1.1/reports"

  # URL Encode Section Name
  if (!is.null(section)) {
    section <- utils::URLencode(section)
  }

  # Wrap additional parameters in a list:
  q_params <- rlang::list2(...)

  # Next, define the API request (whether or not section is specified)
  req <- base_url |>
    httr2::request() |>
    httr2::req_user_agent("mktnewsie (https://github.com/tmhanon/mktnewsie)") |>
    httr2::req_url_path_append(slugid, section) |>
    httr2::req_url_query(
      sort = sort,
      lastReports = lastReports,
      lastDays = lastDays,
      correctionsOnly = correctionsOnly,
      anyChangesSince = anyChangesSince,
      q = rlang::inject(format_q_filters(!!!q_params))
    )

  # Perform the API call and convert the response to JSON format
  resp <- req |>
    httr2::req_perform()

  body <- resp |>
    httr2::resp_body_json(simplifyVector = TRUE)

  if (debug_req) {
    return(req)
  }

  if (debug_resp) {
    return(resp)
  }

  # Check if body is a single character, in which case it is a message:
  if (rlang::is_string(body)) {
    cli::cli_abort(body)
  } else {
    data <- body |>
      purrr::pluck("results") |>
      tibble::as_tibble()
  }

}
