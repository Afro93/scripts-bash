# Bash IT Automation Scripts

Bash scripts for macOS endpoint deployment (FortiClient install + EMS/VPN setup),
plus small install, cron, and diagnostic helpers.

> **Secrets removed.** EMS invitation codes, API keys, tokens, and emails were
> replaced with `<REDACTED_*>` placeholders. Supply your own values before running.

## Contents
- **FortiClient:** `InstallFortiClient*.sh`, `FC Post-install *`
- **Install/cron helpers:** `Plash install.sh`, `check_device_limit_cronjob.sh`,
  `monthly_confluence_vscode_runner.sh`, `migration_assistant_fix_cleanup_kandji_profiles.sh`
- **Diagnostics/admin:** `Claude API check.sh`, `pagerduty script diagnostic.sh`,
  `pull atlassian user.sh`, `Delete Customer Account.sh`

## Disclaimer
Provided as-is. Some scripts require sudo or perform destructive actions — review
before running.
