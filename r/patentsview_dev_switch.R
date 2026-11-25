#!/usr/bin/env Rscript
# PatentRef lookup with the rOpenSci patentsview development version.
#
# rOpenSci merged base-URL support on 2026-11-24 (ropensci/patentsview #47).
# Install that development version with:
#
#   remotes::install_github("ropensci/patentsview")
#
# Then set PATENTSVIEW_BASE_URL to https://patentref.io (scheme and host only)
# and set PATENTSVIEW_API_KEY to a PatentRef key. A PatentsView key does not
# work here. Get a Free key at https://patentref.io/api/v1/meta/signup/
#
# Do not print the key.
#
# CRAN patentsview 1.0.0 does not take a base URL setting. For that release,
# the PatentRef migration page checked on 2026-11-25
# (https://patentref.io/docs/migration.html) still shows replacing get_base()
# for the session with assignInNamespace. This script is for the development
# version only.
#
# The lookup matches the official docs example at https://patentref.io/docs/
# Claim trees are a PatentRef path, not a PatentsView PatentSearch endpoint,
# so they are in r/one_line_switch.R rather than in this script.

if (!requireNamespace("patentsview", quietly = TRUE)) {
  stop(
    "Install the development version first: ",
    "remotes::install_github(\"ropensci/patentsview\")"
  )
}

if (!nzchar(Sys.getenv("PATENTSVIEW_API_KEY"))) {
  fallback <- Sys.getenv("PATENTREF_API_KEY")
  if (nzchar(fallback)) {
    Sys.setenv(PATENTSVIEW_API_KEY = fallback)
  }
}

if (!nzchar(Sys.getenv("PATENTSVIEW_API_KEY"))) {
  stop(
    "Set PATENTSVIEW_API_KEY (or PATENTREF_API_KEY) to a PatentRef key from ",
    "https://patentref.io/api/v1/meta/signup/ and run again."
  )
}

if (!nzchar(Sys.getenv("PATENTSVIEW_BASE_URL"))) {
  Sys.setenv(PATENTSVIEW_BASE_URL = "https://patentref.io")
}

res <- patentsview::search_pv(
  query = '{"patent_id": "10905426"}',
  fields = c("patent_id", "patent_title", "patent_date"),
  endpoint = "patent"
)

cat("patent lookup (patentsview development version):\n")
print(res)
cat("record page: https://patentref.io/p/10905426/\n")
