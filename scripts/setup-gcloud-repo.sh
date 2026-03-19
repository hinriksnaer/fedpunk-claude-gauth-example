#!/usr/bin/env bash
# Enable Google Cloud repository before package installation

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_FILE="${SCRIPT_DIR}/../google-cloud-sdk.repo"

echo "→ Enabling Google Cloud repository..."

if command -v dnf &> /dev/null; then
    # Fedora/RHEL - Add Google Cloud CLI repository
    if [ ! -f /etc/yum.repos.d/google-cloud-sdk.repo ]; then
        sudo cp "$REPO_FILE" /etc/yum.repos.d/google-cloud-sdk.repo
        echo "✓ Google Cloud repository enabled"
    else
        echo "✓ Google Cloud repository already enabled"
    fi
else
    echo "⚠ Warning: Unsupported package manager. Skipping repository setup."
fi
