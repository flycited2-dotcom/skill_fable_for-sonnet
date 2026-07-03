#!/usr/bin/env bash
# Validates fable-mind skill set structure. Run from repo root: bash tools/validate-skills.sh
set -u
cd "$(dirname "$0")/.."
FAIL=0
err() { echo "FAIL: $*"; FAIL=1; }

EXPECTED="fable-core deep-reasoning idea-factory spec-and-plan system-mapping context-first surgical-coding root-cause-debugging red-team-review prove-it agent-orchestra ui-design-craft prompt-crafting seo-craft marketing-copy data-insight project-steering total-recall"

count=$(ls -d skills/*/ 2>/dev/null | wc -l)
[ "$count" -eq 18 ] || err "expected 18 skill folders, found $count"

for name in $EXPECTED; do
  f="skills/$name/SKILL.md"
  [ -f "$f" ] || { err "$f missing"; continue; }

  # frontmatter name matches folder
  fm_name=$(awk -F': ' '/^name:/{print $2; exit}' "$f" | tr -d '\r')
  [ "$fm_name" = "$name" ] || err "$name: frontmatter name is '$fm_name'"
  echo "$fm_name" | grep -Eq '^[a-z0-9-]+$' || err "$name: invalid chars in name"

  # description: present, <=1024 chars, starts with Use, has RU triggers
  desc=$(awk '/^description:/{sub(/^description: */,""); print; exit}' "$f" | tr -d '\r')
  [ -n "$desc" ] || err "$name: description missing"
  dlen=${#desc}
  [ "$dlen" -le 1024 ] || err "$name: description $dlen chars (>1024)"
  case "$desc" in Use*) ;; *) err "$name: description must start with 'Use'";; esac
  echo "$desc" | grep -q "RU:" || err "$name: no Russian trigger keywords"

  # frontmatter total <=1024
  fmlen=$(awk '/^---$/{c++; next} c==1{print}' "$f" | wc -c)
  [ "$fmlen" -le 1024 ] || err "$name: frontmatter $fmlen chars (>1024)"

  # body word budget
  words=$(awk '/^---$/{c++; next} c>=2{print}' "$f" | wc -w)
  [ "$words" -le 560 ] || err "$name: body $words words (budget 560)"
  echo "OK  $name (${words}w, desc ${dlen}c)"
done

# fable-core must reference every other skill
for name in $EXPECTED; do
  [ "$name" = "fable-core" ] && continue
  grep -q "$name" skills/fable-core/SKILL.md || err "fable-core does not reference $name"
done

# JSON validity
for j in .claude-plugin/plugin.json .claude-plugin/marketplace.json; do
  python -c "import json,sys; json.load(open(sys.argv[1], encoding='utf-8'))" "$j" 2>/dev/null \
    || err "$j: invalid JSON"
done

[ "$FAIL" -eq 0 ] && echo "ALL CHECKS PASSED" || echo "VALIDATION FAILED"
exit $FAIL
