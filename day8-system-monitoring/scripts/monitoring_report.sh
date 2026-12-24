#!/bin/bash
REPORT="$HOME/linux-phase1/day8-system-monitoring/outputs/system_monitoring_report.txt"

DISK_PCT=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
MEM_PCT=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

{
  echo "============================================================"
  echo "           LINUX SYSTEM MONITORING REPORT"
  echo "  Generated: $(date '+%Y-%m-%d %H:%M:%S') | Host: $(hostname)"
  echo "============================================================"

  echo ""
  echo "[1] SYSTEM UPTIME & CPU LOAD"
  uptime

  echo ""
  echo "[2] MEMORY UTILIZATION"
  free -h

  echo ""
  echo "[3] DISK UTILIZATION (/)"
  df -h /

  echo ""
  echo "[4] TOP 5 MEMORY-CONSUMING PROCESSES"
  ps aux --sort=-%mem | head -n 6

  echo ""
  echo "[5] TOP 5 CPU-CONSUMING PROCESSES"
  ps aux --sort=-%cpu | head -n 6

  echo ""
  echo "[6] RECENT SYSTEM ERRORS (journalctl / syslog)"
  if command -v journalctl >/dev/null 2>&1 && journalctl -n 1 >/dev/null 2>&1; then
      journalctl -p err -n 5 --no-pager
  else
      grep -i "error" /var/log/syslog 2>/dev/null | tail -n 5 || echo "No accessible error logs found."
  fi

  echo ""
  echo "[7] FAILED SERVICES"
  if command -v systemctl >/dev/null 2>&1 && systemctl --failed >/dev/null 2>&1; then
      systemctl --failed --no-pager
  else
      echo "systemd not active in this WSL environment."
  fi

  echo ""
  echo "[8] OVERALL SYSTEM HEALTH"
  if [ "$DISK_PCT" -lt 80 ] && [ "$MEM_PCT" -lt 85 ]; then
      echo "STATUS: HEALTHY (Disk: ${DISK_PCT}%, Memory: ${MEM_PCT}%)"
  else
      echo "STATUS: WARNING - High resource usage (Disk: ${DISK_PCT}%, Memory: ${MEM_PCT}%)"
  fi
  echo "============================================================"
} | tee "$REPORT"
