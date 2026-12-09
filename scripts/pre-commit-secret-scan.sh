#!/usr/bin/env bash
# Simple pre-commit hook that blocks obvious secrets.
# Install: cp scripts/pre-commit-secret-scan.sh .git/hooks/pre-commit && chmod +x .git/hooks/pre-commit
set -euo pipefail

PATTERNS='(AKIA[0-9A-Z]{16}|-----BEGIN (RSA |EC )?PRIVATE KEY-----|password\s*=\s*["'"'"'][^"'"'"']+["'"'"']|api[_-]?key\s*[:=]\s*["'"'"'][^"'"'"']+["'"'"']|ghp_[A-Za-z0-9]{36})'

if git diff --cached -U0 | grep -E "^\+" | grep -Eiq "$PATTERNS"; then
  echo "Possible secret detected in staged changes. Commit blocked."
  echo "Review with: git diff --cached"
  exit 1
fi
