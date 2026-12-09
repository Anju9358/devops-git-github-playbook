#!/usr/bin/env bash
# Usage: ./scripts/setup-branch-protection.sh <owner>/<repo>
# Requires: GitHub CLI (gh) authenticated with admin rights on the repo.
set -euo pipefail

REPO="${1:?usage: $0 owner/repo}"

gh api -X PUT "repos/${REPO}/branches/main/protection" --input - <<JSON
{
  "required_status_checks": { "strict": true, "contexts": ["lint-and-test", "docker-build", "secret-scan"] },
  "enforce_admins": true,
  "required_pull_request_reviews": {
    "required_approving_review_count": 2,
    "dismiss_stale_reviews": true,
    "require_code_owner_reviews": true
  },
  "restrictions": null,
  "required_linear_history": true,
  "allow_force_pushes": false,
  "allow_deletions": false,
  "required_conversation_resolution": true
}
JSON
echo "Branch protection applied to ${REPO}:main"
