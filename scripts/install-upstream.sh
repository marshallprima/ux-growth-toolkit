#!/usr/bin/env bash
set -euo pipefail

# Installs selected upstream skills into the current project using the Skills CLI.
# Upstream source: https://github.com/coreyhaines31/marketingskills
npx skills add coreyhaines31/marketingskills --skill \
  product-marketing customer-research competitor-profiling competitors marketing-psychology copywriting copy-editing emails sms image cro onboarding popups offers paywalls signup churn-prevention referrals marketing-loops ab-testing analytics launch pricing
