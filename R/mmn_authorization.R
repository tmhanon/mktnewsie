#' Set and retrieve your My Market News API key
#'
#' Set your My Market News key and retrieve them for use in API pulls. In order
#' to access the My Market News API, you must have a registed account. Visit
#' <https://mymarketnews.ams.usda.gov/> and click the Login button at the top
#' of the page. Visit <https://mymarketnews.ams.usda.gov/mymarketnews-api/authentication>
#' for more information and detailed instructions on setting up your account
#' and retrieving your API key.
#'
#'
#' @param MMN_API_KEY A character. The API key associated with your My Market News account.
#'
#' @export
#'
#' @name mmn_authorization
#'
#' @examples
#' \dontrun{
#' # Set your MMN API key
#' set_mmn_key("<your MMN key>")
#'
#' # Retrieve MMN key
#' get_mmn_key() # Will return an error if not set.
#' }
set_mmn_key <- function(MMN_API_KEY = NULL){

  # If MMN key is not specified, prompt the user to enter it:
  if (is.null(MMN_API_KEY)) {
    MMN_API_KEY <- askpass::askpass("Please enter your My Market News API key")
    Sys.setenv("MMN_API_KEY" = MMN_API_KEY)
  } else if (is.character(MMN_API_KEY)) {
    Sys.setenv("MMN_API_KEY" = MMN_API_KEY)
  } else {
    cli::cli_abort(
      c("{.arg MMN_API_KEY} must be a character vector.",
        "x" = "You've supplied a {.cls {class(MMN_API_KEY)}} vector.")
    )
  }

}


#' @export
#' @rdname mmn_authorization
get_mmn_key <- function() {

  # Retrieve MMN API Key from environmental variables if already set
  key <- Sys.getenv("MMN_API_KEY")

  if (!identical(key, "")) {
    return(key)
  } else {
    set_mmn_key()
  }


}
