#!/bin/bash
set -euo pipefail

echo "Installing System Dependencies..."
apt-get update && apt-get install -y \
  git curl build-essential pkg-config libssl-dev \
  cmake ninja-build libopus-dev

echo "System dependencies installed successfully!"
