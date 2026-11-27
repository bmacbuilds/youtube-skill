#!/usr/bin/env bash
# Removes YouTube: only the skill folders our installer marked as ours. Nothing you made with it is ever touched.
set -euo pipefail
MARKER=".youtube-install"
COMMANDS="script package edit comment plan viral retention shorts seo chapters audit"   # written by scripts/sync.py from skill.json
removed=0
for base in youtube bmac-youtube; do
  for name in "$base" $(for s in $COMMANDS; do printf '%s-%s ' "$base" "$s"; done); do
    dir="$HOME/.claude/skills/$name"
    [ -e "$dir" ] || continue
    if [ -f "$dir/$MARKER" ]; then
      rm -rf "$dir"; removed=$((removed + 1))
    else
      printf 'Left %s alone: YouTube did not install it.\n' "$dir"
    fi
  done
done
if [ "$removed" -gt 0 ]; then printf 'Removed YouTube (%s skill folders).\n' "$removed"; else printf 'YouTube was not installed.\n'; fi
