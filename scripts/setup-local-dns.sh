#!/bin/bash

# Setup local DNS entries for n8n AI Starter Kit

set -euo pipefail

HOSTS_FILE="/etc/hosts"
MARKER_START="# BEGIN n8n.local entries"
MARKER_END="# END n8n.local entries"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Define the hosts to add
HOSTS_ENTRIES="127.0.0.1  n8n.local ollama.local qdrant.local"

echo -e "${GREEN}Setting up local DNS for n8n AI Starter Kit...${NC}"

# Check if running as root or with sudo
if [[ $EUID -eq 0 ]]; then
    echo -e "${YELLOW}Running as root${NC}"
elif ! sudo -n true 2>/dev/null; then
    echo -e "${YELLOW}This script requires sudo privileges to modify /etc/hosts${NC}"
    echo "You may be prompted for your password."
fi

# Backup the original hosts file if not already backed up
if [[ ! -f "${HOSTS_FILE}.backup" ]]; then
    echo "Creating backup of /etc/hosts..."
    sudo cp "$HOSTS_FILE" "${HOSTS_FILE}.backup"
fi

# Check if our entries already exist
if grep -q "$MARKER_START" "$HOSTS_FILE"; then
    echo -e "${YELLOW}Entries already exist. Updating them...${NC}"
    # Remove existing entries
    sudo sed -i "/$MARKER_START/,/$MARKER_END/d" "$HOSTS_FILE"
fi

# Add new entries
echo "Adding DNS entries to /etc/hosts..."
{
    echo ""
    echo "$MARKER_START"
    echo "$HOSTS_ENTRIES"
    echo "$MARKER_END"
} | sudo tee -a "$HOSTS_FILE" > /dev/null

echo -e "${GREEN}✓ DNS entries added successfully!${NC}"
echo ""
echo "The following domains now resolve to localhost:"
echo "  • https://n8n.local       - n8n workflow automation"
echo "  • https://ollama.local    - Ollama LLM API"
echo "  • https://qdrant.local    - Qdrant vector database"
echo ""
echo -e "${YELLOW}Note:${NC} You may need to clear your browser's DNS cache."