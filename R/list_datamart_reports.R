#' List all reports in Datamart
#'
#' This function returns a data frame listing all available reports from the
#' Datamart API.
#'
#' The data frame returned by `list_datamart_reports()` includes several useful
#' variables:
#' * `slug_id`: The report's numeric slug ID. Can be used as an input to
#'   [datamart_pull()].
#' * `report_title`: The name of the report.
#' * `sectionNames`: A list of the sections in the report. Can be used as an
#'   input to [datamart_pull()].
#'
#'
#' @param commodity Optional string to specify which category of reports to
#'   return.
#'
#' @returns A tibble listing all reports available in Datamart or all reports
#'   matching the specified commodity.
#'
#' @export
#'
#' @examples
#' \dontrun{
#' # Return all reports available in Datamart
#' list_datamart_reports()
#'
#' # Return all Dairy Product Mandatory Reporting reports
#' list_datamart_reports("Dairy")
#' }
list_datamart_reports <- function(
  commodity = NULL
) {

  # Check commodity argument
  if (!is.null(commodity)) {
    rlang::arg_match(
      commodity,
      values = c(
        NULL,
        "Cattle",
        "Hogs",
        "Swine",
        "Beef",
        "Pork",
        "Lamb",
        "Dairy",
        "FMMOS"
      )
    )
  }

  # Execute API call to base URL alone to get all reports:
  resp <- "https://mpr.datamart.ams.usda.gov/services/v1.1/reports" |>
    httr2::request() |>
    httr2::req_user_agent("mktnewsie (https://github.com/tmhanon/mktnewsie)") |>
    httr2::req_perform()

  # Clean up all reports data frame:
  df <- resp |>
    httr2::resp_body_json() |>
    dplyr::bind_rows() |>
    tidyr::unnest(markets:sectionNames) |>
    dplyr::summarize(
      sectionNames = paste(sectionNames, collapse = ", "),
      .by = -sectionNames
    )

  # Filter to specific commodity if provided:
  if (!is.null(commodity)) {
    if (commodity == "Hogs") {
      df |>
        dplyr::filter(grepl("Swine", market_types))
    } else {
      df |>
        dplyr::filter(grepl(commodity, market_types))
    }
  } else {
    df
  }


}
