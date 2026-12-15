#!/usr/bin/env bash
# Publishes branch "next" at https://systemata.co/preview/ (live site stays as main).
# Usage: tools/deploy-preview.sh   (run from the repo root after pushing "next")
set -euo pipefail
git fetch -q origin main next
tmp=$(mktemp -d)
git worktree add -q --detach "$tmp" origin/main
mkdir -p "$tmp/preview"
git archive origin/next | tar -x -C "$tmp/preview"
rm -rf "$tmp/preview/CNAME" "$tmp/preview/.github" "$tmp/preview/tools" "$tmp/preview/.claude" "$tmp/preview/preview"
( cd "$tmp" && git add -A && git -c user.name=Systemata -c user.email=noreply@systemata.co commit -qm "Preview of next" && git push -qf origin HEAD:gh-pages )
git worktree remove --force "$tmp"
echo "Preview live in ~1 minute: https://systemata.co/preview/"
