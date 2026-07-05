
<!-- README.md is generated from README.Rmd. Please edit that file -->

# senatepyR <img src="man/figures/senatepyR_hex_final.png" align="right" height="139" alt="" />

<!-- badges: start -->

[![R-CMD-check](https://github.com/vsntos/senatepyR/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/vsntos/senatepyR/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

## Overview

senatepyR provides functions to fetch and parse open data published by
the Paraguayan Congress (“Congreso Nacional de Paraguay”), including
parliamentarians, parliamentary commissions, legislative projects and
laws, and plenary sessions across both chambers (Senate and Deputies).
Data are retrieved directly from the Congress’s public open-data API.

senatepyR is part of a planned ecosystem of country-specific legislative
open-data packages (see also
[senateaR](https://github.com/vsntos/senateaR) for Argentina,
[senatemxR](https://github.com/vsntos/senatemxR) for Mexico, and
[senateuyR](https://github.com/vsntos/senateuyR) for Uruguay). Each
package targets a single country and exposes an English-language,
consistently named API (`get_*()` functions returning tibbles), so that
data from different legislatures can be combined and compared directly.

## Installation

senatepyR is not yet on CRAN. Install the development version from
GitHub:

``` r
# install.packages("devtools")
devtools::install_github("vsntos/senatepyR")
```

## Usage

``` r
library(senatepyR)

# Parliamentarians
members <- get_parliamentarians()
senators <- get_parliamentarians_by_chamber("S")
senator <- get_parliamentarian(100081)

# Commissions
commissions <- get_all_commissions()
commission <- get_commission_by_id(5)
committee_members <- get_committee_members_by_period(5, 17)

# Legislative projects and laws
projects <- get_legislative_projects(limit = 10)
project <- get_legislative_project(101629)
laws <- get_all_laws()

# Sessions
sessions <- get_sessions_by_chamber("S")
session <- get_parliamentary_session(101194)
```

## Functions

| Function | Description |
|----|----|
| `get_parliamentarians()` | All current members of parliament |
| `get_parliamentarians_by_chamber()` | Current members of a specific chamber |
| `get_parliamentarian()` | Metadata for a specific parliamentarian |
| `get_parliamentarian_projects()` | Legislative projects by parliamentarian |
| `get_all_commissions()` | All parliamentary commissions |
| `get_commission_by_id()` | A specific commission |
| `get_committee_members_by_period()` | Committee members for a legislative period |
| `get_committee_projects()` | Projects studied by a committee |
| `get_legislative_projects()` | Legislative projects (paginated) |
| `get_legislative_project()` | A specific legislative project |
| `get_project_attachments()` | Attachments of a legislative project |
| `get_project_history()` | Processing history of a legislative project |
| `get_all_laws()` | All laws passed by Congress |
| `get_parliamentary_periods()` | All parliamentary/legislative periods |
| `get_parliamentary_session()` | A specific plenary session |
| `get_sessions_by_chamber()` | All sessions for a chamber |
| `get_session_projects()` | Bills discussed in a session |

## Data source

All data are retrieved live from the official Paraguayan Congress
open-data API (datos.congreso.gov.py). Because these are third-party
live endpoints, results depend on the source’s availability and
structure at call time.

## License

MIT © Vinicius Santos
