# DDoS Simulation in Software Defined Network - VMware Workstation Setup Guide

## Overview
This guide will help you set up and run the DDoS Simulation project using Deep Reinforcement Learning in a Software Defined Network (SDN) environment on VMware Workstation.

## Prerequisites

### 1. VMware Workstation Setup
- **VMware Workstation Pro** (version 15 or later recommended)
- **Host System Requirements:**
  - At least 8GB RAM (16GB recommended)
  - 50GB free disk space
  - Intel VT-x/AMD-V virtualization enabled in BIOS

### 2. Virtual Machine Configuration
Create a new VM with the following specifications:

- **Operating System:** Ubuntu 20.04 LTS or 22.04 LTS (64-bit)
- **Memory:** 4GB RAM minimum (8GB recommended)
- **Processors:** 2 cores minimum (4 cores recommended)
- **Hard Disk:** 40GB minimum
- **Network Adapter:** NAT or Bridged mode

## Step-by-Step Installation Guide

### Step 1: Install Ubuntu on VMware Workstation

1. Download Ubuntu ISO from: https://ubuntu.com/download/desktop
2. Create a new VM in VMware Workstation:
   - File → New Virtual Machine → Typical
   - Select Ubuntu ISO file
   - Configure VM settings as mentioned above
3. Install Ubuntu with default settings
4. After installation, install VMware Tools:
   ```bash
   sudo apt update
   sudo apt install open-vm-tools open-vm-tools-desktop
   ```

### Step 2: Update System and Install Basic Dependencies

```bash
# Update system packages
sudo apt update && sudo apt upgrade -y

# Install essential build tools
sudo apt install -y git python3 python3-pip python3-dev \
    build-essential libssl-dev libffi-dev \
    software-properties-common curl wget
```

### Step 3: Install Mininet

Mininet is the SDN network simulator.

```bash
# Install Mininet
sudo apt install -y mininet

# Verify installation
sudo mn --version

# Test Mininet (optional)
sudo mn --test pingall
```

**Alternative: Install from source (if package version has issues)**
```bash
cd ~
git clone https://github.com/mininet/mininet
cd mininet
git checkout -b mininet-2.3.0 2.3.0
cd ..
mininet/util/install.sh -a
```

### Step 4: Install Open vSwitch

Open vSwitch is the virtual switch for SDN.

```bash
# Install Open vSwitch
sudo apt install -y openvswitch-switch openvswitch-common

# Start and enable OVS service
sudo systemctl start openvswitch-switch
sudo systemctl enable openvswitch-switch

# Verify installation
sudo ovs-vsctl --version
```

### Step 5: Install Ryu Controller

Ryu is the SDN controller framework.

```bash
# Install Ryu dependencies
sudo apt install -y python3-eventlet python3-routes python3-webob python3-paramiko

# Install Ryu using pip
pip3 install ryu

# Verify installation
ryu-manager --version
```

### Step 6: Install TensorFlow and Keras

These are required for the Deep Reinforcement Learning component.

```bash
# Install TensorFlow (CPU version for compatibility)
pip3 install tensorflow==2.12.0

# Install Keras
pip3 install keras==2.12.0

# Install additional ML dependencies
pip3 install numpy scipy scikit-learn matplotlib pandas
```

**Note:** If you have a GPU and want GPU acceleration:
```bash
# For GPU support (requires NVIDIA GPU and CUDA setup)
pip3 install tensorflow-gpu==2.12.0
```

### Step 7: Clone the Project Repository

```bash
# Navigate to home directory
cd ~

# Clone the repository
git clone https://github.com/santhisenan/SDN_DDoS_Simulation.git

# Navigate to project directory
cd SDN_DDoS_Simulation
```

### Step 8: Clone and Setup Ryu Repository

The project requires the Ryu source code.

```bash
# Clone Ryu repository
cd ~/SDN_DDoS_Simulation
git clone https://github.com/faucetsdn/ryu.git

# The ryu/ryu folder should now be in your project root
# Verify the structure
ls -la ryu/ryu/bin/ryu-manager
```

### Step 9: Install Additional Python Dependencies

```bash
cd ~/SDN_DDoS_Simulation

# Create a virtual environment (recommended)
python3 -m venv venv
source venv/bin/activate

# Install project-specific dependencies
pip install -r requirements.txt  # if requirements.txt exists

# Or install common dependencies manually
pip install numpy scipy matplotlib pandas networkx
```

## Running the Project

### Testing Phase

1. **Modify the test topology** (if needed):
   ```bash
   nano simple_tree_top.py
   ```

2. **Terminal 1 - Start the network topology:**
   ```bash
   cd ~/SDN_DDoS_Simulation
   sudo python3 simple_tree_top.py
   ```

3. **Terminal 2 - Start the Ryu controller:**
   ```bash
   cd ~/SDN_DDoS_Simulation
   PYTHONPATH=. ryu/ryu/bin/ryu-manager main.py
   ```

### Production Run

1. **Terminal 1 - Start the main topology:**
   ```bash
   cd ~/SDN_DDoS_Simulation
   sudo python3 tree_topology.py
   ```

2. **Terminal 2 - Start the Ryu controller:**
   ```bash
   cd ~/SDN_DDoS_Simulation
   PYTHONPATH=. ryu/ryu/bin/ryu-manager main.py
   ```

## Troubleshooting

### Common Issues and Solutions

#### 1. Permission Denied Errors
```bash
# Run Mininet commands with sudo
sudo python3 tree_topology.py
```

#### 2. Port Already in Use
```bash
# Kill existing Ryu processes
sudo pkill -f ryu-manager

# Clean up Mininet
sudo mn -c
```

#### 3. Module Not Found Errors
```bash
# Ensure PYTHONPATH is set correctly
export PYTHONPATH=$PYTHONPATH:~/SDN_DDoS_Simulation

# Or use absolute path
PYTHONPATH=/home/yourusername/SDN_DDoS_Simulation ryu/ryu/bin/ryu-manager main.py
```

#### 4. Open vSwitch Not Running
```bash
# Restart OVS service
sudo systemctl restart openvswitch-switch
sudo systemctl status openvswitch-switch
```

#### 5. TensorFlow/Keras Compatibility Issues
```bash
# Uninstall and reinstall with compatible versions
pip3 uninstall tensorflow keras
pip3 install tensorflow==2.12.0 keras==2.12.0
```

#### 6. Mininet Cleanup
```bash
# Clean up Mininet after crashes
sudo mn -c

# Remove any lingering processes
sudo killall -9 controller
```

## VMware-Specific Considerations

### 1. Network Configuration
- Use **NAT** mode for internet access during installation
- Use **Bridged** mode if you need to access the SDN from other machines
- Ensure VMware virtual network adapters are enabled

### 2. Performance Optimization
```bash
# In VMware Workstation settings:
# - Enable "Virtualize Intel VT-x/EPT or AMD-V/RVI"
# - Enable "Virtualize CPU performance counters"
# - Allocate sufficient RAM (8GB recommended)
```

### 3. Snapshot Management
- Create a snapshot after successful installation
- Create another snapshot before running experiments
- This allows easy rollback if something breaks

### 4. Shared Folders (Optional)
```bash
# Set up shared folders for easy file transfer
# In VMware: VM → Settings → Options → Shared Folders
# Then mount in Ubuntu:
sudo mount -t fuse.vmhgfs-fuse .host:/ /mnt/hgfs -o allow_other
```

## Verification Commands

```bash
# Check all installations
echo "=== Mininet ==="
sudo mn --version

echo "=== Open vSwitch ==="
sudo ovs-vsctl --version

echo "=== Ryu ==="
ryu-manager --version

echo "=== Python ==="
python3 --version

echo "=== TensorFlow ==="
python3 -c "import tensorflow as tf; print(tf.__version__)"

echo "=== Keras ==="
python3 -c "import keras; print(keras.__version__)"
```

## Project Structure

```
SDN_DDoS_Simulation/
├── main.py                 # Main Ryu controller application
├── tree_topology.py        # Main network topology
├── simple_tree_top.py      # Test topology
├── ryu/                    # Ryu source code (cloned)
│   └── ryu/
│       └── bin/
│           └── ryu-manager
├── models/                 # DRL models (if exists)
├── logs/                   # Log files
└── requirements.txt        # Python dependencies (if exists)
```

## Expected Workflow

1. Start the Ryu controller (Terminal 2)
2. Start the Mininet topology (Terminal 1)
3. The controller will detect the network topology
4. DDoS attacks can be simulated
5. The DRL agent will learn to mitigate attacks
6. Monitor logs and metrics

## Additional Resources

- **Mininet Documentation:** http://mininet.org/
- **Ryu Documentation:** https://ryu.readthedocs.io/
- **Open vSwitch:** https://www.openvswitch.org/
- **Original Paper:** Search for "Deep Reinforcement Learning based Smart Mitigation of DDoS Flooding in Software-Defined Networks" by Yandong Liu

## Notes

- Always run Mininet commands with `sudo`
- Clean up Mininet after each run: `sudo mn -c`
- Monitor system resources during experiments
- Keep VMware Tools updated for better performance
- Consider using Ubuntu Server (no GUI) for better performance if comfortable with CLI

## Quick Start Commands Summary

```bash
# Terminal 1
cd ~/SDN_DDoS_Simulation
sudo python3 tree_topology.py

# Terminal 2 (new tab)
cd ~/SDN_DDoS_Simulation
PYTHONPATH=. ryu/ryu/bin/ryu-manager main.py
```

---

**Last Updated:** November 2, 2025
**Tested On:** Ubuntu 22.04 LTS on VMware Workstation 17 Pro
