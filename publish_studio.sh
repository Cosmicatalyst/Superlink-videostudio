#!/usr/bin/env bash
# Push standalone SUPERLINK Video Studio repo to GitHub
# Usage: bash publish_studio.sh https://github.com/Cosmicatalyst/<REPO_NAME>.git
set -euo pipefail
REMOTE_URL="${1:-}"
cd "$(dirname "$0")"
if [[ -z "$REMOTE_URL" ]]; then
  echo "Usage: bash $0 https://github.com/Cosmicatalyst/<REPO_NAME>.git"
  exit 1
fi
git remote remove origin 2>/dev/null || true
git remote add origin "$REMOTE_URL"
git branch -M main
git push -f -u origin main
echo "✔ Pushed SUPERLINK Video Studio to $REMOTE_URL (authored by Cosmicatalyst)"
