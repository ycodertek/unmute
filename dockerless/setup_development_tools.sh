#!/bin/bash
set -euo pipefail

echo "Installing Development Tools..."

# Install uv (Python package manager)
echo "Installing uv..."
curl -LsSf https://astral.sh/uv/install.sh | sh
source $HOME/.local/bin/env

# Install Rust
echo "Installing Rust..."
curl https://sh.rustup.rs -sSf | sh -s -- -y
source "$HOME/.cargo/env"

# Install pnpm (Node.js package manager)
echo "Installing pnpm..."
curl -fsSL https://get.pnpm.io/install.sh | sh -
source /root/.bashrc

echo "Development tools installed successfully!"
echo "Please run 'source ~/.bashrc' or start a new terminal to use the installed tools."
