#!/usr/bin/env bash
# Hermetic tests for scripts/checks/published-files.sh: one PASS and one FAIL case,
# each in a throwaway git repository with made-up files.
set -euo pipefail

ROOT=$(git rev-parse --show-toplevel)
CHECK="$ROOT/scripts/checks/published-files.sh"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

make_repo() {
  local dir=$1
  mkdir -p "$dir/docs"
  git -C "$dir" init -q
  printf '%s\n' '<!DOCTYPE html><title>t</title>' > "$dir/index.html"
  printf '%s\n' 'x' > "$dir/AGENTS.md"
  printf '%s\n' 'x' > "$dir/docs/NOTE.md"
}

pass=0

# PASS: every non-page file is excluded.
make_repo "$work/ok"
printf 'exclude:\n  - AGENTS.md\n  - docs/\n' > "$work/ok/_config.yml"
git -C "$work/ok" add -A
if (cd "$work/ok" && bash "$CHECK") >/dev/null 2>&1; then
  printf '%s\n' "ok: all agent files excluded"
else
  printf '%s\n' "FAIL: check rejected a repository with every agent file excluded" >&2
  pass=1
fi

# FAIL: AGENTS.md is tracked but not excluded.
make_repo "$work/bad"
printf 'exclude:\n  - docs/\n' > "$work/bad/_config.yml"
git -C "$work/bad" add -A
if out=$(cd "$work/bad" && bash "$CHECK" 2>&1); then
  printf '%s\n' "FAIL: check passed although AGENTS.md is not excluded" >&2
  pass=1
elif grep -q 'AGENTS.md' <<<"$out"; then
  printf '%s\n' "ok: missing exclude is reported"
else
  printf '%s\n' "FAIL: check failed but did not name AGENTS.md: $out" >&2
  pass=1
fi

exit "$pass"
