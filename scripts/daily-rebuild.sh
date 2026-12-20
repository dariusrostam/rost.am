#!/usr/bin/env bash
# Tägliches Neubauen der Website, damit der Bluesky-Feed auf der Startseite
# aktuell bleibt. Legt per GitHub-API einen leeren Commit auf main an
# (gleicher Dateibaum wie der letzte Commit); der Push löst den Build aus.
# Arbeitet nicht in der lokalen Arbeitskopie, stört also keine laufenden Änderungen.
# Aufruf: daily-rebuild.sh [--dry-run]
set -euo pipefail

REPO="dariusrostam/rost.am"
BRANCH="main"
MSG="Trigger rebuild to refresh Bluesky feed"

head=$(gh api "repos/$REPO/git/ref/heads/$BRANCH" --jq .object.sha)
tree=$(gh api "repos/$REPO/git/commits/$head" --jq .tree.sha)

if [[ "${1:-}" == "--dry-run" ]]; then
  echo "$(date -Is) dry-run: main=$head tree=$tree – nichts gepusht"
  exit 0
fi

new=$(gh api "repos/$REPO/git/commits" \
  -f message="$MSG" -f tree="$tree" -f "parents[]=$head" \
  -f "author[name]=Darius" -f "author[email]=trash@rost.am" --jq .sha)
gh api -X PATCH "repos/$REPO/git/refs/heads/$BRANCH" -f sha="$new" >/dev/null
echo "$(date -Is) ok: $new"
