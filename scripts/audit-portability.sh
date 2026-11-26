#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# audit-portability.sh
# Verifies clean-room IP hygiene before committing to your personal repo.
# ==============================================================================

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

FAILED=0

echo "Running clean-room portability audit..."

# 1. Ensure work-context/ is never tracked or staged
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  TRACKED_WORK="$(git ls-files 'work-context*' ':!work-context.example/**' || true)"
  if [[ -n "$TRACKED_WORK" ]]; then
    echo "FAIL: Tracked files found outside work-context.example/:"
    echo "$TRACKED_WORK"
    FAILED=1
  fi
fi

# 2. Scan tracked/portable directories for obvious secret or email patterns
SCAN_DIRS=(agents playbooks skills templates adapters scripts README.md AGENTS.md ROADMAP.md)
SECRET_PATTERN='(AKIA[0-9A-Z]{16}|ghp_[A-Za-z0-9]{36}|xox[baprs]-[A-Za-z0-9-]+|sk-[A-Za-z0-9]{20,}|BEGIN (RSA|EC|OPENSSH) PRIVATE KEY)'

if grep -rnE "$SECRET_PATTERN" "${SCAN_DIRS[@]}" 2>/dev/null; then
  echo "FAIL: Potential credential or secret pattern detected."
  FAILED=1
fi

# 3. Optional employer-specific blocklist (create gitignored .portability-blocklist, one regex/term per line)
if [[ -f ".portability-blocklist" ]]; then
  echo "Checking against .portability-blocklist..."
  while IFS= read -r term || [[ -n "$term" ]]; do
    [[ -z "$term" || "$term" =~ ^# ]] && continue
    if grep -rniE "$term" "${SCAN_DIRS[@]}" 2>/dev/null; then
      echo "FAIL: Employer-specific term matched blocklist entry: $term"
      FAILED=1
    fi
  done < ".portability-blocklist"
else
  echo "Note: No .portability-blocklist found. Add employer names/codenames there (gitignored) for extra protection."
fi

if [[ "$FAILED" -ne 0 ]]; then
  echo "Audit FAILED. Clean up flagged items before committing."
  exit 1
fi

echo "Audit PASSED. Portable core is clean."
