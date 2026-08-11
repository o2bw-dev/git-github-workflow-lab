#!/bin/bash

echo "===== System Information ====="

echo "Hostname: $(hostname)"
echo "User: $(whoami)"
echo "Date: $(date)"
echo "Kernel: $(uname -r)"
echo "Uptime: $(uptime -p)"

echo
echo "===== Disk Usage ====="
df -h /

echo
echo "===== Memory Usage ====="
free -h

echo
echo "===== System Load ====="
uptime
