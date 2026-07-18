#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
LOG_FILE="$REPO_ROOT/cron_log.txt"

# ─── CONFIGURATION ────────────────────────────────────────────
ATLASSIAN_ORG_ID="<REDACTED_ATLASSIAN_ORG_ID>"
ATLASSIAN_USER_ACCOUNT_ID="<REDACTED_ATLASSIAN_ACCOUNT_ID>"
ATLASSIAN_API_TOKEN="<REDACTED_ATLASSIAN_API_TOKEN>"
# ──────────────────────────────────────────────────────────────

timestamp() {
  date "+%Y-%m-%d %H:%M:%S"
}

log() {
  local level="$1"
  local message="$2"
  local line
  line="[$(timestamp)] [pull-atlassian-user] [$level] $message"
  printf "%s\n" "$line" | tee -a "$LOG_FILE"
}

require_env() {
  local var_name="$1"
  if [[ -z "${!var_name:-}" ]]; then
    log "ERROR" "Missing required environment variable: $var_name"
    return 1
  fi
}

main() {
  require_env "ATLASSIAN_ORG_ID"           || exit 1
  require_env "ATLASSIAN_USER_ACCOUNT_ID"  || exit 1
  require_env "ATLASSIAN_API_TOKEN"        || exit 1

  local url
  url="https://api.atlassian.com/admin/v1/orgs/${ATLASSIAN_ORG_ID}/users/${ATLASSIAN_USER_ACCOUNT_ID}"

  local response_file
  response_file="$(mktemp)"
  trap 'rm -f "$response_file"' EXIT

  log "INFO" "Starting user fetch for account ${ATLASSIAN_USER_ACCOUNT_ID}"

  local http_code
  http_code="$(curl --silent --show-error \
    --max-time 30 \
    --request GET \
    --url "$url" \
    --header "Authorization: Bearer ${ATLASSIAN_API_TOKEN}" \
    --header "Accept: application/json" \
    --output "$response_file" \
    --write-out "%{http_code}")"

  if [[ "$http_code" =~ ^2 ]]; then
    log "INFO" "Request succeeded with HTTP $http_code"
    log "INFO" "Response body:"
    jq '.' "$response_file" | tee -a "$LOG_FILE"
    printf "\n"
  else
    log "ERROR" "Request failed with HTTP $http_code"
    log "ERROR" "Response body:"
    jq '.' "$response_file" | tee -a "$LOG_FILE"
    printf "\n"
    exit 1
  fi

  log "INFO" "Completed user fetch"
}

main "$@"