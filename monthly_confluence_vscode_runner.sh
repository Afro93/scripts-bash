#!/bin/zsh
set -u

SCRIPT_PATH="/Users/youruser/Downloads/SCRIPTS/Powershell Scripts/Monthly Check for View Restrictions in Confluence.ps1"
LOG_PATH="/Users/youruser/Downloads/SCRIPTS/cron_log.txt"
POWERSHELL_BIN="/usr/local/bin/pwsh"

timestamp() {
  date "+%Y-%m-%d %H:%M:%S"
}

DOM="$(date +%d)"
DOW="$(date +%u)"

echo "[$(timestamp)] LaunchAgent trigger received." >> "$LOG_PATH"

# Only run on the first Saturday of the month.
if [[ "$DOW" != "6" ]] || ((10#$DOM > 7)); then
  echo "[$(timestamp)] Skipped: not the first Saturday (day=$DOM, dow=$DOW)." >> "$LOG_PATH"
  exit 0
fi

# Bring VS Code to the front and open the live log file.
/usr/bin/open -a "Visual Studio Code" "$LOG_PATH" >/dev/null 2>&1 || true
/usr/bin/osascript -e 'tell application "Visual Studio Code" to activate' >/dev/null 2>&1 || true

echo "[$(timestamp)] Starting Confluence monthly restriction check." >> "$LOG_PATH"
"$POWERSHELL_BIN" -NoProfile -File "$SCRIPT_PATH" >> "$LOG_PATH" 2>&1
EXIT_CODE=$?

echo "[$(timestamp)] Confluence monthly restriction check finished with exit code $EXIT_CODE." >> "$LOG_PATH"
exit $EXIT_CODE
