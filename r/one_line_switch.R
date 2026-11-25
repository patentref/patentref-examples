#!/usr/bin/env Rscript
# One-line switch from the PatentsView API host to PatentRef.
#
# Change `base` from "https://search.patentsview.org" to "https://patentref.io"
# and send a PatentRef key in X-Api-Key. A PatentsView key does not work here.
#
# Get a Free key at https://patentref.io/api/v1/meta/signup/
# and export it as PATENTREF_API_KEY. This script uses the httr package.

base <- "https://patentref.io"  # was "https://search.patentsview.org"
patent_id <- "10905426"
key <- Sys.getenv("PATENTREF_API_KEY")
if (!nzchar(key)) {
  stop(
    "Set PATENTREF_API_KEY to a PatentRef key from ",
    "https://patentref.io/api/v1/meta/signup/ and run again."
  )
}

if (!requireNamespace("httr", quietly = TRUE)) {
  stop("Install the httr package, then run this script again.")
}

patent <- httr::GET(
  paste0(base, "/api/v1/patent/"),
  httr::add_headers(`X-Api-Key` = key),
  query = list(
    q = '{"patent_id": "10905426"}',
    f = '["patent_id", "patent_title", "patent_date"]'
  )
)
httr::stop_for_status(patent)
cat("patent lookup:\n")
cat(httr::content(patent, as = "text", encoding = "UTF-8"), "\n\n")

tree <- httr::GET(
  paste0(base, "/api/v1/structure/claims/", patent_id, "/"),
  httr::add_headers(`X-Api-Key` = key)
)
httr::stop_for_status(tree)
cat("claim tree:\n")
cat(httr::content(tree, as = "text", encoding = "UTF-8"), "\n\n")
cat("record page: ", base, "/p/", patent_id, "/\n", sep = "")
