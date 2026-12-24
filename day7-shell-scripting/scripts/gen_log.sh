#!/bin/bash
LOG_FILE="$HOME/linux-phase1/day7-shell-scripting/outputs/activity_$(date +"%Y-%m-%d").log"
echo "[$(date +"%Y-%m-%d %H:%M:%S")] Script executed by $(whoami) on $(hostname)" >> "$LOG_FILE"
echo "Log entry added to: $LOG_FILE"
