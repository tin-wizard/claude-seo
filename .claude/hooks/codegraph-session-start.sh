#!/usr/bin/env bash
# SessionStart hook: make sure the CodeGraph CLI exists and this repo is indexed.
# Safe to run on every session, locally or in a cloud container. Never blocks the session on failure.
set -u
VERSION="1.6.7"
cd "${CLAUDE_PROJECT_DIR:-$PWD}" || exit 0
export CODEGRAPH_TELEMETRY=0

if ! command -v codegraph >/dev/null 2>&1; then
  npm install -g "@colbymchenry/codegraph@${VERSION}" >/dev/null 2>&1 || exit 0
fi

if [ -f .codegraph/codegraph.db ]; then
  codegraph sync --quiet >/dev/null 2>&1 || true      # existing checkout: catch up on changes
else
  codegraph init --yes >/dev/null 2>&1 || true        # fresh clone or cloud container: build the index
fi
exit 0
