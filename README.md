# burger

## OSINT tooling: huntkit

This repository vendors [huntkit](https://github.com/assafkip/huntkit) (MIT /
Apache-2.0) under [`huntkit/`](huntkit/) — an investigation toolkit for Claude
Code covering OSINT, threat intelligence, incident response, and digital
forensics.

It ships:

- **22 commands** for the investigation lifecycle (case management, collection,
  analysis, reporting) — see `huntkit/commands/`
- **MCP servers** — `osint-infra` (WHOIS, DNS, Wayback) and `threat-intel`
  (VirusTotal, URLhaus, ThreatFox, crt.sh) — see `huntkit/mcp-servers/`
- **Skills** — OSINT 6-phase workflow and structured analysis (Heuer's ACH) —
  see `huntkit/skills/`
- **Rules, hooks, and templates** for evidence capture and case scaffolding

See [`huntkit/README.md`](huntkit/README.md) for full usage. To configure the
MCP servers, copy `huntkit/.mcp.json.template` and supply the required API keys.
