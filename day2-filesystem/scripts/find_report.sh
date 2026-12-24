#!/bin/bash
echo "=== .log files found ==="
find /var/log ~ -type f -name "*.log" 2>/dev/null | head -n 10
echo ""
echo "=== Top 5 largest files in ~ ==="
find ~ -type f -exec du -h {} + 2>/dev/null | sort -rh | head -n 5
