#!/usr/bin/env bash
set -euo pipefail

ROOT="/Users/jsg/.openclaw/workspace/command-center"
cd "$ROOT"

# 1) refresh status data
bash "$ROOT/scripts/update-status.sh"

# 2) commit only if changes exist
if ! git diff --quiet -- data/status.json; then
  git add data/status.json
  git commit -m "chore(command-center): 12h status refresh"
  git push origin main
  echo "Pushed updated status.json"
else
  echo "No status changes to commit"
fi
