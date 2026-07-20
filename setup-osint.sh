#!/usr/bin/env bash
# Set up the huntkit OSINT MCP servers so they can run from this repo.
# Safe to re-run. Builds per-server environments; installs nothing globally
# except the whois/dig CLIs that osint-infra shells out to.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

echo "==> Checking required CLIs (whois, dig)"
missing=()
command -v whois >/dev/null 2>&1 || missing+=(whois)
command -v dig   >/dev/null 2>&1 || missing+=(dnsutils)
if [ ${#missing[@]} -gt 0 ]; then
  echo "    Missing: ${missing[*]}"
  if command -v apt-get >/dev/null 2>&1; then
    echo "    Installing via apt-get (may need sudo)..."
    sudo apt-get update -qq && sudo apt-get install -y "${missing[@]}"
  elif command -v brew >/dev/null 2>&1; then
    echo "    Installing via brew..."
    brew install whois bind   # 'dig' ships with bind on macOS
  else
    echo "    Please install: whois and dig, then re-run." >&2
  fi
else
  echo "    OK: whois and dig present"
fi

echo "==> Building osint-infra venv (no API keys needed)"
cd "$ROOT/huntkit/mcp-servers/osint-infra"
python3 -m venv .venv
./.venv/bin/pip install -q --upgrade pip
./.venv/bin/pip install -q -r requirements.txt
./.venv/bin/python -c "import server" && echo "    OK: osint-infra imports"

echo "==> Syncing threat-intel (uv)"
cd "$ROOT/huntkit/mcp-servers/threat-intel"
if command -v uv >/dev/null 2>&1; then
  uv sync
  uv run python -c "import server" && echo "    OK: threat-intel imports"
else
  echo "    uv not found -- install from https://docs.astral.sh/uv/ then re-run" >&2
fi

cat <<'EOF'

==> Done.

Next steps:
  1. threat-intel needs free API keys (osint-infra does NOT):
       - VirusTotal: https://virustotal.com/gui/join-us   -> VIRUSTOTAL_API_KEY
       - abuse.ch:   https://auth.abuse.ch                 -> ABUSECH_AUTH_KEY
     Export them (e.g. in ~/.bashrc or your Claude Code env) before launching:
       export VIRUSTOTAL_API_KEY=...
       export ABUSECH_AUTH_KEY=...

  2. The repo's .mcp.json already registers both servers. Open this repo in
     Claude Code and approve the MCP servers when prompted, then ask e.g.
     "look up DNS records for example.com" or "check if example.com is malicious".

  Note: these tools call external services (WHOIS/43, archive.org, virustotal,
  abuse.ch). They need a network policy that permits those hosts -- a locked-down
  allowlist environment will block them.
EOF
