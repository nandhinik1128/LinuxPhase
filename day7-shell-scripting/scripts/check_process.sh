#!/bin/bash
PROC="${1:-bash}"
if pgrep -x "$PROC" > /dev/null 2>&1; then
    echo "PASS: Process '$PROC' is running."
else
    echo "FAIL: Process '$PROC' is NOT running."
fi
