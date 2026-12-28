#!/usr/bin/env bash
set -euo pipefail

# Restore only the approved upstream skills recorded in skills-lock.json.
# --frozen-lockfile verifies the pinned commits and content hashes and prevents
# accidental updates from the upstream repository's moving default branch.
# The original upstream churn-prevention skill is intentionally not in the lock;
# the custom replacement is tracked directly in this repository.
npx skills install --frozen-lockfile
