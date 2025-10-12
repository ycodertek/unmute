#!/bin/bash
set -ex
cd "$(dirname "$0")/"

# Activate the virtual environment that should already be set up
if [[ ! -d ".venv" ]]; then
    echo "Error: Virtual environment not found. Please run ./setup_all.sh first."
    exit 1
fi

source .venv/bin/activate

cd ..

# This env var must be set to get the correct environment for the Rust build.
# If you don't have it, you'll see an error like `no module named 'huggingface_hub'`
# or similar, which means you don't have the necessary Python packages installed.
export LD_LIBRARY_PATH=$(python -c 'import sysconfig; print(sysconfig.get_config_var("LIBDIR"))')

# A fix for building Sentencepiece on GCC 15, see: https://github.com/google/sentencepiece/issues/1108
export CXXFLAGS="-include cstdint"

# Check if moshi-server is installed, if not, install it
if ! command -v moshi-server &> /dev/null; then
    echo "moshi-server not found, installing..."
    cargo install --features cuda moshi-server@0.6.3
fi

# If you're getting `moshi-server: error: unrecognized arguments: worker`, it means you're
# using the binary from the `moshi` Python package rather than from the Rust package.
# Use `pip install moshi --upgrade` to update the Python package to >=0.2.8.
uv run --locked --project ./dockerless moshi-server worker --config services/moshi-server/configs/tts.toml --port 8089
