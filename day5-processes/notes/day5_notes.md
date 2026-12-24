# Day 5 Notes – Package Management & Processes

## Package Management
- `apt` – High-level package manager for Ubuntu/Debian (`apt update`, `apt install`, `apt remove`)
- `dpkg` – Low-level tool to inspect/install `.deb` packages (`dpkg -l`, `dpkg -s`)
- `snap` – Universal containerized package manager (`snap list`, `snap install`)

## Process Management
- `ps aux` – Snapshot of currently running processes
- `top` / `htop` – Real-time interactive process and resource monitors
- `command &` – Run a process in the background
- `kill -STOP <PID>` / `kill -CONT <PID>` – Pause and resume a process
- `kill <PID>` / `kill -9 <PID>` – Gracefully stop (`SIGTERM`) or force kill (`SIGKILL`)
- `nice` / `renice` – Start a process with or change its priority (-20 highest to 19 lowest)

## System Resources & Services
- `uptime`, `free -h`, `df -h` – Check load average, RAM, and disk usage
- `systemctl` – Manage systemd services (`daemon-reload`, `enable --now`, `start`, `stop`, `status`)
