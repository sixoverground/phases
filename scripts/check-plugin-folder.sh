#!/usr/bin/env bash
#
# Fails if the plugin folder holds something the plugin directory refuses from
# an organization it has not verified.
#
# The directory scans `plugins/phases/` on the first submission and again for
# every version, so a script, an oversized skill or a path to the icon that
# lands here blocks the next update from reaching anyone who installed from it.
# The directory runs more checks than this one: passing here is necessary, not
# sufficient. CONTRIBUTING.md, "What the plugin folder may hold", has the rules.
#
# Usage: scripts/check-plugin-folder.sh

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root/plugins/phases"

failed=0
limit=$((500 * 1024))
total=0

while IFS= read -r file; do
  case "$file" in
    *.md|*.json) ;;
    *.png|*.jpg|*.jpeg|*.gif|*.webp|*.ico) continue ;;
    LICENSE) ;;
    *) echo "$file: not Markdown, JSON or an allowed image" >&2; failed=1; continue ;;
  esac

  if [ "$(head -c 2 "$file")" = '#!' ]; then
    echo "$file: starts with #!" >&2; failed=1
  fi

  # Claude Code can load a Markdown file with front matter as a command or an
  # agent, so the directory refuses one whose front matter a command can't
  # have. Only a skill's own SKILL.md carries any; an example plan goes in a
  # code block.
  case "$file" in
    skills/*/SKILL.md) ;;
    *.md) if [ "$(head -n 1 "$file")" = '---' ]; then
            echo "$file: starts with front matter; put an example in a code block" >&2; failed=1
          fi ;;
  esac

  total=$((total + $(wc -c < "$file")))

  if grep -nE '\.(png|jpe?g|gif|webp|ico)\b' "$file" | grep -vE 'https?://' >&2; then
    echo "$file: names an image by path (above)" >&2; failed=1
  fi

  if grep -nF '${CLAUDE_' "$file" >&2; then
    echo "$file: uses a \${CLAUDE_...} variable (above)" >&2; failed=1
  fi
done < <(find . -type f | sed 's|^\./||' | sort)

# Text anywhere in the repository that points at the plugin's icon makes the
# directory count the icon as an image the plugin uses, not as its icon. The
# README's header uses its own copy, docs/brand/icon.png.
if git -C "$repo_root" grep -n 'plugins/phases/\.claude-plugin/icon' -- . ':!scripts/check-plugin-folder.sh' >&2; then
  echo "text outside the plugin points at its icon (above); use docs/brand/icon.png" >&2
  failed=1
fi

if [ "$total" -ge "$limit" ]; then
  echo "plugins/phases: $total bytes of text, over the directory's 500 KiB ($limit bytes)" >&2
  failed=1
fi

if [ "$failed" -ne 0 ]; then
  echo "check-plugin-folder: the plugin directory would refuse this folder (see above)" >&2
  exit 1
fi

echo "check-plugin-folder: $total of $limit bytes of text, nothing the directory refuses"
