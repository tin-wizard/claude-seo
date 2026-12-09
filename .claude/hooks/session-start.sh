#!/bin/bash
# SessionStart hook for Claude Code cloud sessions: installs dependencies when the lockfile changed.
# Local sessions: no-op. Never fails the session; a failed install only warns.
set -uo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi
cd "${CLAUDE_PROJECT_DIR:-$(pwd)}"

stamp=".claude/.session-start-hash"
hash="$(cat requirements.txt | sha1sum | cut -d' ' -f1)"
if [ -f "$stamp" ] && [ "$(cat "$stamp")" = "$hash" ]; then
  exit 0
fi
if pip install --quiet -r requirements.txt; then
  echo "$hash" > "$stamp"
else
  echo "warn: dependency install failed; tests and linters may not run"
fi
exit 0
