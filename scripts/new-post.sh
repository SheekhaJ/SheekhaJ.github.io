#!/usr/bin/env bash
# Create a new draft post in _drafts/.
# Usage: scripts/new-post.sh "Post title" ["Category"]
# Categories in use: "Engineering", "Career Growth", "Productivity Blog"
set -euo pipefail
cd "$(dirname "$0")/.."

title="${1:?Usage: scripts/new-post.sh \"Post title\" [\"Category\"]}"
category="${2:-Engineering}"
slug="$(printf '%s' "$title" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g')"
file="_drafts/${slug}.md"
q="'"
yaml_title="${title//$q/$q$q}"   # escape single quotes for YAML

if [[ -e "$file" ]]; then echo "Already exists: $file" >&2; exit 1; fi

cat > "$file" <<POST
---
title: '${yaml_title}'
description: >-
  One or two sentences shown in search results and link previews.
categories:
  - ${category}
tags: []   # e.g. [ai-tips, job-search, podcasts]
---

Write your intro here. The first paragraph is used as the excerpt.

## Section heading

<!-- Images: put files in assets/images/posts/${slug}/ and reference them like this:
![Alt text describing the image](/assets/images/posts/${slug}/example.png) -->
POST

echo "Created $file"
echo "Preview: bundle exec jekyll serve --drafts --livereload  ->  http://localhost:4000"
