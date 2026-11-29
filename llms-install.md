# Install FrameParse MCP

## npm (recommended for Cursor / Claude Desktop)

```json
{
  "mcpServers": {
    "frameparse": {
      "command": "npx",
      "args": ["-y", "frameparse", "mcp"]
    }
  }
}
```

Requires **Node.js 20+**.

## From source (development)

```json
{
  "mcpServers": {
    "frameparse": {
      "command": "node",
      "args": ["/absolute/path/to/frameparse/dist/src/cli.js", "mcp"]
    }
  }
}
```

Run `npm install && npm run build` in the repo first.

## Streamable HTTP

```bash
npm run visualizer
# MCP endpoint: http://127.0.0.1:4173/mcp
```

## Quick verify

After connecting, ask the agent to call `frame_open` with `fixture: "ecommerce"` — you should get Frame 1 structure + `sessionId` in ~200 tokens.

Homepage: https://github.com/RajKavadia/frameparse