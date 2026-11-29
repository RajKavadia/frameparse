# Publishing to the MCP Registry

FrameParse includes a draft [`server.json`](../server.json) for the [official MCP Registry](https://github.com/modelcontextprotocol/registry).

## Before you publish

1. Install the publisher CLI per registry docs (`mcp-publisher`).
2. Run `mcp-publisher validate server.json` and fix schema errors (field names change with schema versions).
3. Use registry name `io.github.RajKavadia/frameparse` in both [`server.json`](../server.json) `name` and [`package.json`](../package.json) `mcpName` (must match exactly). GitHub login via `mcp-publisher login github` must be the **RajKavadia** account; wrong casing yields a permission error on publish.
4. Publish **`frameparse@0.2.0`** (or the version in `server.json`) to npm before `mcp-publisher publish` — the registry checks the live package for `mcpName`.
5. Prefer **stdio** transport until a public HTTPS MCP endpoint exists (loopback URLs may fail registry validation).

## After publishing

- Submit listing copy to [Glama](https://glama.ai/mcp/servers) (“Add MCP Server” + GitHub URL).
- Open a PR to relevant `awesome-mcp-*` lists.

**Quick path:** `mcp-publisher validate` → `mcp-publisher login github` → `npm publish --access public` → `mcp-publisher publish`. See [registry quickstart](https://modelcontextprotocol.io/registry/quickstart).

**Status:** `server.json` and `mcpName` aligned; **not on the registry** until npm + `mcp-publisher publish` succeed.