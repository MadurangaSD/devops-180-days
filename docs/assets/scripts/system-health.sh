#!/bin/bash

# Linux System Health Reporter
# DevOps 180 Days Challenge - Day 01

echo "================================="
echo "       SYSTEM HEALTH REPORT"
echo "================================="

echo ""
echo "DATE:"
date

echo ""
echo "HOSTNAME:"
hostname

echo ""
echo "OPERATING SYSTEM:"
grep PRETTY_NAME /etc/os-release

echo ""
echo "KERNEL:"
uname -r

echo ""
echo "SYSTEM UPTIME:"
uptime -p

echo ""
echo "MEMORY USAGE:"
free -h

echo ""
echo "DISK USAGE:"
df -h /

echo ""
echo "CPU INFORMATION:"
nproc

echo ""
echo "CURRENT USER:"
whoami

echo ""
echo "================================="
echo "       REPORT COMPLETED"
echo "================================="
