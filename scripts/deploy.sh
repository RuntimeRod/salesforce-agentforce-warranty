#!/usr/bin/env bash
# Deploys Lumina Assistência scaffold into the shared org.
# Usage: ./scripts/deploy.sh [org-alias]   (default: portfolio-app)
set -euo pipefail

ORG_ALIAS="${1:-portfolio-app}"

echo ">> Deploying Lumina Assistência to org '$ORG_ALIAS'..."
sf project deploy start --target-org "$ORG_ALIAS" --wait 15 --test-level NoTestRun

echo ">> Assigning permission set Lumina_Agentforce_User..."
sf org assign permset --name Lumina_Agentforce_User --target-org "$ORG_ALIAS" || \
  echo "   (permset not found yet - skipping)"

echo ">> Done. App Launcher → Lumina Assistência"
