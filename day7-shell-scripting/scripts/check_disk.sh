#!/bin/bash
THRESHOLD=80
USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Root Disk Usage: ${USAGE}% (Threshold: ${THRESHOLD}%)"
if [ "$USAGE" -lt "$THRESHOLD" ]; then
    echo "Status: PASS"
else
    echo "Status: FAIL - Disk usage is high!"
fi
