# SDN DDoS Simulation - Quick Reference Card

## Installation (One-Time Setup)

```bash
# Run the automated installation script
bash install_sdn_ddos.sh
```

## Running the Simulation

### Option 1: Testing Mode
```bash
# Terminal 1
cd ~/SDN_DDoS_Simulation
sudo python3 simple_tree_top.py

# Terminal 2 (new tab: Ctrl+Shift+T)
cd ~/SDN_DDoS_Simulation
PYTHONPATH=. ryu/ryu/bin/ryu-manager main.py
```

### Option 2: Production Mode
```bash
# Terminal 1
cd ~/SDN_DDoS_Simulation
sudo python3 tree_topology.py

# Terminal 2 (new tab: Ctrl+Shift+T)
cd ~/SDN_DDoS_Simulation
PYTHONPATH=. ryu/ryu/bin/ryu-manager main.py
```

## Common Commands

### Cleanup After Crash
```bash
bash cleanup_and_restart.sh
```

Or manually:
```bash
sudo mn -c                              # Clean Mininet
sudo pkill -f ryu-manager               # Kill Ryu
sudo systemctl restart openvswitch-switch  # Restart OVS
```

### Check Status
```bash
# Check if Mininet is running
sudo mn --version

# Check Open vSwitch
sudo ovs-vsctl show
sudo systemctl status openvswitch-switch

# Check Ryu processes
ps aux | grep ryu-manager

# List OVS bridges
sudo ovs-vsctl list-br

# Check network namespaces
sudo ip netns list
```

### Verify Installation
```bash
# Quick verification
sudo mn --version                       # Mininet
sudo ovs-vsctl --version                # Open vSwitch
ryu-manager --version                   # Ryu
python3 -c "import tensorflow; print(tensorflow.__version__)"  # TensorFlow
python3 -c "import keras; print(keras.__version__)"            # Keras
```

## Troubleshooting

### Problem: "Address already in use"
```bash
sudo pkill -f ryu-manager
sudo mn -c
```

### Problem: "Permission denied"
```bash
# Always use sudo for Mininet commands
sudo python3 tree_topology.py
```

### Problem: "Module not found"
```bash
# Set PYTHONPATH correctly
export PYTHONPATH=$PYTHONPATH:~/SDN_DDoS_Simulation
# Or use absolute path in command
PYTHONPATH=/home/$(whoami)/SDN_DDoS_Simulation ryu/ryu/bin/ryu-manager main.py
```

### Problem: Open vSwitch not responding
```bash
sudo systemctl restart openvswitch-switch
sudo systemctl status openvswitch-switch
```

### Problem: Mininet won't start
```bash
# Full cleanup
sudo mn -c
sudo killall -9 controller
sudo systemctl restart openvswitch-switch
# Remove all bridges
for br in $(sudo ovs-vsctl list-br); do sudo ovs-vsctl del-br $br; done
```

## VMware Workstation Tips

### Recommended VM Settings
- **RAM:** 8GB
- **CPU:** 4 cores
- **Disk:** 40GB
- **Network:** NAT or Bridged

### Enable Virtualization
1. VM → Settings → Processors
2. Check "Virtualize Intel VT-x/EPT or AMD-V/RVI"
3. Check "Virtualize CPU performance counters"

### Create Snapshots
```bash
# Before running experiments, create a snapshot in VMware:
# VM → Snapshot → Take Snapshot
```

### Performance Optimization
- Close unnecessary applications in the VM
- Disable desktop effects (if using Ubuntu Desktop)
- Consider using Ubuntu Server for better performance

## Mininet CLI Commands

When inside Mininet CLI:
```bash
mininet> help                  # Show all commands
mininet> nodes                 # List all nodes
mininet> net                   # Show network topology
mininet> links                 # Show all links
mininet> dump                  # Dump node info
mininet> pingall               # Test connectivity
mininet> h1 ping h2            # Ping from h1 to h2
mininet> xterm h1              # Open terminal for host h1
mininet> exit                  # Exit Mininet
```

## File Structure
```
~/SDN_DDoS_Simulation/
├── main.py                    # Ryu controller (DRL agent)
├── tree_topology.py           # Main topology
├── simple_tree_top.py         # Test topology
└── ryu/                       # Ryu source code
    └── ryu/
        └── bin/
            └── ryu-manager    # Ryu controller manager
```

## Useful Logs

### View Ryu logs
```bash
# Ryu outputs to stdout, redirect to file:
PYTHONPATH=. ryu/ryu/bin/ryu-manager main.py > ryu.log 2>&1
```

### View OVS logs
```bash
sudo tail -f /var/log/openvswitch/ovs-vswitchd.log
sudo tail -f /var/log/openvswitch/ovsdb-server.log
```

## Network Monitoring

### Monitor traffic
```bash
# In Mininet CLI
mininet> h1 tcpdump -i h1-eth0

# Or from host
sudo tcpdump -i s1-eth1
```

### Monitor flows
```bash
# Watch OpenFlow flows
watch -n 1 'sudo ovs-ofctl dump-flows s1'
```

## Emergency Stop

If everything hangs:
```bash
# Press Ctrl+C in both terminals
# Then run cleanup
sudo mn -c
sudo pkill -f ryu-manager
sudo killall -9 python3
sudo systemctl restart openvswitch-switch
```

## Getting Help

- **Mininet:** http://mininet.org/
- **Ryu:** https://ryu.readthedocs.io/
- **Open vSwitch:** https://docs.openvswitch.org/
- **Project Issues:** https://github.com/santhisenan/SDN_DDoS_Simulation/issues

## Quick Test

Test if everything works:
```bash
# Test Mininet
sudo mn --test pingall

# Test OVS
sudo ovs-vsctl show

# Test Python imports
python3 -c "import ryu; import tensorflow; import keras; print('All imports OK')"
```

---
**Tip:** Keep this reference card open in a separate terminal or browser tab while working!
