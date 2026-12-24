#!/usr/bin/env bash
set -euo pipefail

case "$1" in
  radar)
    git add -- src/data.ts public/data.json public/data/ AI_RADAR.md README.md supabase/seed_entries.sql
    message="sync AI trends, catalog metrics & ecosystem health"
    model_file=public/data/latest_added_model.txt
    if [[ -s "$model_file" ]] && ! git diff --cached --quiet -- "$model_file"; then
      message="queue $(head -n 1 "$model_file") for review & sync AI radar"
    fi
    ;;
  leaderboard)
    git add -- src/data/leaderboardData.ts public/data/github_action_logs.json
    message="daily sync frontier benchmark metrics"
    ;;
  *) exit 2 ;;
esac

if git diff --cached --quiet; then
  echo "No $1 updates to publish." | tee -a "$GITHUB_STEP_SUMMARY"
  exit 0
fi

git diff --cached --name-only -z -- '*.json' |
  node -e 'const fs = require("node:fs"); for (const file of fs.readFileSync(0,"utf8").split("\0").filter(Boolean)) JSON.parse(fs.readFileSync(file,"utf8"))'

git -c user.name="Sabareesh G" -c user.email="sabareeshgm47@gmail.com" commit -m "chore($1): $message [skip ci]"
git pull --rebase origin "$GITHUB_REF"
git push origin "HEAD:$GITHUB_REF"
{
  echo "### Published $1 updates"
  echo '```'
  git show --stat --format=short HEAD
  echo '```'
} >> "$GITHUB_STEP_SUMMARY"
