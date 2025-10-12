#!/bin/bash
set -euo pipefail

echo "Installing TTS Server..."

# Activate the virtual environment first
echo "Activating Python virtual environment..."
cd dockerless
source .venv/bin/activate
cd ..

# Set Python library path for Rust build (must be set before cargo install)
export LD_LIBRARY_PATH=$(python -c 'import sysconfig; print(sysconfig.get_config_var("LIBDIR"))')

# Fix for GCC 15 compatibility
export CXXFLAGS="-include cstdint"

# Install moshi-server with CUDA support
echo "Installing moshi-server with CUDA support..."
cargo install --features cuda moshi-server@0.6.3

echo "TTS server installed successfully!"
