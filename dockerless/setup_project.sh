#!/bin/bash
set -euo pipefail

echo "Setting up Unmute Project..."

# Clone Repository
echo "Cloning unmute repository..."
git clone https://github.com/kyutai-labs/unmute.git

echo "Project cloned and setup successfully!"
echo "Project setup complete - remaining in dockerless directory."
