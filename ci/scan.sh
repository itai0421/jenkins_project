#!/usr/bin/env bash
set -euo pipefail

TARGET=$1   # תיקיית השירות
TYPE=$2     # סוג הסריקה

case "$TYPE" in
  secrets)
    gitleaks detect --source .   # סריקת סודות
    ;;
  bandit)
    cd "$TARGET"
    bandit -r app                # סריקת SAST לפייתון
    ;;
  npm-audit)
    cd "$TARGET"
    npm audit --audit-level=high   # סריקת SAST ל־Node
    ;;
  go-vet)
    cd "$TARGET"
    go vet ./...                   # סריקת SAST ל־Go
    ;;
esac
