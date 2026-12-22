#!/bin/bash
echo "Hostname : $(hostname)"
echo "Disk     : $(df -h / | awk 'NR==2 {print $5}')"
echo "Memory   : $(free -m | awk 'NR==2 {printf "%.2f%%", $3*100/$2}')"
echo "CPU Load : $(uptime | awk -F'load average:' '{print $2}')"
