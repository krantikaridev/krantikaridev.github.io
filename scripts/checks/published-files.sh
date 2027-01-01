#!/usr/bin/env bash
# Fail when a tracked top-level file or folder would be published by GitHub Pages
# but is not a page. Pages are *.html files at the top level. Dotfiles and
# _config.yml are never published. Everything else must be listed under
# `exclude:` in _config.yml.
set -euo pipefail

ROOT=$(git rev-parse --show-toplevel)
cd "$ROOT"

if [[ ! -f _config.yml ]]; then
  printf '%s\n' "missing _config.yml: agent files would be published" >&2
  exit 1
fi

excluded=$(sed -n '/^exclude:/,/^[^[:space:]-]/{s/^[[:space:]]*-[[:space:]]*//p}' _config.yml | sed 's/[[:space:]]*$//; s:/$::')

fail=0
while IFS= read -r top; do
  case "$top" in
    .*|_config.yml|*.html) continue ;;
  esac
  if ! grep -qxF -- "$top" <<<"$excluded"; then
    printf '%s\n' "not excluded from the published site: ${top}. Add it under exclude: in _config.yml." >&2
    fail=1
  fi
done < <(git ls-files | cut -d/ -f1 | sort -u)

exit "$fail"
