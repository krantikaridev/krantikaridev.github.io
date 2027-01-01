#!/usr/bin/env bash
# Repository checks. Run before every pull request; CI runs the same script.
set -euo pipefail

ROOT=$(git rev-parse --show-toplevel)
cd "$ROOT"

bash scripts/checks/no-large-files.sh
bash scripts/checks/published-files.sh
printf '%s\n' "checks passed"
