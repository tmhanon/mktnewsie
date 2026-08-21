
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

## Datamart

[Datamart](https://mpr.datamart.ams.usda.gov/) is the system through
which the USDA Agricultural Marketing Service (AMS) publishes data
collected through the Livestock Mandatory Price Reporting (LMPR)
program, Dairy Product Mandatory Reporting Program (DPMRP), and Federal
Milk Marketing Order Statistics (FMMOS) program. In addition to the web
interface, these data are available through an API service, with
documentation available at [this
link](https://mpr.datamart.ams.usda.gov/LMPRS-API-User-Guide.pdf).

Data are organized in the Datamart API according to the specific report
they are associated with. Each report is identified by a unique
four-digit slug ID, and reports may be subdivided into named sections.
For example, the Class I Utilization report is identified by slug ID
3346 and is made up of five sections: Summary, Milk, Utilization,
Butterfat, and NFS. Even reports with only one section that includes
data will still be subdivided into a Summary and Detail section, in
which case the Summary section returns metadata about the report and the
Detail section returns the data itself.

The Datamart API (as well as the My Market News API) limit results to
100,000 records per request. If your request will exceed this limit, it
may be necessary to use the available query parameters to filter the
results to create a smaller request. Note that while the Datamart API
does not require authorization, any IP addresses found making
high-frequency requests that may overload the system will be temporarily
blocked. If you believe this has occurred, [contact the API team for
assistance](mailto:mymarketnews@usda.gov).

### Query Parameters

The Datamart API allows the use of a variety of query parameters to
specify a request. Some query parameters are common across all reports.
For example, the `lastReports` parameter sets the specific number of
recent reports to return, so `lastReports=1` will return only the most
recent report for the slug ID requested. Some of these common parameters
include:

- `lastReports`: A numeric value indicating the number of recent reports
  to return.
- `allSections`: Specifying “true” will return all sections of the
  report. Note that this can only be used in conjunction with
  `lastReports` or a valid `q` filter (see below).
- `sort`: Specifying a variable name, e.g., `report_date`, will sort the
  results by that variable.
- `lastDays`: A numeric value that will restrict results to reports
  publish in the last `x` days.
- `correctionsOnly`:
- `anyChangesSince`:

It is also possible to filter using the names of variables in the
dataset. For example, the National Dairy Products Sales Report includes
a variable called `week_ending_date`, which can be used to filter the
requested data to a specific date or a range of dates. However, the
names of the date variables may vary across reports, with some using
“Report Date” or “Report End Date” instead. It is important to know the
structure of the data you are trying to access in order to use the query
parameters effectively. Pulling the Summary section of a report is a
helpful way to learn the variables included in the data.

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
