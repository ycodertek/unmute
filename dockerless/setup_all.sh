#!/bin/bash
set -euo pipefail

echo "========================================="
echo "Unmute Dockerless Environment Setup"
echo "========================================="
echo ""

# Check if running in the right directory
if [[ ! -f "setup_system_dependencies.sh" ]]; then
    echo "Error: Please run this script from the dockerless directory"
    exit 1
fi

echo "This script will set up the complete Unmute dockerless environment."
echo "It will install system dependencies, development tools, and configure the project."
echo ""

read -p "Do you want to continue? (y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Setup cancelled."
    exit 0
fi

echo ""
echo "Step 1: Installing System Dependencies..."
echo "========================================="
if [[ $EUID -ne 0 ]]; then
    echo "This step requires sudo privileges."
    echo "Please run: sudo ./setup_system_dependencies.sh"
    echo "After completion, run this script again."
    exit 1
fi
./setup_system_dependencies.sh

echo ""
echo "Step 2: Installing Development Tools..."
echo "======================================"
source ~/.bashrc || true
./setup_development_tools.sh

echo ""
echo "Step 3: Setting up Project..."
echo "============================"
./setup_project.sh

echo ""
echo "Step 4: Preparing TTS Environment..."
echo "===================================="
./setup_tts_environment.sh

echo ""
echo "Step 5: Installing TTS Server..."
echo "==============================="
./setup_moshi_server.sh

echo ""
echo "Step 6: Setting up Environment Configuration..."
echo "=============================================="
./setup_environment.sh

echo ""
echo "========================================="
echo "Setup Complete!"
echo "========================================="
echo ""
echo "You can now start the services with:"
echo "  ./start_frontend.sh  (in one terminal)"
echo "  ./start_backend.sh   (in another terminal)"
echo "  ./start_llm.sh       (in another terminal)"
echo "  ./start_stt.sh       (in another terminal)"
echo "  ./start_tts.sh       (in another terminal)"
echo ""
echo "Or use the master start script:"
echo "  ./start_all.sh"
echo ""
echo "The application will be available at: http://localhost:3000"
echo ""
echo "For external deployments (RunPod, etc.), configure the backend URL:"
echo "  ./configure_backend_url.sh"
