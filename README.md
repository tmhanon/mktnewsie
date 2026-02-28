
<!-- README.md is generated from README.Rmd. Please edit that file -->

# mktnewsie

<!-- badges: start -->

[![Lifecycle:
experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
<!-- badges: end -->

The goal of mktnewsie is to provide convenient functions to access data
from two API services maintained by the USDA Agricultural Marketing
Service (AMS): [Datamart](https://mpr.datamart.ams.usda.gov/) and [My
Market News](https://mymarketnews.ams.usda.gov/). The Datamart API can
be used to access data collected through AMS mandatory reporting
programs while My Market News contains voluntary data collected and
published through AMS Market News.

## Installation

You can install the development version of mktnewsie from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("tmhanon/mktnewsie")
```

or

``` r
# install.package("devtools")
devtools::install_github("tmhanon/mktnewsie")
```

## Accessing the Datamart API

The `datamart_pull` function can be used to access data from the
Datamart API. The first argument is a report’s slug ID number, for
example, 2993 for the National Dairy Products Sales Report (NDPSR).

``` r
library(mktnewsie)
datamart_pull(2993)
```

Without any further arguments specified, `datamart_pull` will return the
Summary section of the report specified for the most recent published
report.
