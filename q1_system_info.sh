#!/bin/bash
echo "Username:"
whoami
echo "Hostname:"
hostname
echo "Kernel Version:"
uname -r
echo "CPU Information:"
lscpu | head -5
echo "Memory Information:"
free -h
echo "Disk Usage:"
df -h
echo "System Uptime:"
uptime
echo "Current Date and Time:"
date