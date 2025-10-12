#!/bin/bash
set -euo pipefail

echo "Preparing TTS Dependencies..."

# Download required dependency files
echo "Downloading TTS dependency files..."
[ -f pyproject.toml ] || wget https://raw.githubusercontent.com/kyutai-labs/moshi/9837ca328d58deef5d7a4fe95a0fb49c902ec0ae/rust/moshi-server/pyproject.toml
[ -f uv.lock ] || wget https://raw.githubusercontent.com/kyutai-labs/moshi/9837ca328d58deef5d7a4fe95a0fb49c902ec0ae/rust/moshi-server/uv.lock

# Create and activate virtual environment
echo "Creating Python virtual environment..."
uv venv
source .venv/bin/activate

# Install Python dependencies (this is the missing step!)
echo "Installing Python dependencies..."
uv sync

# Set Python library path for Rust build
echo "Setting Python library path for Rust build..."
export LD_LIBRARY_PATH=$(python -c 'import sysconfig; print(sysconfig.get_config_var("LIBDIR"))')

# Fix for GCC 15 compatibility
echo "Setting GCC 15 compatibility flags..."
export CXXFLAGS="-include cstdint"

echo "TTS environment prepared successfully!"
