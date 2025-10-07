#!/bin/bash
set -euo pipefail

echo "Setting up Unmute Project..."

# Clone Repository
echo "Cloning unmute repository..."
git clone https://github.com/kyutai-labs/unmute.git
cd unmute

echo "Project cloned and setup successfully!"
echo "You are now in the unmute directory."
