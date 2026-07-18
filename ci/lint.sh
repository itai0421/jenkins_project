#!/usr/bin/env bash
set -euo pipefail   # עצירה על כל שגיאה

SERVICE=$1   # שם השירות
LANG=$2      # שפה (node/python/go)

case "$LANG" in
  node)
    cd "$SERVICE"
    npm install            # התקנת תלויות
    npx eslint src         # הרצת ESLint
    ;;
  python)
    cd "$SERVICE"
    pip install -r requirements.txt   # התקנת תלויות
    flake8 app                        # הרצת Flake8
    ;;
  go)
    cd "$SERVICE"
    golangci-lint run ./...           # הרצת golangci-lint
    ;;
esac
