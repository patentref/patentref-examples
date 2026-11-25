# MCP setup for PatentRef

`patentref-mcp` is an MCP server for the PatentRef API. It runs on your own machine. Your MCP client starts it as a local process and talks to it over stdio (the default). There is no hosted MCP endpoint.

```
pip install patentref-mcp
export PATENTREF_API_KEY=your_key
patentref-mcp
```

Get a Free key at https://patentref.io/api/v1/meta/signup/

- PyPI: https://pypi.org/project/patentref-mcp/ (checked 2026-11-25: 0.5.0 is the published package)
- Source: https://github.com/patentref/patentref-mcp
- Registry name: `io.github.patentref/patentref-mcp`
- Agent docs: https://patentref.io/agents/

Environment:

- `PATENTREF_API_KEY` (required for keyed tools)
- `PATENTREF_BASE` (default `https://patentref.io`)
- `PATENTREF_TIMEOUT` (seconds, default 30)

A Claude Desktop example is in `claude_desktop_config.example.json`. Replace the placeholder key. Do not commit a real key.
