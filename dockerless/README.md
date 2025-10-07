# Unmute Dockerless Setup Scripts

This directory contains comprehensive scripts for setting up and running the Unmute project without Docker.

## Quick Start

### 1. Complete Setup (One Command)

```bash
# Run the master setup script (requires sudo for system dependencies)
sudo ./setup_all.sh
```

This will:
- Install system dependencies
- Install development tools (uv, Rust, pnpm)
- Clone the unmute repository
- Set up the TTS environment
- Install the moshi-server

### 2. Start All Services

```bash
# Start all services in background
./start_all.sh
```

### 3. Access the Application

Open your browser and navigate to: http://localhost:3000

### 4. Stop All Services

```bash
# Stop all running services
./stop_all.sh
```

## Individual Scripts

### Setup Scripts

- **`setup_system_dependencies.sh`** - Install system packages (requires sudo)
- **`setup_development_tools.sh`** - Install uv, Rust, and pnpm
- **`setup_project.sh`** - Clone the unmute repository
- **`setup_tts_environment.sh`** - Set up TTS dependencies and Python environment
- **`setup_moshi_server.sh`** - Install moshi-server with CUDA support
- **`setup_environment.sh`** - Configure frontend environment variables
- **`setup_all.sh`** - Master script that runs all setup steps in order

### Management Scripts

- **`start_all.sh`** - Start all services in background with logging
- **`stop_all.sh`** - Stop all running services and clean up
- **`verify_installation.sh`** - Check if all components are properly installed
- **`configure_backend_url.sh`** - Configure backend URL for external deployments

### Service Scripts (Original)

- **`start_frontend.sh`** - Start the Next.js frontend
- **`start_backend.sh`** - Start the Python backend
- **`start_llm.sh`** - Start the VLLM LLM server
- **`start_stt.sh`** - Start the Speech-to-Text server
- **`start_tts.sh`** - Start the Text-to-Speech server

## Manual Setup Steps

If you prefer to run setup steps manually:

### 1. Install System Dependencies
```bash
sudo ./setup_system_dependencies.sh
```

### 2. Install Development Tools
```bash
./setup_development_tools.sh
source ~/.bashrc  # Reload shell environment
```

### 3. Set Up Project
```bash
./setup_project.sh
```

### 4. Prepare TTS Environment
```bash
./setup_tts_environment.sh
```

### 5. Install TTS Server
```bash
./setup_moshi_server.sh
```

## Service Management

### Starting Services Individually

If you want to start services manually in separate terminals:

```bash
# Terminal 1
./start_frontend.sh

# Terminal 2
./start_backend.sh

# Terminal 3
./start_llm.sh

# Terminal 4
./start_stt.sh

# Terminal 5
./start_tts.sh
```

### Using the Master Start Script

The `start_all.sh` script:
- Verifies installation before starting
- Starts all services in background
- Creates log files in the `logs/` directory
- Waits for services to be ready
- Provides status information and URLs

### Monitoring Services

View logs for each service:
```bash
tail -f logs/Frontend.log
tail -f logs/Backend.log
tail -f logs/LLM.log
tail -f logs/STT.log
tail -f logs/TTS.log
```

## Troubleshooting

### Verification

Check if everything is properly installed:
```bash
./verify_installation.sh
```

### Common Issues

1. **Permission Errors**: Make sure to run system dependency installation with sudo
2. **Environment Issues**: Source ~/.bashrc after installing development tools
3. **CUDA Issues**: Ensure NVIDIA drivers and CUDA are properly installed
4. **Port Conflicts**: Make sure ports 3000, 8000, 8089, 8090, 8091 are available

### Cleanup

To completely clean up the installation:
```bash
# Stop all services
./stop_all.sh

# Remove log files
rm -rf logs/

# Remove cloned repository (if needed)
cd ..
rm -rf unmute
```

## System Requirements

- **OS**: Linux (Ubuntu/Debian recommended) or WSL
- **GPU**: NVIDIA GPU with CUDA support and at least 16GB memory
- **RAM**: At least 32GB recommended
- **Storage**: At least 50GB free space

## Service URLs

When running, services are available at:
- **Frontend**: http://localhost:3000
- **Backend**: http://localhost:8000
- **LLM**: http://localhost:8091
- **STT**: http://localhost:8090
- **TTS**: http://localhost:8089

## Environment Variables

Make sure to set your Hugging Face token:
```bash
export HUGGING_FACE_HUB_TOKEN=hf_your_token_here
```

Add this to your ~/.bashrc to make it permanent.
