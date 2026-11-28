#!/bin/sh
# Fails when an added line carries an em-dash (brand-voice ban). Only added lines count, because
# older specs and plans still hold em-dashes and rewriting history is not worth it.
# Usage: scripts/check-em-dash.sh [git diff revision args]   (default: --cached, the staged diff)
set -eu

repo_root=$(git rev-parse --show-toplevel)
cd "$repo_root"

[ "$#" -eq 0 ] && set -- --cached

dash=$(printf '\342\200\224')

hits=$(git diff --no-color --no-ext-diff -U0 "$@" -- . \
  ':(exclude).claude/skills/' \
  ':(exclude)CHANGELOG.md' |
  awk -v dash="$dash" '
    /^\+\+\+ / { file = substr($0, 7); next }
    /^\+/ && index($0, dash) { print "  " file ": " substr($0, 2) }
  ')

[ -z "$hits" ] && exit 0

cat >&2 <<EOF
Em-dash found on added lines (brand-voice ban). Rewrite with commas, colons or parentheses:
$hits
EOF
exit 1
