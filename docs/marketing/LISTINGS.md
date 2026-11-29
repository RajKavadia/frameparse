# FrameParse — marketplace listing kit

**Homepage:** https://github.com/RajKavadia/frameparse  
**Privacy:** https://github.com/RajKavadia/frameparse/blob/main/PRIVACY.md  
**Install:** [llms-install.md](../../llms-install.md)

## One-liner (≤100 chars for registry)

4-layer webpage frames + MCP for agents: progressive observe, CDP act via i#/w# refs.

## Short description

FrameParse is a zero-LLM MCP server that turns any URL, HTML, or live CDP DOM into four progressive frames—Structure, Text, Interactables, Actions—so agents read 5–20× fewer tokens than raw HTML or full a11y trees, then click and scroll using stable frame refs (`i#`, `w#`, `a#`).

## Long description

FrameParse decomposes pages deterministically in milliseconds:

- **Frame 1 (`s#`)** — full landmark tree  
- **Frame 2 (`t#`)** — readable text blocks  
- **Frame 3 (`i#`)** — controls with selectors and state  
- **Frame 4 (`w#`/`a#`)** — workflows, safety tiers, zero-AI planner  

**MCP tools:** `frame_open`, `frame_query`, `frame_read`, `frame_plan`, `frame_inspect`, `frame_diff`, `frame_browser`, `frame_act`, `frame_scroll`.

MIT · Node 20+ · stdio (`npx frameparse mcp`) · optional Streamable HTTP via visualizer.

## Tags / keywords

`mcp`, `model-context-protocol`, `browser-automation`, `ai-agents`, `cdp`, `playwright`, `web-scraping`, `token-efficiency`, `deterministic`

## awesome-mcp-servers (one line)

- **[FrameParse](https://github.com/RajKavadia/frameparse)** — 4-layer deterministic page frames + MCP observe/act; CDP clicks via frame refs; ~5–20× fewer observe tokens.

## Social — X / LinkedIn

Shipped **FrameParse** — zero-LLM MCP that parses pages into Structure → Text → Interactables → Actions. Agents save ~5–20× observe tokens vs raw HTML, then act with `frame_act` + CDP refs (`i#` / `w#`). MIT, `npx frameparse mcp`.

https://github.com/RajKavadia/frameparse

## Reddit r/mcp title

`FrameParse: 4-layer deterministic page frames + MCP browser actuation (MIT, npm)`

## Show HN title

`Show HN: FrameParse – progressive 4-layer page frames for AI agents (MCP)`

## Submit checklist (you log in; order matters)

1. [ ] `npm publish` if version bump — add `mcpName` to package.json first  
2. [ ] `mcp-publisher login github` → `mcp-publisher publish` ([registry](https://registry.modelcontextprotocol.io))  
3. [ ] [Smithery](https://smithery.ai/new) — publish + connect repo  
4. [ ] [Cursor Marketplace](https://cursor.com/marketplace/publish) — publisher apply  
5. [ ] [mcpservers.org/submit](https://mcpservers.org/submit)  
6. [ ] [mcp.directory](https://mcp.directory) — submit or claim  
7. [ ] PR [awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers)  
8. [ ] Cline [marketplace issue](https://github.com/cline/mcp-marketplace)  
9. [ ] Claim [Glama](https://glama.ai/mcp/servers) / [ClaudePluginHub](https://www.claudepluginhub.com)  
10. [ ] Social: X, LinkedIn, r/mcp  
11. [ ] Optional: Claude connector (Team org + privacy URL)

## Registry publish (from repo root)

```bash
mcp-publisher validate
mcp-publisher login github
mcp-publisher publish
```