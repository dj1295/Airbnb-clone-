# VMware Workstation Setup Checklist for SDN DDoS Simulation

## Pre-Installation Checklist

### ☐ Host System Requirements
- [ ] VMware Workstation Pro 15+ installed
- [ ] At least 8GB RAM available (16GB recommended)
- [ ] 50GB free disk space
- [ ] Intel VT-x or AMD-V enabled in BIOS
- [ ] Virtualization enabled in BIOS

### ☐ Download Required Files
- [ ] Ubuntu 20.04 LTS or 22.04 LTS ISO downloaded
  - Download from: https://ubuntu.com/download/desktop
  - File size: ~3-4GB

## VMware Virtual Machine Setup

### ☐ Step 1: Create New Virtual Machine
1. [ ] Open VMware Workstation
2. [ ] Click "File" → "New Virtual Machine"
3. [ ] Select "Typical (recommended)"
4. [ ] Click "Next"

### ☐ Step 2: Select Installation Media
1. [ ] Choose "Installer disc image file (iso)"
2. [ ] Browse and select Ubuntu ISO file
3. [ ] Click "Next"

### ☐ Step 3: Configure Guest OS
1. [ ] Full name: (your name)
2. [ ] Username: (choose a username, e.g., "sdnuser")
3. [ ] Password: (choose a strong password)
4. [ ] Click "Next"

### ☐ Step 4: Name and Location
1. [ ] Virtual machine name: "SDN_DDoS_Simulation"
2. [ ] Location: (choose appropriate location)
3. [ ] Click "Next"

### ☐ Step 5: Disk Configuration
1. [ ] Maximum disk size: 40GB (minimum) or 60GB (recommended)
2. [ ] Select "Store virtual disk as a single file"
3. [ ] Click "Next"

### ☐ Step 6: Customize Hardware
1. [ ] Click "Customize Hardware"
2. [ ] Configure the following:

#### Memory
- [ ] Set to 4096 MB (4GB) minimum
- [ ] 8192 MB (8GB) recommended

#### Processors
- [ ] Number of processors: 1
- [ ] Number of cores per processor: 4 (or 2 minimum)
- [ ] ✓ Virtualize Intel VT-x/EPT or AMD-V/RVI
- [ ] ✓ Virtualize CPU performance counters

#### Network Adapter
- [ ] Network connection: NAT (recommended for installation)
- [ ] Alternative: Bridged (for network access from other machines)

#### Display
- [ ] ✓ Accelerate 3D graphics (optional, helps with GUI)
- [ ] Graphics memory: 1GB

3. [ ] Click "Close"
4. [ ] Click "Finish"

### ☐ Step 7: Install Ubuntu
1. [ ] Power on the virtual machine
2. [ ] Wait for Ubuntu installer to load
3. [ ] Select language: English
4. [ ] Click "Install Ubuntu"
5. [ ] Keyboard layout: (select your layout)
6. [ ] Updates and other software:
   - [ ] ✓ Normal installation
   - [ ] ✓ Download updates while installing Ubuntu
   - [ ] ✓ Install third-party software
7. [ ] Installation type: "Erase disk and install Ubuntu"
8. [ ] Click "Install Now" → "Continue"
9. [ ] Select timezone
10. [ ] Wait for installation (10-20 minutes)
11. [ ] Click "Restart Now" when prompted
12. [ ] Press Enter when asked to remove installation media

### ☐ Step 8: First Boot Configuration
1. [ ] Log in with your credentials
2. [ ] Skip "Online Accounts" (or configure if desired)
3. [ ] Skip "Livepatch" (or enable if desired)
4. [ ] Skip "Help improve Ubuntu" (or enable if desired)
5. [ ] Click "Done"

### ☐ Step 9: Install VMware Tools
```bash
sudo apt update
sudo apt install -y open-vm-tools open-vm-tools-desktop
```
- [ ] Reboot VM after installation: `sudo reboot`

### ☐ Step 10: Update System
```bash
sudo apt update && sudo apt upgrade -y
```
- [ ] Wait for updates to complete (may take 10-30 minutes)
- [ ] Reboot if kernel was updated: `sudo reboot`

## SDN DDoS Simulation Installation

### ☐ Step 11: Download Installation Scripts
1. [ ] Open Terminal (Ctrl+Alt+T)
2. [ ] Download the installation script:
```bash
cd ~
wget https://raw.githubusercontent.com/santhisenan/SDN_DDoS_Simulation/master/install.sh
# Or use the provided install_sdn_ddos.sh script
```

### ☐ Step 12: Run Installation Script
```bash
bash install_sdn_ddos.sh
```
- [ ] Wait for installation (20-40 minutes)
- [ ] Verify all components show "OK"

### ☐ Step 13: Verify Installation
Run verification commands:
```bash
sudo mn --version                    # Should show Mininet version
sudo ovs-vsctl --version             # Should show OVS version
ryu-manager --version                # Should show Ryu version
python3 -c "import tensorflow; print(tensorflow.__version__)"
python3 -c "import keras; print(keras.__version__)"
```
- [ ] All commands execute without errors

### ☐ Step 14: Test Mininet
```bash
sudo mn --test pingall
```
- [ ] Should show successful pings between hosts
- [ ] No errors displayed

## Post-Installation Configuration

### ☐ Step 15: Create Snapshot
1. [ ] In VMware: VM → Snapshot → Take Snapshot
2. [ ] Name: "Clean Installation - Ready to Use"
3. [ ] Description: "All dependencies installed and verified"
4. [ ] Click "Take Snapshot"

### ☐ Step 16: Configure Shared Folders (Optional)
1. [ ] In VMware: VM → Settings → Options → Shared Folders
2. [ ] Select "Always enabled"
3. [ ] Add shared folder from host
4. [ ] In Ubuntu, mount with:
```bash
sudo mkdir -p /mnt/hgfs
sudo mount -t fuse.vmhgfs-fuse .host:/ /mnt/hgfs -o allow_other
```

### ☐ Step 17: Test the Simulation

#### Terminal 1:
```bash
cd ~/SDN_DDoS_Simulation
sudo python3 simple_tree_top.py
```
- [ ] Mininet starts without errors
- [ ] Network topology is created

#### Terminal 2 (Ctrl+Shift+T for new tab):
```bash
cd ~/SDN_DDoS_Simulation
PYTHONPATH=. ryu/ryu/bin/ryu-manager main.py
```
- [ ] Ryu controller starts
- [ ] Controller connects to switches
- [ ] No error messages

#### Stop the test:
- [ ] Press Ctrl+C in both terminals
- [ ] Run cleanup: `sudo mn -c`

### ☐ Step 18: Create Working Snapshot
1. [ ] In VMware: VM → Snapshot → Take Snapshot
2. [ ] Name: "First Successful Test"
3. [ ] Click "Take Snapshot"

## Optimization (Optional)

### ☐ Performance Tuning
- [ ] Disable unnecessary startup applications
- [ ] Disable desktop effects (Settings → Appearance)
- [ ] Close unnecessary applications
- [ ] Allocate more RAM if available (8GB+)
- [ ] Allocate more CPU cores if available (4+)

### ☐ Network Configuration
- [ ] Test network connectivity: `ping google.com`
- [ ] If using Bridged mode, verify IP address: `ip addr show`
- [ ] Configure firewall if needed: `sudo ufw status`

## Troubleshooting Checklist

### ☐ If VM is slow:
- [ ] Increase RAM allocation
- [ ] Increase CPU cores
- [ ] Enable 3D acceleration
- [ ] Close other applications on host
- [ ] Check host system resources

### ☐ If network doesn't work:
- [ ] Check VMware network adapter settings
- [ ] Try switching between NAT and Bridged mode
- [ ] Restart network: `sudo systemctl restart NetworkManager`
- [ ] Check VMware virtual network editor

### ☐ If installation fails:
- [ ] Check internet connection
- [ ] Verify sufficient disk space: `df -h`
- [ ] Check for error messages in terminal
- [ ] Try installing components manually
- [ ] Restore from snapshot and retry

## Quick Reference

### Essential Commands
```bash
# Start simulation
cd ~/SDN_DDoS_Simulation
sudo python3 tree_topology.py                    # Terminal 1
PYTHONPATH=. ryu/ryu/bin/ryu-manager main.py     # Terminal 2

# Cleanup
sudo mn -c
sudo pkill -f ryu-manager

# Verify installation
sudo mn --version
sudo ovs-vsctl --version
ryu-manager --version
```

### Important Paths
- Project directory: `~/SDN_DDoS_Simulation`
- Ryu binary: `~/SDN_DDoS_Simulation/ryu/ryu/bin/ryu-manager`
- Logs: Check terminal output or redirect to files

## Completion Checklist

- [ ] VMware Workstation installed and configured
- [ ] Ubuntu VM created with correct specifications
- [ ] Ubuntu installed and updated
- [ ] VMware Tools installed
- [ ] All SDN components installed (Mininet, OVS, Ryu)
- [ ] TensorFlow and Keras installed
- [ ] Project repository cloned
- [ ] Installation verified
- [ ] Test run successful
- [ ] Snapshots created
- [ ] Documentation reviewed

## Next Steps

1. [ ] Read the project README: `~/SDN_DDoS_Simulation/README.md`
2. [ ] Review the paper: "Deep Reinforcement Learning based Smart Mitigation of DDoS Flooding in Software-Defined Networks"
3. [ ] Understand the topology files: `simple_tree_top.py` and `tree_topology.py`
4. [ ] Explore the main controller: `main.py`
5. [ ] Start experimenting with DDoS simulations

---

**Congratulations!** If all items are checked, your SDN DDoS Simulation environment is ready to use!

**Support Resources:**
- Quick Reference: `QUICK_REFERENCE.md`
- Setup Guide: `SDN_DDoS_SETUP_GUIDE.md`
- Cleanup Script: `cleanup_and_restart.sh`
- Installation Script: `install_sdn_ddos.sh`
