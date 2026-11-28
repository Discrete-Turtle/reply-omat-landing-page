#!/bin/sh
# Re-applies the local renames to vendored mattpocock skills after a skills install or update.
# Idempotent. Why the renames exist: docs/agents/vendored-skill-patches.md.
set -eu

repo_root=$(git rev-parse --show-toplevel)
cd "$repo_root"

old=code-review
new=two-axis-review

if [ -d ".claude/skills/$old" ]; then
  rm -rf ".claude/skills/$new"
  mv ".claude/skills/$old" ".claude/skills/$new"
fi

grep -rl -e "$old" .claude/skills | while read -r file; do
  sed -i.bak "s/$old/$new/g" "$file" && rm "$file.bak"
done

node -e '
  const fs = require("fs");
  const lock = JSON.parse(fs.readFileSync("skills-lock.json", "utf8"));
  const [oldName, newName] = process.argv.slice(1);
  if (lock.skills[oldName]) {
    lock.skills[newName] = lock.skills[oldName];
    delete lock.skills[oldName];
    lock.skills = Object.fromEntries(Object.entries(lock.skills).sort(([a], [b]) => (a < b ? -1 : a > b ? 1 : 0)));
    fs.writeFileSync("skills-lock.json", JSON.stringify(lock, null, 2) + "\n");
  }
' "$old" "$new"

scripts/check-vendored-skills.sh
