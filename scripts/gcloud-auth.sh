#!/usr/bin/env bash
# Google Cloud authentication setup

set -e

# Check if authentication should be run
if [ "$FEDPUNK_PARAM_CLAUDE_GCLOUD_AUTH" = "no" ]; then
    echo ""
    echo "⊘ Skipping Google Cloud authentication (parameter set to 'no')"
    echo ""
    exit 0
fi

echo ""
echo "→ Setting up Google Cloud authentication..."
echo "  This will open a browser for authentication."
echo ""

gcloud auth application-default login

echo ""
echo "✓ Google Cloud authentication configured"
