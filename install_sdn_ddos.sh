#!/bin/bash

# DDoS Simulation in SDN - Automated Installation Script for Ubuntu on VMware
# This script automates the installation of all dependencies
# Run with: bash install_sdn_ddos.sh

set -e  # Exit on error

echo "=========================================="
echo "SDN DDoS Simulation - Installation Script"
echo "=========================================="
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

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Check if running on Ubuntu
if [ ! -f /etc/lsb-release ]; then
    print_error "This script is designed for Ubuntu. Exiting."
    exit 1
fi

print_status "Detected Ubuntu system. Proceeding with installation..."

# Update system
print_status "Updating system packages..."
sudo apt update && sudo apt upgrade -y

# Install basic dependencies
print_status "Installing basic dependencies..."
sudo apt install -y git python3 python3-pip python3-dev \
    build-essential libssl-dev libffi-dev \
    software-properties-common curl wget \
    python3-eventlet python3-routes python3-webob python3-paramiko

# Install Mininet
print_status "Installing Mininet..."
if command -v mn &> /dev/null; then
    print_warning "Mininet already installed. Skipping..."
else
    sudo apt install -y mininet
    print_status "Mininet installed successfully!"
fi

# Install Open vSwitch
print_status "Installing Open vSwitch..."
sudo apt install -y openvswitch-switch openvswitch-common
sudo systemctl start openvswitch-switch
sudo systemctl enable openvswitch-switch
print_status "Open vSwitch installed and started!"

# Install Ryu Controller
print_status "Installing Ryu Controller..."
pip3 install ryu
print_status "Ryu Controller installed!"

# Install TensorFlow and Keras
print_status "Installing TensorFlow and Keras..."
pip3 install tensorflow==2.12.0 keras==2.12.0
print_status "TensorFlow and Keras installed!"

# Install additional ML dependencies
print_status "Installing additional dependencies..."
pip3 install numpy scipy scikit-learn matplotlib pandas networkx

# Clone the project repository
print_status "Cloning SDN_DDoS_Simulation repository..."
cd ~
if [ -d "SDN_DDoS_Simulation" ]; then
    print_warning "SDN_DDoS_Simulation directory already exists. Skipping clone..."
else
    git clone https://github.com/santhisenan/SDN_DDoS_Simulation.git
    print_status "Repository cloned successfully!"
fi

# Clone Ryu repository
print_status "Cloning Ryu source repository..."
cd ~/SDN_DDoS_Simulation
if [ -d "ryu" ]; then
    print_warning "Ryu directory already exists. Skipping clone..."
else
    git clone https://github.com/faucetsdn/ryu.git
    print_status "Ryu source cloned successfully!"
fi

# Verify installations
print_status "Verifying installations..."
echo ""
echo "=== Installation Verification ==="

echo -n "Mininet: "
if sudo mn --version &> /dev/null; then
    echo -e "${GREEN}OK${NC}"
else
    echo -e "${RED}FAILED${NC}"
fi

echo -n "Open vSwitch: "
if sudo ovs-vsctl --version &> /dev/null; then
    echo -e "${GREEN}OK${NC}"
else
    echo -e "${RED}FAILED${NC}"
fi

echo -n "Ryu: "
if ryu-manager --version &> /dev/null; then
    echo -e "${GREEN}OK${NC}"
else
    echo -e "${RED}FAILED${NC}"
fi

echo -n "TensorFlow: "
if python3 -c "import tensorflow" &> /dev/null; then
    echo -e "${GREEN}OK${NC}"
else
    echo -e "${RED}FAILED${NC}"
fi

echo -n "Keras: "
if python3 -c "import keras" &> /dev/null; then
    echo -e "${GREEN}OK${NC}"
else
    echo -e "${RED}FAILED${NC}"
fi

echo ""
print_status "Installation complete!"
echo ""
echo "=========================================="
echo "Next Steps:"
echo "=========================================="
echo "1. Navigate to project directory:"
echo "   cd ~/SDN_DDoS_Simulation"
echo ""
echo "2. Terminal 1 - Start topology:"
echo "   sudo python3 tree_topology.py"
echo ""
echo "3. Terminal 2 - Start controller:"
echo "   PYTHONPATH=. ryu/ryu/bin/ryu-manager main.py"
echo ""
echo "For testing, use simple_tree_top.py instead of tree_topology.py"
echo "=========================================="
