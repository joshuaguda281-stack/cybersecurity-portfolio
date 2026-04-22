#!/bin/bash
# setup.sh - One-click setup for all cybersecurity tools

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}========================================${NC}"
echo -e "${CYAN}  AI-Powered Cybersecurity Portfolio Setup${NC}"
echo -e "${CYAN}========================================${NC}"

# Create workspace
WORKSPACE=~/cybersecurity-workspace
echo -e "${GREEN}[+] Creating workspace: $WORKSPACE${NC}"
mkdir -p $WORKSPACE
cd $WORKSPACE

# Clone repositories
REPOS=(
    "alert-monitor"
    "log-analyzer"
    "network-monitor"
    "simple-ids"
    "linux-hardener"
    "windows-hardener"
    "threat-hunter"
    "incident-response"
    "malware-analyzer"
    "security-automation"
    "cloud-scanner"
)

for repo in "${REPOS[@]}"; do
    if [ -d "$WORKSPACE/$repo" ]; then
        echo -e "${YELLOW}[!] $repo already exists, skipping...${NC}"
    else
        echo -e "${GREEN}[+] Cloning $repo...${NC}"
        git clone https://github.com/YOUR_USERNAME/$repo.git
    fi
done

# Install Python dependencies
echo -e "${GREEN}[+] Installing Python dependencies...${NC}"
pip install --upgrade pip

# Core dependencies
pip install requests psutil

# AI/ML dependencies
pip install numpy scikit-learn

# Cloud SDKs (optional)
pip install boto3
pip install azure-identity azure-mgmt-resource
pip install google-cloud-storage

# Malware analysis
pip install pefile yara-python

echo -e "${GREEN}[+] Setup complete!${NC}"
echo -e "${CYAN}========================================${NC}"
echo -e "Tools installed in: $WORKSPACE"
echo -e "Run a tool: cd $WORKSPACE/alert-monitor && python3 alert_monitor.py"
echo -e "${CYAN}========================================${NC}"
