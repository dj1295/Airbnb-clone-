#!/bin/bash

# Cleanup and Restart Script for SDN DDoS Simulation
# Use this script when you encounter issues or need to restart the simulation
# Run with: bash cleanup_and_restart.sh

echo "=========================================="
echo "SDN DDoS Simulation - Cleanup Script"
echo "=========================================="
echo ""

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Clean up Mininet
print_status "Cleaning up Mininet..."
sudo mn -c

# Kill any existing Ryu processes
print_status "Killing existing Ryu processes..."
sudo pkill -f ryu-manager || print_warning "No Ryu processes found"

# Kill any existing controller processes
print_status "Killing existing controller processes..."
sudo killall -9 controller 2>/dev/null || print_warning "No controller processes found"

# Restart Open vSwitch
print_status "Restarting Open vSwitch..."
sudo systemctl restart openvswitch-switch

# Check OVS status
print_status "Checking Open vSwitch status..."
sudo systemctl status openvswitch-switch --no-pager | head -n 5

# Clean up any lingering network namespaces
print_status "Cleaning up network namespaces..."
sudo ip netns list | while read ns; do
    sudo ip netns delete $ns 2>/dev/null || true
done

# Remove any stale OVS bridges
print_status "Removing stale OVS bridges..."
for bridge in $(sudo ovs-vsctl list-br); do
    print_warning "Removing bridge: $bridge"
    sudo ovs-vsctl del-br $bridge
done

echo ""
print_status "Cleanup complete! System is ready for a fresh start."
echo ""
echo "=========================================="
echo "To start the simulation:"
echo "=========================================="
echo "Terminal 1:"
echo "  cd ~/SDN_DDoS_Simulation"
echo "  sudo python3 tree_topology.py"
echo ""
echo "Terminal 2:"
echo "  cd ~/SDN_DDoS_Simulation"
echo "  PYTHONPATH=. ryu/ryu/bin/ryu-manager main.py"
echo "=========================================="
