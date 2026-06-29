#!/bin/bash

echo "===== Linux Health Check ====="

echo "Hostname:"
hostname

echo

echo "Current User:"
whoami

echo

echo "Date:"
date

echo

echo "Kernel:"
uname -r

echo

echo "Uptime:"
uptime

echo

echo "CPU:"
lscpu

echo

echo "Memory:"
free -h

echo

echo "Disk:"
df -h

echo

echo "Top Processes:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head

echo

echo "IP Address:"
hostname -I
