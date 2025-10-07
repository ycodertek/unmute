#!/bin/bash
set -euo pipefail

echo "========================================="
echo "Stopping All Unmute Services"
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

# Function to stop a service
stop_service() {
    local service_name=$1
    local pid_file="logs/${service_name}.pid"
    
    if [[ -f "$pid_file" ]]; then
        local pid=$(cat "$pid_file")
        if kill -0 "$pid" 2>/dev/null; then
            print_status "Stopping $service_name (PID: $pid)..."
            kill "$pid"
            
            # Wait for process to stop
            local count=0
            while kill -0 "$pid" 2>/dev/null && [[ $count -lt 10 ]]; do
                sleep 1
                ((count++))
            done
            
            # Force kill if still running
            if kill -0 "$pid" 2>/dev/null; then
                print_warning "Force stopping $service_name..."
                kill -9 "$pid"
            fi
            
            print_status "$service_name stopped"
        else
            print_warning "$service_name process (PID: $pid) not running"
        fi
        
        rm -f "$pid_file"
    else
        print_warning "No PID file found for $service_name"
    fi
}

# Function to kill processes by name/script
kill_by_script() {
    local script_name=$1
    local service_name=$2
    
    # Find processes running the specific script
    local pids=$(pgrep -f "$script_name" 2>/dev/null || true)
    
    if [[ -n "$pids" ]]; then
        print_status "Stopping $service_name processes..."
        echo "$pids" | xargs kill 2>/dev/null || true
        
        # Wait a moment
        sleep 2
        
        # Force kill if still running
        local remaining_pids=$(pgrep -f "$script_name" 2>/dev/null || true)
        if [[ -n "$remaining_pids" ]]; then
            print_warning "Force stopping $service_name processes..."
            echo "$remaining_pids" | xargs kill -9 2>/dev/null || true
        fi
        
        print_status "$service_name processes stopped"
    fi
}

print_status "Stopping services using PID files..."

# Stop services using PID files
stop_service "Frontend"
stop_service "Backend"
stop_service "LLM"
stop_service "STT"
stop_service "TTS"

echo ""
print_status "Checking for any remaining processes..."

# Kill any remaining processes by script name
kill_by_script "start_frontend.sh" "Frontend"
kill_by_script "start_backend.sh" "Backend"
kill_by_script "start_llm.sh" "LLM"
kill_by_script "start_stt.sh" "STT"
kill_by_script "start_tts.sh" "TTS"

# Also kill any remaining moshi-server processes
local moshi_pids=$(pgrep -f "moshi-server" 2>/dev/null || true)
if [[ -n "$moshi_pids" ]]; then
    print_status "Stopping remaining moshi-server processes..."
    echo "$moshi_pids" | xargs kill 2>/dev/null || true
    sleep 1
    echo "$moshi_pids" | xargs kill -9 2>/dev/null || true
    print_status "moshi-server processes stopped"
fi

echo ""
print_status "========================================="
print_status "All Unmute services stopped!"
print_status "========================================="

# Clean up log files (optional)
if [[ -d "logs" ]]; then
    echo ""
    read -p "Do you want to clean up log files? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        rm -rf logs
        print_status "Log files cleaned up"
    fi
fi
