#' Check and organize Datamart API parameters
#'
#' The Datamart API allows use of query parameters to facilitate data requests.
#' Some parameters are appended to the URL like most key-value pairs, i.e.,
#' `?name1=value1&name2=value2`. The API also allows user to filter based on
#' variables in the data, e.g. `week_ending_date=MM/DD/YYYY`. In this case, the
#' variable names and values are appended to the query portion of the URL as
#' the value portion of a key-value pair with a key named `q`, i.e.,
#' `?q=week_ending_date=MM/DD/YYYY`. This function takes a list of parameters
#' and ensures they are properly organized to pass to `httr2::req_url_query`.
#'
#' @param ... <[`dynamic-dots`][rlang::dyn-dots]> Name-value pairs that define
#'   query parameters.
#'
#' @returns A list to be passed to `httr2::req_url_query` or another mktnewsie
#'   function.
#'
check_datamart_params <- function(
  slugid,
  section = NULL,
  sort = NULL,
  lastReports = NULL,
  lastDays = NULL,
  correctionsOnly = NULL,
  anyChangesSince = NULL
) {

  if (rlang::is_missing(slugid)) {
    cli::cli_abort(
      c(
        "{.arg slugid} must be specified.",
        "i" = "Slug IDs for all reports can be found by running {.fun list_datamart_reports}."
      )
    )
  }

  if (!is.character(section)) {
    cli::cli_abort(
      c(
        "{.arg section} must be a character type, not a {.cls {class(section)}} type."
      )
    )
  }

}





