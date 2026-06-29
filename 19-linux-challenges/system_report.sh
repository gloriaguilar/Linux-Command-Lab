#!/bin/bash

echo "===== SYSTEM REPORT ====="

echo "Hostname:"
hostname

echo

echo "Current User:"
whoami

echo

echo "Current Date:"
date

echo

echo "Kernel:"
uname -r

echo

echo "Uptime:"
uptime

echo

echo "Memory:"
free -h

echo

echo "Disk:"
df -h

echo

echo "IP Address:"
hostname -I
