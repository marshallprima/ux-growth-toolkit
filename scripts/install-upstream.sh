#!/usr/bin/env bash
set -euo pipefail

# Installs the 22 currently approved upstream skills into the current project.
# churn-prevention is intentionally omitted pending review of its Critical
# Snyk warning from the 2026-12-14 installation audit.
# Upstream source: https://github.com/coreyhaines31/marketingskills
npx skills add coreyhaines31/marketingskills --skill \
  product-marketing customer-research competitor-profiling competitors marketing-psychology copywriting copy-editing emails sms image cro onboarding popups offers paywalls signup referrals marketing-loops ab-testing analytics launch pricing
