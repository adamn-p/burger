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

See [`huntkit/README.md`](huntkit/README.md) for full usage.

## Running the OSINT tools

The two MCP servers are registered in [`.mcp.json`](.mcp.json). To make them
runnable:

```bash
./setup-osint.sh
```

This installs the `whois`/`dig` CLIs, builds `osint-infra`'s Python venv, and
`uv sync`s `threat-intel`. (The venvs are git-ignored and environment-specific —
run the script wherever you use the repo.)

- **`osint-infra`** — DNS, WHOIS, and Wayback lookups. **No API keys.**
- **`threat-intel`** — VirusTotal, URLhaus, ThreatFox, crt.sh. `crt.sh` needs
  no key; the rest use two free keys.

### API keys

Copy [`.env.example`](.env.example) to `.env`, fill in the keys you have, and
load it before launching Claude Code:

```bash
cp .env.example .env      # then edit
set -a; source .env; set +a
```

Nothing is required to start — the core stack (DNS/WHOIS/Wayback, crt.sh, the
`/q-*` commands, `maigret`, built-in search) works with no keys. Keys unlock the
threat-intel feeds and the AI-search / scraping skill scripts. See `.env.example`
for what each one enables.

### CLI OSINT tools

- **`maigret`** — username search across 3000+ sites. Installed, no key.
- **`ghunt`** — Google/Gmail account OSINT. Installed; run `ghunt login` once
  (needs your Google cookies) before using `/q-osint email …` or `google`.
- **`tgspyder`** — Telegram scraping. Not installed; add if you need Telegram.

Install the first two with `uv tool install maigret ghunt` (already done in this
repo's environment; re-run in a fresh clone).

Then open this repo in Claude Code, approve the MCP servers when prompted, and
ask e.g. *"DNS records for example.com"* or *"is example.com malicious?"*.

> **Network note:** these tools reach external services (WHOIS port 43,
> archive.org, virustotal.com, abuse.ch). A locked-down allowlist network
> policy will block them — DNS lookups may still work, but WHOIS/Wayback/threat
> feeds need a policy that permits those hosts.
