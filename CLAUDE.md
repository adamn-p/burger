# burger — huntkit OSINT integration

This repo vendors the [huntkit](https://github.com/assafkip/huntkit) investigation
toolkit under `huntkit/` and exposes its 22 `/q-*` investigation commands via
`.claude/commands/`.

## Path resolution (important)

The `/q-*` command bodies and the deeper docs they read (e.g.
`.q-system/commands.md`) refer to huntkit resources with **plugin-relative**
paths — `skills/…`, `rules/…`, `templates/…`, `.q-system/…`, `hooks/…`. Because
huntkit is vendored in a subdirectory, resolve all of those relative to the
`huntkit/` directory at the repo root:

- `skills/osint/SKILL.md` → `huntkit/skills/osint/SKILL.md`
- `.q-system/commands.md` → `huntkit/.q-system/commands.md`
- `templates/new-investigation/` → `huntkit/templates/new-investigation/`
- huntkit scripts run directly, e.g.
  `huntkit/skills/osint/scripts/capture-evidence.sh`

**Investigation output is different:** case working data — `investigations/`,
`evidence/`, and the `.active-case` pointer — is created at the **repo root**
(not inside `huntkit/`). This data is git-ignored (see `.gitignore`); never
commit case data.

## Commands

Case lifecycle: `/q-new-case` `/q-scope` `/q-begin` `/q-status` `/q-checkpoint`
`/q-handoff` `/q-end`
Collection: `/q-intake` `/q-collect` `/q-osint` `/q-target` `/q-screenshots`
`/q-sec-stack`
Analysis: `/q-analyze` `/q-challenge` `/q-reality-check` `/q-timeline` `/q-link`
`/q-debrief` `/q-client-questions`
Reporting: `/q-brief` `/q-export`

Start a new investigation with `/q-new-case`.

## MCP servers & external tools

- MCP servers (`osint-infra`, `threat-intel`) are registered in `.mcp.json`;
  run `./setup-osint.sh` once to build them. See `README.md`.
- Some `/q-osint` platform paths call optional CLIs that are **not** bundled
  (`maigret`, `ghunt`, `tgspyder`) and several skill scripts need API keys
  (Perplexity, Exa, Tavily, Apify, Bright Data, Jina). These features are
  optional — the DNS/WHOIS/Wayback and threat-intel MCP tools work without them.
