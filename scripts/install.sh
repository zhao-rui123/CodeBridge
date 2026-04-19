#!/bin/bash
# AI Coder Install Script

set -e

echo "Installing AI Coder..."

# Create config directory
mkdir -p ~/.ai_coder

# Copy template config if not exists
if [ ! -f ~/.ai_coder/config.yaml ]; then
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    cp "$SCRIPT_DIR/../config/template.yaml" ~/.ai_coder/config.yaml
    echo "Created config file: ~/.ai_coder/config.yaml"
fi

# Install package
cd "$(dirname "${BASH_SOURCE[0]}")/.."
pip3 install -e .

echo "Installation complete!"
echo "Run 'python3 -m ai_coder doctor' to verify setup."
