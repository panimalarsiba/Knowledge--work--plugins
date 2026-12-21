#!/usr/bin/env bash
# Local setup for https://github.com/anthropics/knowledge-work-plugins
# Re-runs every step. Safe to run again.
set -euo pipefail

BASE="/home/pani-malar-siba/Downloads"
REPO="$BASE/knowledge-work-plugins"
CLI="$REPO/.localsetup/node_modules/.bin/claude"

echo "== Step 1: tools =="
git --version; node --version; npm --version

echo "== Step 2: clone repo =="
if [ ! -d "$REPO/.git" ]; then
  git clone --depth 1 https://github.com/anthropics/knowledge-work-plugins.git "$REPO"
else
  echo "repo already cloned"
fi

echo "== Step 3: validate manifests =="
python3 - "$REPO" <<'PY'
import json, glob, sys
base = sys.argv[1]
files = (glob.glob(base + '/*/.claude-plugin/plugin.json')
         + glob.glob(base + '/*/.mcp.json')
         + glob.glob(base + '/.claude-plugin/*.json'))
bad = []
for f in files:
    try:
        json.load(open(f))
    except Exception as e:
        bad.append((f, str(e)))
print("checked", len(files), "json files; invalid:", bad or "none")
sys.exit(1 if bad else 0)
PY

echo "== Step 4: install Claude Code CLI (local) =="
if [ ! -x "$CLI" ]; then
  mkdir -p "$REPO/.localsetup"
  ( cd "$REPO/.localsetup" && npm init -y >/dev/null && npm install @anthropic-ai/claude-code )
fi
"$CLI" --version

echo "== Step 5: add marketplace =="
"$CLI" plugin marketplace add anthropics/knowledge-work-plugins || true

echo "== Step 6: install plugins one by one =="
for p in productivity sales customer-support product-management marketing \
         legal finance data enterprise-search bio-research \
         cowork-plugin-management design engineering human-resources \
         operations small-business pdf-viewer; do
  echo "-- $p"
  "$CLI" plugin install "$p@knowledge-work-plugins" || echo "  already installed or failed: $p"
done

echo "== Step 7: verify =="
"$CLI" plugin list

echo
echo "Next: run $CLI and log in with /login"
