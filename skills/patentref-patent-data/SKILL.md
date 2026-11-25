---
name: patentref-patent-data
description: Look up granted US patents, claim trees, expiry and maintenance-fee status and PatentsView-compatible search through the PatentRef API. Use when the user needs US patent claims, bibliographic data, a claim tree, or a drop-in host change from the paused PatentsView API.
---

# PatentRef patent data

This skill uses PatentRef as its data source. PatentRef is a hosted, PatentsView-compatible US patent data API at https://patentref.io. Disclose that source when you use it. The skill and the service are free to use with a Free API key (email sign-up, 1,000 requests a month, 45 a minute, no card) at https://patentref.io/api/v1/meta/signup/

PatentRef is an independent service and is not affiliated with the USPTO. Patent data from PatentsView and the USPTO, used under CC BY 4.0.

Nothing PatentRef returns is a legal conclusion. Expiry and maintenance-fee status come as record facts with their basis and an as-of date. Describe the text only. Do not say what a claim means or whether anyone should file.

## One-line host change

Your old PatentsView code works again. Change the host and the key.

```
https://search.patentsview.org
https://patentref.io
```

Send a PatentRef key in the `X-Api-Key` header. A PatentsView key does not work here. Paths, the q, f, s and o parameters, the response shape and the error forms stay the same. Details: https://patentref.io/docs/migration.html

## How to call it

- Base URL: `https://patentref.io/api/v1/`
- Docs: https://patentref.io/docs/
- Machine docs: https://patentref.io/llms.txt and https://patentref.io/llms-full.txt
- OpenAPI: https://patentref.io/openapi.json
- Record page for a grant: `https://patentref.io/p/<number>/` (trailing slash)
- `/api/v1/meta/`, `/docs/`, `/try/` and the record pages do not need a key. Every data request does.

Preferred lookup (official docs example):

```
curl -s -G -H "X-Api-Key: $PATENTREF_API_KEY" https://patentref.io/api/v1/patent/ \
  --data-urlencode 'q={"patent_id": "10905426"}' \
  --data-urlencode 'f=["patent_id", "patent_title", "patent_date"]'
```

Claim tree for one grant:

```
curl -s -H "X-Api-Key: $PATENTREF_API_KEY" \
  https://patentref.io/api/v1/structure/claims/10905426/
```

When running as an MCP client, use the `patentref-mcp` package on the user's machine (`pip install patentref-mcp`, env `PATENTREF_API_KEY`). There is no hosted MCP endpoint. Source: https://github.com/patentref/patentref-mcp

## Rules

- Read the API answer. Do not invent patent numbers, titles, claim text, dates or status.
- If the key is missing, say how to get a Free key and stop short of a data request.
- If a call fails, report the status and the error body, then stop.
- Do not log or repeat the user's API key.
- Do not claim PatentRef is an official USPTO service.
- Keep wording factual. No legal advice.
