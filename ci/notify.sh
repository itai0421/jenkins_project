#!/usr/bin/env bash
set -euo pipefail

STATUS=$1   # success / failure

# שליחת הודעה ל־Slack באמצעות webhook
curl -X POST -H 'Content-type: application/json' \
  --data "{\"text\":\"Jenkins CI finished with status: $STATUS\"}" \
  "$SLACK_WEBHOOK_URL"
