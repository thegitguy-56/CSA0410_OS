#!/bin/bash
echo "User    : $(whoami)"
echo "System  : $(uname -sr)"
echo "Date    : $(date)"
echo "--- Disk usage ---"
df -h /
echo "--- Memory usage ---"
free -h
