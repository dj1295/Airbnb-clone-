# DDoS Simulation in Software Defined Network - Complete Setup Package

## 📋 Overview

This package contains everything you need to set up and run the **DDoS Simulation using Deep Reinforcement Learning in a Software Defined Network** on VMware Workstation.

**Project Source:** https://github.com/santhisenan/SDN_DDoS_Simulation

**Based on the paper:** "Deep Reinforcement Learning based Smart Mitigation of DDoS Flooding in Software-Defined Networks" by Yandong Liu et al.

## 📦 Package Contents

This setup package includes the following files:

### 1. **SDN_DDoS_SETUP_GUIDE.md** (Main Documentation)
   - Complete step-by-step installation guide
   - Detailed explanations of each component
   - Troubleshooting section
   - VMware-specific considerations
   - **START HERE** for detailed instructions

### 2. **VMWARE_SETUP_CHECKLIST.md** (Interactive Checklist)
   - Step-by-step checklist format
   - Easy to follow and track progress
   - Covers VM creation to first successful test
   - **USE THIS** for guided installation

### 3. **QUICK_REFERENCE.md** (Command Reference)
   - Quick command reference card
   - Common troubleshooting solutions
   - Useful for daily operations
   - **KEEP THIS OPEN** while working

### 4. **install_sdn_ddos.sh** (Automated Installation)
   - Automated installation script
   - Installs all dependencies
   - Verifies installations
   - **RUN THIS** after Ubuntu is installed

### 5. **cleanup_and_restart.sh** (Maintenance Script)
   - Cleans up Mininet and OVS
   - Kills stale processes
   - Prepares system for fresh start
   - **USE THIS** when things go wrong

## 🚀 Quick Start Guide

### For Beginners (Recommended Path)

1. **Read the checklist first:**
   ```bash
   cat VMWARE_SETUP_CHECKLIST.md
   ```

2. **Follow the checklist step by step** - it will guide you through:
   - Creating the VM in VMware
   - Installing Ubuntu
   - Installing all dependencies
   - Running your first test

3. **Keep the quick reference handy:**
   ```bash
   cat QUICK_REFERENCE.md
   ```

### For Experienced Users (Fast Path)

1. **Create Ubuntu VM in VMware:**
   - 8GB RAM, 4 CPU cores, 40GB disk
   - Enable VT-x/AMD-V virtualization

2. **Run the installation script:**
   ```bash
   bash install_sdn_ddos.sh
   ```

3. **Start the simulation:**
   ```bash
   # Terminal 1
   cd ~/SDN_DDoS_Simulation
   sudo python3 tree_topology.py
   
   # Terminal 2
   cd ~/SDN_DDoS_Simulation
   PYTHONPATH=. ryu/ryu/bin/ryu-manager main.py
   ```

## 🎯 What This Project Does

This project simulates a **Software Defined Network (SDN)** where:

1. **Mininet** creates a virtual network topology
2. **Open vSwitch** acts as programmable switches
3. **Ryu Controller** manages the network using OpenFlow
4. **Deep Reinforcement Learning** agent learns to detect and mitigate DDoS attacks
5. **TensorFlow/Keras** powers the machine learning component

### Key Components

- **Mininet:** Network emulator that creates virtual hosts, switches, and links
- **Open vSwitch:** Virtual switch that supports OpenFlow protocol
- **Ryu:** SDN controller framework written in Python
- **TensorFlow/Keras:** Deep learning frameworks for the DRL agent
- **DRL Agent:** Learns optimal policies to mitigate DDoS attacks

## 📊 System Requirements

### Host System (Your Computer)
- **OS:** Windows, Linux, or macOS
- **RAM:** 16GB recommended (8GB minimum)
- **CPU:** Intel VT-x or AMD-V capable
- **Disk:** 50GB free space
- **Software:** VMware Workstation Pro 15+

### Virtual Machine (Ubuntu)
- **OS:** Ubuntu 20.04 or 22.04 LTS (64-bit)
- **RAM:** 8GB allocated (4GB minimum)
- **CPU:** 4 cores allocated (2 minimum)
- **Disk:** 40GB virtual disk

## 📖 Documentation Guide

### Which Document Should I Read?

| Situation | Document to Use |
|-----------|----------------|
| First time setup | **VMWARE_SETUP_CHECKLIST.md** |
| Need detailed explanations | **SDN_DDoS_SETUP_GUIDE.md** |
| Daily operations | **QUICK_REFERENCE.md** |
| Automated installation | Run **install_sdn_ddos.sh** |
| System cleanup | Run **cleanup_and_restart.sh** |
| Troubleshooting | Check all documents |

## 🔧 Installation Overview

### Phase 1: VMware Setup (30 minutes)
1. Create virtual machine
2. Install Ubuntu
3. Install VMware Tools
4. Update system

### Phase 2: Dependencies (30-40 minutes)
1. Install Mininet
2. Install Open vSwitch
3. Install Ryu Controller
4. Install TensorFlow/Keras
5. Clone project repository

### Phase 3: Testing (10 minutes)
1. Verify installations
2. Run test topology
3. Create snapshots

**Total Time:** ~1.5-2 hours

## 🎮 Running the Simulation

### Basic Workflow

```
┌─────────────────┐         ┌─────────────────┐
│   Terminal 1    │         │   Terminal 2    │
│                 │         │                 │
│  Start Mininet  │────────▶│  Start Ryu      │
│   Topology      │         │  Controller     │
│                 │         │                 │
│ tree_topology.py│         │  main.py        │
└─────────────────┘         └─────────────────┘
         │                           │
         └───────────┬───────────────┘
                     ▼
            ┌─────────────────┐
            │  SDN Network    │
            │  with DRL       │
            │  DDoS Mitigation│
            └─────────────────┘
```

### Commands

**Terminal 1 - Network Topology:**
```bash
cd ~/SDN_DDoS_Simulation
sudo python3 tree_topology.py
```

**Terminal 2 - Controller:**
```bash
cd ~/SDN_DDoS_Simulation
PYTHONPATH=. ryu/ryu/bin/ryu-manager main.py
```

## 🐛 Common Issues and Solutions

### Issue 1: "Address already in use"
**Solution:**
```bash
bash cleanup_and_restart.sh
```

### Issue 2: "Permission denied"
**Solution:** Always use `sudo` for Mininet commands

### Issue 3: "Module not found"
**Solution:** Set PYTHONPATH correctly:
```bash
export PYTHONPATH=$PYTHONPATH:~/SDN_DDoS_Simulation
```

### Issue 4: VM is slow
**Solution:**
- Increase RAM to 8GB
- Increase CPU cores to 4
- Close other applications

**For more solutions, see:** `QUICK_REFERENCE.md` → Troubleshooting section

## 📚 Learning Resources

### Understanding SDN
- **Mininet:** http://mininet.org/walkthrough/
- **OpenFlow:** https://opennetworking.org/
- **Ryu:** https://ryu.readthedocs.io/en/latest/

### Understanding DRL
- **TensorFlow:** https://www.tensorflow.org/tutorials
- **Keras:** https://keras.io/guides/
- **Reinforcement Learning:** https://spinningup.openai.com/

### Research Paper
Search for: "Deep Reinforcement Learning based Smart Mitigation of DDoS Flooding in Software-Defined Networks" by Yandong Liu

## 🎓 Project Structure

```
~/SDN_DDoS_Simulation/
├── main.py                    # Ryu controller with DRL agent
├── tree_topology.py           # Main network topology
├── simple_tree_top.py         # Test topology (simpler)
├── ryu/                       # Ryu framework source
│   └── ryu/
│       └── bin/
│           └── ryu-manager    # Controller manager
├── models/                    # DRL models (if exists)
└── logs/                      # Log files (if exists)
```

## 🔄 Typical Workflow

1. **Start the controller** (Terminal 2)
   - Loads the DRL model
   - Waits for switch connections

2. **Start the topology** (Terminal 1)
   - Creates virtual network
   - Connects to controller

3. **Simulate attacks**
   - Generate normal traffic
   - Generate DDoS traffic
   - Observe mitigation

4. **Monitor and analyze**
   - Check controller logs
   - Analyze flow tables
   - Evaluate DRL performance

5. **Cleanup**
   - Stop both terminals (Ctrl+C)
   - Run cleanup script

## 💡 Tips for Success

### Before Starting
- ✅ Read the checklist completely
- ✅ Ensure virtualization is enabled in BIOS
- ✅ Have stable internet connection
- ✅ Allocate sufficient time (2 hours)

### During Installation
- ✅ Follow steps in order
- ✅ Don't skip verification steps
- ✅ Create snapshots at key points
- ✅ Note any error messages

### While Running
- ✅ Keep quick reference open
- ✅ Monitor system resources
- ✅ Save work frequently
- ✅ Use cleanup script between runs

### Troubleshooting
- ✅ Check all documents
- ✅ Restore from snapshot if needed
- ✅ Search for error messages online
- ✅ Check project GitHub issues

## 🆘 Getting Help

### Documentation
1. Check `QUICK_REFERENCE.md` for common issues
2. Review `SDN_DDoS_SETUP_GUIDE.md` for detailed info
3. Follow `VMWARE_SETUP_CHECKLIST.md` step by step

### Online Resources
- **Project Issues:** https://github.com/santhisenan/SDN_DDoS_Simulation/issues
- **Mininet Help:** http://mininet.org/support/
- **Ryu Help:** https://ryu.readthedocs.io/
- **Stack Overflow:** Tag your questions with `mininet`, `sdn`, `ryu`

### Community
- Search for existing issues on GitHub
- Post detailed error messages
- Include system information
- Describe steps to reproduce

## ✅ Success Criteria

You'll know everything is working when:

1. ✅ All verification commands pass
2. ✅ Mininet starts without errors
3. ✅ Ryu controller connects to switches
4. ✅ Network topology is created
5. ✅ No error messages in logs
6. ✅ Can run `pingall` in Mininet CLI

## 🎉 Next Steps After Setup

1. **Understand the code:**
   - Read `main.py` to understand the DRL agent
   - Study `tree_topology.py` to understand the network
   - Review the research paper

2. **Experiment:**
   - Modify topology parameters
   - Adjust DRL hyperparameters
   - Try different attack scenarios

3. **Extend:**
   - Add new features
   - Implement different DRL algorithms
   - Create custom topologies

4. **Research:**
   - Compare with other mitigation techniques
   - Measure performance metrics
   - Publish your findings

## 📝 File Summary

| File | Purpose | When to Use |
|------|---------|-------------|
| `SDN_DDoS_SETUP_GUIDE.md` | Comprehensive guide | Detailed reference |
| `VMWARE_SETUP_CHECKLIST.md` | Step-by-step checklist | First-time setup |
| `QUICK_REFERENCE.md` | Command reference | Daily operations |
| `install_sdn_ddos.sh` | Installation script | Automated setup |
| `cleanup_and_restart.sh` | Cleanup script | System maintenance |
| `README_SDN_DDOS.md` | This file | Overview |

## 🏁 Ready to Start?

1. **Open the checklist:**
   ```bash
   cat VMWARE_SETUP_CHECKLIST.md
   ```

2. **Follow it step by step**

3. **Keep the quick reference handy**

4. **Have fun learning SDN and DRL!**

---

**Good luck with your SDN DDoS Simulation project!** 🚀

**Questions?** Check the documentation or search online resources.

**Found a bug?** Report it on the project's GitHub page.

**Made improvements?** Consider contributing back to the project!
