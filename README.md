# Bash IT Automation

Bash scripts I built as a systems/IT administrator for macOS endpoint deployment
(FortiClient VPN via Fortinet EMS), plus install, cron, and diagnostic helpers.

**Skills demonstrated:** macOS packaging & deployment (`hdiutil`, `.pkg`/`.dmg`,
launch agents), FortiClient/EMS enrollment, cron scheduling, curl-based API calls,
and shell scripting with error handling.

> **Security:** EMS invitation codes, API keys, tokens, and emails have been replaced
> with `<REDACTED_*>` placeholders. Supply your own values before running.

## FortiClient deployment

| Script | What it does |
|---|---|
| `InstallFortiClient.sh` / `InstallFortiClient2.sh` | Download, mount, and install FortiClient on macOS |
| `FC Post-install Script (Final).sh` | Post-install: register with EMS via invitation code and configure the VPN gateway |
| `FC Post-install script v1(Successful).sh` | Earlier working version of the post-install flow |

## Install, cron & maintenance

| Script | What it does |
|---|---|
| `Plash install.sh` | Installs the Plash app (Homebrew Cask with GitHub-release fallback) |
| `check_device_limit_cronjob.sh` | Cron wrapper for the Kandji device-limit check |
| `monthly_confluence_vscode_runner.sh` | Cron runner for the monthly Confluence audit |
| `migration_assistant_fix_cleanup_kandji_profiles.sh` | Cleans up stale Kandji configuration profiles |

## Admin & diagnostics

| Script | What it does |
|---|---|
| `Claude API check.sh` | Validates an Anthropic Admin API key from the shell |
| `pagerduty script diagnostic.sh` | Runs the PagerDuty license alert with env vars set |
| `pull atlassian user.sh` | Looks up an Atlassian user via the API |
| `Delete Customer Account.sh` | Queries the Jira Service Desk customer API |

## Disclaimer

Provided as-is. Some scripts require sudo or perform destructive actions — review before running.
