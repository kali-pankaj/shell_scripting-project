#!/bin/bash
set -e
printf "System Service Monotring..."
## System Resource Monotring...
##
echo "\n============== System Resource ==============\n"
Total_RAM=$(free -th | sed -n '2p' | awk  '{print $2 }')
Available_RAM=$(free -th | sed -n '2p' | awk '{print $7}' ) 

echo "My Computer Total Ram is: $Total_RAM"
echo "And Available Ram is: $Available_RAM" 

## System Storage Monotring...
##
echo "\n============== System Storage ==============\n"
# df -h / | awk 'NR==2 {print $2, $3, $4}'
Total_DISK=$(df -TH | sed -n '3p' | awk '{print $3 }')
Used_DISK=$(df -TH | sed -n '3p' | awk '{print $4 }')
Avail_DISK=$(df -TH | sed -n '3p' | awk '{print $5 }')

echo "Total Disk Size: $Total_DISK"
echo "or Current Disk Used is $Used_DISK"
echo "And Free Space is: $Avail_DISK"

## System Cpu Monotrng... 
##
echo "\n============== System CPU ==============\n"

CPUS=$(top -bn1 | grep "Cpu(s)")
echo "Current Cpu Used Status\n$CPUS" 

## High Processer Consume 
##
echo "\n============== System Highe Processer Consume ==============\n"

ps -eo pid,cmd,%cpu --sort=-%cpu | head -n 5 

## Security 
##
echo "\n============== System Security OPEN Ports ==============\n"

OPEN_PORT=$(ss -tuln | awk 'NR>1 {print $5}' | sed 's/.*://' | sort -u)
printf "All Open Ports:\n%s\n" "$OPEN_PORT"

echo "\n============== System Firewall ==============\n"

FIREWALL=$(sudo ufw status verbose)
echo "Firewall port Allow $FIREWALL"

##
##
echo "\n============== System More comming Soon ==============\n"
