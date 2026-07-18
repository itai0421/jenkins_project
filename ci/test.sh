#!/usr/bin/env bash
set -euo pipefail

SERVICE=$1
LANG=$2

case "$LANG" in
  node)
    cd "$SERVICE"
    npm test -- --reporters=junit   # הרצת Jest + דוחות JUnit
    ;;
  python)
    cd "$SERVICE"
    pytest tests --junitxml=test-results/results.xml --cov=app   # pytest + coverage
    ;;
  go)
    cd "$SERVICE"
    go test ./... -v   # הרצת בדיקות Go
    ;;
esac
