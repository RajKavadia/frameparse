# FrameParse Privacy Policy

**Last updated:** November 29, 2026  
**Contact:** rajkavadia78@gmail.com  
**Project:** https://github.com/RajKavadia/frameparse

## Summary

FrameParse is **local-first** software. The MCP server and HTML parser run on **your machine**. We do not operate a hosted analytics or telemetry backend for the open-source MCP server.

## Data the MCP server processes

| Data | Where it goes |
|------|----------------|
| HTML, URLs, or live browser snapshots you pass to `frame_open` / `frame_browser` | Processed in local Node.js memory; optional session cache until you close the session |
| `frame_act` / CDP browsing | Between your Chrome instance and your local MCP client only |
| Public URLs you ask the server to fetch (`frame_open` with `url`) | Your machine fetches the page; we do not proxy traffic through a third-party FrameParse service |

## Data we do not collect (default OSS MCP)

- No account system inside FrameParse itself  
- No usage telemetry sent to the FrameParse authors by default  
- No cloud storage of page content unless **you** configure an external tool to log MCP traffic  

## Third parties you may choose to use

- **npm** — package install  
- **Marketplaces** (Smithery, Cursor, Claude, etc.) — only if you connect or publish there; governed by their policies  
- **Websites you automate** — subject to those sites’ terms  

## Your responsibilities

- Do not send credentials or personal data into prompts unless you trust your MCP client and environment.  
- When using CDP against a real browser profile, treat sessions like normal browsing (sign-out, disk encryption, etc.).

## Changes

Policy updates are committed to this repository. Material changes are noted in the release notes or README.