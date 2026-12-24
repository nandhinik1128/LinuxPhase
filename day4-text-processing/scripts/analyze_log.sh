#!/bin/bash
LOG="${1:-$HOME/linux-phase1/day4-text-processing/scripts/sample_server.log}"

echo "=== Total Log Lines ==="
wc -l < "$LOG"

echo "=== Error Count ==="
grep -c "ERROR" "$LOG"

echo "=== Top Requesting IP Addresses ==="
grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' "$LOG" | sort | uniq -c | sort -nr
