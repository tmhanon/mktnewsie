#' Format filtering parameters for Datamart query
#'
#' The Datamart API allows users to filter results based on the variables
#' present in the requested data. For example, setting `report_year=2025` will
#' return only results where the value of `report_year` is equal to 2025. The
#' filter variables are included in the query portion of the request URL using
#' `q` as the key name of a key-value pair, i.e., `?q=report_year=2025`. If
#' multiple filter variables are used, they all follow a single `q` and are
#' separated by semicolons. This function takes a list of filter variables
#' and formats them to be passed to [httr2::req_url_query()].
#'
#' @keywords internal
#' @export
#'
#' @param ... <[`dynamic-dots`][rlang::dyn-dots]> Name-value pairs that define
#'   variables and values by which to filter results.
#'
#' @returns A length-1 character vector to be used in [httr2::req_url_query()]
#'   as the right-hand side value of a `q` parameter.
#'
#' @examples
#' format_q_filters(report_year = 2025, report_month = "Jan")
#'
#' format_q_filters(week_ending_date = "2020-01-01:2020-12-31")
#'
#'
format_q_filters <- function(...) {

  # Capture the parameters from the dynamic dots as a list:
  filters <- list(...)

  # Capture lengths of all elements of filters list:
  n <- lengths(filters)

  # Capture positions of year or date variables:
  range_vars <- names(filters) %in% c(
    "report_year",
    "report_date",
    "week_ending_date"
  )

  # Combine any parameters with multiple values into comma-separated strings:
  if (any(n > 1)) {

    # Collapse multiple report_year or date values with `:`
    filters[range_vars] <- lapply(
      filters[range_vars],
      \(x) I(paste0(x, collapse = ":"))
    )

    # Collapse other multiples with `,`
    filters[n > 1] <- lapply(
      filters[n > 1],
      \(x) I(paste0(x, collapse = ","))
    )

  }

  # Paste together names and values from the dots list, separated by "=":
  purrr::imap_chr(filters, \(x, idx) paste(idx, x, sep = "=")) |>
    # Collapse the resulting vector into a single vector, separated by ";":
    paste0(collapse = ";") |>
    I()

}


