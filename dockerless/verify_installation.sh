#!/bin/bash
set -euo pipefail

echo "========================================="
echo "Verifying Unmute Installation"
echo "========================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

# Check system dependencies
echo "Checking system dependencies..."
echo "=============================="

if command -v git >/dev/null 2>&1; then
    print_success "git is installed"
else
    print_error "git is not installed"
fi

if command -v curl >/dev/null 2>&1; then
    print_success "curl is installed"
else
    print_error "curl is not installed"
fi

if command -v cmake >/dev/null 2>&1; then
    print_success "cmake is installed"
else
    print_error "cmake is not installed"
fi

if command -v ninja >/dev/null 2>&1; then
    print_success "ninja is installed"
else
    print_error "ninja is not installed"
fi

if command -v python3 >/dev/null 2>&1; then
    print_success "python3 is installed"
else
    print_error "python3 is not installed"
fi

echo ""

# Check development tools
echo "Checking development tools..."
echo "============================"

if command -v uv >/dev/null 2>&1; then
    print_success "uv is installed"
else
    print_error "uv is not installed - run setup_development_tools.sh"
fi

if command -v cargo >/dev/null 2>&1; then
    print_success "cargo/rust is installed"
else
    print_error "cargo/rust is not installed - run setup_development_tools.sh"
fi

if command -v pnpm >/dev/null 2>&1; then
    print_success "pnpm is installed"
else
    print_error "pnpm is not installed - run setup_development_tools.sh"
fi

echo ""

# Check project structure
echo "Checking project structure..."
echo "============================"

if [[ -d "../unmute" ]]; then
    print_success "unmute project directory exists"
else
    print_error "unmute project directory not found - run setup_project.sh"
fi

if [[ -f "../unmute/docker-compose.yml" ]]; then
    print_success "unmute project files are present"
else
    print_error "unmute project files not found - run setup_project.sh"
fi

echo ""

# Check TTS environment
echo "Checking TTS environment..."
echo "==========================="

if [[ -d "dockerless/.venv" ]]; then
    print_success "Python virtual environment exists"
else
    print_error "Python virtual environment not found - run setup_tts_environment.sh"
fi

if [[ -f "dockerless/pyproject.toml" ]]; then
    print_success "TTS pyproject.toml exists"
else
    print_error "TTS pyproject.toml not found - run setup_tts_environment.sh"
fi

if [[ -f "dockerless/uv.lock" ]]; then
    print_success "TTS uv.lock exists"
else
    print_error "TTS uv.lock not found - run setup_tts_environment.sh"
fi

echo ""

# Check moshi-server
echo "Checking moshi-server..."
echo "======================="

if command -v moshi-server >/dev/null 2>&1; then
    print_success "moshi-server is installed"
else
    print_error "moshi-server is not installed - run setup_moshi_server.sh"
fi

echo ""

# Check CUDA availability (optional)
echo "Checking CUDA (optional)..."
echo "==========================="

if command -v nvidia-smi >/dev/null 2>&1; then
    print_success "nvidia-smi is available"
    if nvidia-smi >/dev/null 2>&1; then
        print_success "GPU is accessible"
    else
        print_warning "nvidia-smi found but GPU not accessible"
    fi
else
    print_warning "nvidia-smi not found - CUDA may not be available"
fi

echo ""

# Summary
echo "========================================="
echo "Verification Complete!"
echo "========================================="
echo ""
echo "If all checks passed, you can start the services with:"
echo "  ./start_all.sh"
echo ""
echo "If some checks failed, run the corresponding setup script:"
echo "  ./setup_system_dependencies.sh"
echo "  ./setup_development_tools.sh"
echo "  ./setup_project.sh"
echo "  ./setup_tts_environment.sh"
echo "  ./setup_moshi_server.sh"
