# Task 8 Notes – System Monitoring, Logs & Automation

## Key Log Locations & Tools
- `/var/log/` – Central folder for system, auth, and application logs.
- `journalctl` – Query systemd journal logs:
  - By priority: `journalctl -p err` (errors only)
  - By time: `journalctl --since "1 hour ago"`
  - By service: `journalctl -u <service_name>`
- `dmesg` – View kernel ring buffer messages (hardware, boot, drivers).

## Resource Monitoring Commands
- `df -h` – Disk space usage per mounted filesystem
- `du -sh <dir>` – Disk usage of a specific directory
- `free -h` – RAM and swap utilization
- `uptime` – How long the system has been running and load averages
- `vmstat 1 3` – Snapshot of processes, memory, paging, I/O, and CPU activity
- `systemctl --failed` – List services that failed to start or crashed
