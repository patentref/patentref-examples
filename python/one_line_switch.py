#!/usr/bin/env python3
"""One-line switch from the PatentsView API host to PatentRef.

Change BASE from https://search.patentsview.org to https://patentref.io
and send a PatentRef key in X-Api-Key. A PatentsView key does not work here.

Get a Free key at https://patentref.io/api/v1/meta/signup/
and export it as PATENTREF_API_KEY before running this script.

The patent lookup matches the official docs example:
https://patentref.io/docs/
"""

from __future__ import annotations

import json
import os
import sys
import urllib.error
import urllib.parse
import urllib.request

# The one-line change. The old host was https://search.patentsview.org
BASE = "https://patentref.io"

PATENT_ID = "10905426"


def request(path, params=None):
    key = os.environ.get("PATENTREF_API_KEY", "").strip()
    if not key:
        sys.stderr.write(
            "Set PATENTREF_API_KEY to a PatentRef key from "
            "https://patentref.io/api/v1/meta/signup/ and run again.\n"
        )
        sys.exit(1)
    url = BASE + path
    if params:
        url = url + "?" + urllib.parse.urlencode(params)
    req = urllib.request.Request(url, headers={"X-Api-Key": key})
    try:
        with urllib.request.urlopen(req, timeout=30) as resp:
            return json.load(resp)
    except urllib.error.HTTPError as exc:
        body = exc.read().decode("utf-8", "replace")
        sys.stderr.write("HTTP %s for %s\n%s\n" % (exc.code, url, body))
        sys.exit(1)


def main():
    patent = request(
        "/api/v1/patent/",
        {
            "q": json.dumps({"patent_id": PATENT_ID}),
            "f": json.dumps(["patent_id", "patent_title", "patent_date"]),
        },
    )
    tree = request("/api/v1/structure/claims/%s/" % PATENT_ID)
    print("patent lookup:")
    print(json.dumps(patent, indent=2)[:4000])
    print()
    print("claim tree (truncated):")
    print(json.dumps(tree, indent=2)[:4000])
    print()
    print("record page: %s/p/%s/" % (BASE, PATENT_ID))


if __name__ == "__main__":
    main()
