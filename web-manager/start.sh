#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
# Default password for trusted LAN use; set this environment variable to change it.
# An explicitly empty value disables login.
export CLASH_WEB_PASSWORD="${CLASH_WEB_PASSWORD-123456}"
export CLASH_WEB_HOST="${CLASH_WEB_HOST:-0.0.0.0}"
export CLASH_WEB_PORT="${CLASH_WEB_PORT:-8787}"
exec node server.js
