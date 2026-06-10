#!/bin/bash
# Description: Sets stable power limits for Surface Devices on Linux.
# PL1 (Long-term) = 15W | PL2 (Short-term) = 25W

# Adjust first two numbers (15 and 25) ONLY to your system
PL1=15000000
PL2=25000000

if [ "$EUID" -ne 0 ]; then 
  echo "OI! I need extra permissions over 'ere! (Please use sudo/root)"
  exit
fi

echo "Applying power limits..."
echo $PL1 > /sys/class/powercap/intel-rapl:0/constraint_0_power_limit_uw
echo $PL2 > /sys/class/powercap/intel-rapl:0/constraint_1_power_limit_uw

echo "Done. PL1 set to $((PL1/1000000))W, PL2 set to $((PL2/1000000))W."
