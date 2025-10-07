#!/bin/bash
set -euo pipefail

echo "========================================="
echo "Starting All Unmute Services"
echo "========================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running in the right directory
if [[ ! -f "start_frontend.sh" ]]; then
    print_error "Please run this script from the dockerless directory"
    exit 1
fi

# Check if installation is complete
print_status "Verifying installation..."
if ! ./verify_installation.sh >/dev/null 2>&1; then
    print_error "Installation verification failed. Please run ./setup_all.sh first."
    exit 1
fi

print_status "Installation verified successfully!"

# Function to start a service in background
start_service() {
    local service_name=$1
    local script=$2
    local log_file="logs/${service_name}.log"
    
    print_status "Starting $service_name..."
    
    # Create logs directory if it doesn't exist
    mkdir -p logs
    
    # Start the service in background and capture output
    ./"$script" > "$log_file" 2>&1 &
    local pid=$!
    
    # Save PID for later cleanup
    echo $pid > "logs/${service_name}.pid"
    
    print_status "$service_name started (PID: $pid, Log: $log_file)"
}

# Function to wait for service to be ready
wait_for_service() {
    local service_name=$1
    local port=$2
    local max_attempts=30
    local attempt=1
    
    print_status "Waiting for $service_name to be ready on port $port..."
    
    while [[ $attempt -le $max_attempts ]]; do
        if nc -z localhost "$port" 2>/dev/null; then
            print_status "$service_name is ready!"
            return 0
        fi
        
        echo -n "."
        sleep 2
        ((attempt++))
    done
    
    print_error "$service_name failed to start within expected time"
    return 1
}

# Check if nc (netcat) is available
if ! command -v nc >/dev/null 2>&1; then
    print_warning "netcat not found, skipping service readiness checks"
    SKIP_READINESS_CHECK=true
fi

echo ""
print_status "Starting all services in background..."
echo ""

# Start services in order
start_service "Frontend" "start_frontend.sh"
start_service "Backend" "start_backend.sh"
start_service "LLM" "start_llm.sh"
start_service "STT" "start_stt.sh"
start_service "TTS" "start_tts.sh"

echo ""
print_status "All services started!"
echo ""

# Wait for services to be ready (if netcat is available)
if [[ "${SKIP_READINESS_CHECK:-false}" != "true" ]]; then
    echo "Checking service readiness..."
    echo "============================"
    
    wait_for_service "Backend" 8000 || true
    wait_for_service "Frontend" 3000 || true
    wait_for_service "LLM" 8091 || true
    wait_for_service "STT" 8090 || true
    wait_for_service "TTS" 8089 || true
    
    echo ""
fi

print_status "========================================="
print_status "Unmute is now running!"
print_status "========================================="
print_status "Frontend:  http://localhost:3000"
print_status "Backend:   http://localhost:8000"
print_status "LLM:       http://localhost:8091"
print_status "STT:       http://localhost:8090"
print_status "TTS:       http://localhost:8089"
print_status ""
print_status "Logs are available in the 'logs/' directory:"
print_status "  tail -f logs/Frontend.log"
print_status "  tail -f logs/Backend.log"
print_status "  tail -f logs/LLM.log"
print_status "  tail -f logs/STT.log"
print_status "  tail -f logs/TTS.log"
print_status ""
print_status "To stop all services, run:"
print_status "  ./stop_all.sh"
