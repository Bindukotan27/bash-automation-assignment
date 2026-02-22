#!/bin/bash

# Script Name: q5_user_report.sh
# Description: Generates user account report with security checks
# Author: Your Name
# Date: 22 Feb 2026

echo "===== User Account Report ====="
echo ""

echo "All system users:"
cut -d: -f1 /etc/passwd
echo ""

echo "Users with UID and Shell:"
awk -F: '{print "User:", $1, "UID:", $3, "Shell:", $7}' /etc/passwd
echo ""

echo "Accounts with UID 0 (Root privileges):"
awk -F: '$3 == 0 {print $1}' /etc/passwd
echo ""

echo "Users with login shells:"
grep "/bin/bash" /etc/passwd | cut -d: -f1
echo ""

echo "Last login information:"
last | head
echo ""

echo "Report generated on:"
date
