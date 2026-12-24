#!/bin/bash

# Thresholds
DISK_MAX=80
MEM_MAX=85

HOSTNAME_VAL=$(hostname)
USER_VAL=$(whoami)
IP_VAL=$(hostname -I | awk '{print $1}')
DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
MEM_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')
CPU_MODEL=$(lscpu | awk -F: '/Model name/ {print $2}' | xargs)
CPU_CORES=$(nproc)
PROC_COUNT=$(ps aux | wc -l)
UPTIME_VAL=$(uptime -p)

echo "============================================"
echo "        SYSTEM HEALTH CHECK REPORT"
echo "============================================"
echo "Hostname          : $HOSTNAME_VAL"
echo "Current User      : $USER_VAL"
echo "IP Address        : ${IP_VAL:-N/A}"
echo "CPU               : $CPU_MODEL ($CPU_CORES cores)"
echo "Disk Usage (/)    : ${DISK_USAGE}%"
echo "Memory Usage      : ${MEM_USAGE}%"
echo "Running Processes : $PROC_COUNT"
echo "System Uptime     : $UPTIME_VAL"
echo "--------------------------------------------"
echo "              HEALTH CHECKS"
echo "--------------------------------------------"

# Disk Check
if [ "$DISK_USAGE" -lt "$DISK_MAX" ]; then
    echo "[PASS] Disk usage (${DISK_USAGE}%) is below ${DISK_MAX}%"
else
    echo "[FAIL] Disk usage (${DISK_USAGE}%) exceeds ${DISK_MAX}%"
fi

# Memory Check
if [ "$MEM_USAGE" -lt "$MEM_MAX" ]; then
    echo "[PASS] Memory usage (${MEM_USAGE}%) is below ${MEM_MAX}%"
else
    echo "[FAIL] Memory usage (${MEM_USAGE}%) exceeds ${MEM_MAX}%"
fi

# Connectivity Check (local loopback / DNS)
if ping -c 1 -W 1 8.8.8.8 > /dev/null 2>&1; then
    echo "[PASS] Network connectivity is active"
else
    echo "[FAIL] Network connectivity check failed"
fi

echo "============================================"
