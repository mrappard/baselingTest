#!/usr/bin/env bash
set -euo pipefail

if ! command -v gh >/dev/null 2>&1; then
  echo "gh CLI is required"
  exit 1
fi

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 OWNER/REPO"
  exit 1
fi

REPO="$1"

cat <<MSG
This script is a scaffold.
Use it to apply repository settings after you customize docs/github-rulesets.json.
Typical next steps:
  1. Enable auto-delete head branches in GitHub settings
  2. Apply rulesets with gh api
  3. Restrict branch creation and push rights to admins / maintainers
MSG

# Example: enable auto-delete merged branches
# gh api -X PATCH repos/$REPO -f delete_branch_on_merge=true

# Example: upload ruleset payload after editing it for the repo
# gh api -X POST repos/$REPO/rulesets --input docs/github-rulesets.json
