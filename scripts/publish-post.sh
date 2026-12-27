#!/usr/bin/env bash
# Move a draft into _posts/ with today's date so it is published on the next push.
# Usage: scripts/publish-post.sh _drafts/my-post.md
set -euo pipefail
cd "$(dirname "$0")/.."

draft="${1:?Usage: scripts/publish-post.sh _drafts/my-post.md}"
draft="${draft#./}"
[[ -f "$draft" ]] || { echo "No such draft: $draft" >&2; exit 1; }
[[ "$draft" == _drafts/*.md ]] || { echo "Expected a file in _drafts/" >&2; exit 1; }

target="_posts/$(date +%Y-%m-%d)-$(basename "$draft")"
[[ -e "$target" ]] && { echo "Already exists: $target" >&2; exit 1; }

if git ls-files --error-unmatch "$draft" >/dev/null 2>&1; then git mv "$draft" "$target"; else mv "$draft" "$target"; fi
echo "Published as $target"
echo "Commit and push to put it live."
