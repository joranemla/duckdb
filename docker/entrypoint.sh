#!/usr/bin/env bash
# automated-pentest container entrypoint (issue #129)
set -euo pipefail

ROOT="${REVERSE_SKILL_ROOT:-/opt/automated-pentest}"
cd "$ROOT" 2>/dev/null || cd /home/analyst

if [ -d "$ROOT/skills" ] && [ -d "$ROOT/kali" ]; then
  echo "automated-pentest package: $ROOT"
  echo "tools index: bash skills/scripts/refresh-tool-index.sh  (or kali/scripts/refresh-tool-index.sh)"
  echo "router:      bash skills/scripts/master-route.sh --hint \"<task>\""
  echo "case gate:   bash skills/scripts/case-init.sh --hint \"<task>\" --case-name <case>"
  echo "workdirs:    /home/analyst/work  (mounts to ./work on host via compose)"
else
  echo "WARN: package not mounted at $ROOT — mount the repo: -v \"\$PWD\":/opt/automated-pentest" >&2
fi

exec "$@"
