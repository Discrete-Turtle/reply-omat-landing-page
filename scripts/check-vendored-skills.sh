#!/bin/sh
# Fails when a vendored skill uses a name this repo renamed locally. A skills update overwrites
# the local patch silently, and a skill named like a Claude Code built-in loses to the built-in
# (code-review), so the calls in /implement would reach the wrong review.
set -eu

repo_root=$(git rev-parse --show-toplevel)
cd "$repo_root"

status=0
for renamed in "code-review:two-axis-review"; do
  old=${renamed%%:*}
  new=${renamed#*:}
  if hits=$(grep -rn -e "$old" .claude/skills); then
    printf 'Vendored skills use "%s", renamed locally to "%s":\n%s\n' "$old" "$new" "$hits" >&2
    status=1
  fi
done

[ "$status" -eq 0 ] || echo "Re-apply the patch: scripts/patch-vendored-skills.sh" >&2
exit "$status"
