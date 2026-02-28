test_that("set_mmn_key throws error if a non-character argument is supplied", {

  expect_error(
    set_mmn_key(MMN_API_KEY = 1234),
    regexp = "`MMN_API_KEY` must be a character vector."
  )

})
