#!/bin/bash

# Start n8n AI Starter Kit with Caddy reverse proxy

set -euo pipefail

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${GREEN}🚀 Starting n8n AI Starter Kit with Caddy...${NC}"

# Check if Docker is running
if ! docker info &>/dev/null; then
    echo -e "${RED}Error: Docker is not running${NC}"
    echo "Please start Docker and try again"
    exit 1
fi

# Check if .env file exists
if [[ ! -f "$PROJECT_DIR/.env" ]]; then
    echo -e "${YELLOW}Creating .env file from template...${NC}"
    cp "$PROJECT_DIR/.env.example" "$PROJECT_DIR/.env"
    echo -e "${YELLOW}⚠️  Please review and customize $PROJECT_DIR/.env if needed${NC}"
fi

# Create shared directory if it doesn't exist
mkdir -p "$PROJECT_DIR/shared"

# Setup local DNS
echo -e "${BLUE}Setting up local DNS...${NC}"
"$SCRIPT_DIR/setup-local-dns.sh"

# Determine which profile to use
PROFILE="${1:-cpu}"
case "$PROFILE" in
    gpu)
        PROFILE="gpu-nvidia"
        echo -e "${BLUE}Using NVIDIA GPU profile${NC}"
        ;;
    gpu-amd)
        echo -e "${BLUE}Using AMD GPU profile${NC}"
        ;;
    cpu|*)
        PROFILE="cpu"
        echo -e "${BLUE}Using CPU profile${NC}"
        ;;
esac

# Start services
echo -e "${BLUE}Starting services with profile: $PROFILE${NC}"
cd "$PROJECT_DIR"

# Pull latest images first
echo "Pulling latest Docker images..."
docker compose --profile "$PROFILE" pull

# Start the stack
echo "Starting containers..."
docker compose --profile "$PROFILE" up -d

# Wait for services to be ready
echo -e "${BLUE}Waiting for services to start...${NC}"
sleep 10

# Check if services are running
if docker compose ps | grep -q "Up"; then
    echo -e "${GREEN}✓ Services started successfully!${NC}"
    
    echo ""
    echo -e "${GREEN}🎉 n8n AI Starter Kit is now running!${NC}"
    echo ""
    echo -e "${BLUE}Access your services:${NC}"
    echo "  🔗 n8n Workflows:    https://n8n.local:8443"
    echo "  🤖 Ollama API:       https://ollama.local:8443"
    echo "  🗄️  Qdrant Vector DB: https://qdrant.local:8443"
    echo "  (HTTP also available on port 8081)"
    echo ""
    echo -e "${BLUE}Getting Started:${NC}"
    echo "  1. Visit https://n8n.local:8443 to set up n8n"
    echo "  2. Import the demo workflow from the n8n interface"
    echo "  3. Wait for Ollama to download llama3.2 model (check logs)"
    echo ""
    echo -e "${BLUE}Useful Commands:${NC}"
    echo "  • View logs:     docker compose logs -f"
    echo "  • Stop services: docker compose --profile $PROFILE down"
    echo "  • Update:        docker compose --profile $PROFILE pull && docker compose --profile $PROFILE up -d"
    echo ""
    echo -e "${YELLOW}Note:${NC} If you see certificate warnings, that's normal for local development."
    echo "You can accept the self-signed certificates in your browser."
else
    echo -e "${RED}❌ Some services failed to start${NC}"
    echo "Check logs with: docker compose logs"
    exit 1
fi