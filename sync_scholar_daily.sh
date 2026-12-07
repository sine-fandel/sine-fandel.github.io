#!/bin/bash
# Daily Google Scholar sync invoked by launchd. Run from a stable environment
# (the /tmp venv is periodically cleaned by macOS).
set -u

SITE="/Users/fangzhengxin/WorkBuddy/spaces/2026_11_15_22-46-17/site"
PYTHON="/Users/fangzhengxin/.scholar-sync-venv/bin/python"
LOG="/Users/fangzhengxin/.scholar-sync.log"

export PATH="/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin"

echo "===== $(date '+%Y-%m-%d %H:%M:%S %z') =====" >> "$LOG"
cd "$SITE" || { echo "ERROR: site directory missing" >> "$LOG"; exit 1; }
PYTHON="$PYTHON" ./sync_scholar.sh >> "$LOG" 2>&1
status=$?
echo "exit=$status" >> "$LOG"

# Keep the log bounded (~100 KB after trimming).
if [ "$(wc -c < "$LOG" | tr -d ' ')" -gt 200000 ]; then
  tail -c 100000 "$LOG" > "$LOG.tmp" && mv "$LOG.tmp" "$LOG"
fi
exit "$status"
