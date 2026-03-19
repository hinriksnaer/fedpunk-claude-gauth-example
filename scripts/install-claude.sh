#!/usr/bin/env bash
# Install Claude Code

set -e

echo ""
echo "→ Installing Claude Code..."
if ! command -v claude &> /dev/null; then
    curl -fsSL https://claude.ai/install.sh | bash
    echo "✓ Claude Code installed"
else
    echo "✓ Claude Code already installed"
fi
