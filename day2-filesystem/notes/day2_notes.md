# Day 2 Notes – Linux Filesystem & Navigation

## Core Commands
- `pwd` – Print Working Directory (shows your exact current path)
- `cd` – Change Directory (`cd ~` home, `cd ..` up one level, `cd -` previous folder)
- `ls` – List directory contents (`-l` long, `-a` hidden files, `-h` human-readable sizes)
- `tree` – Display directories and files in a visual tree structure
- `find` – Search for files by name, type, or size

## Key Directories (Filesystem Hierarchy Standard)
- `/` – Root of the entire filesystem
- `/bin` & `/usr/bin` – Essential user binaries (commands like `ls`, `cp`, `grep`)
- `/etc` – System-wide configuration files
- `/home` – Personal directories for normal users (e.g., `/home/nandhini`)
- `/var` – Variable data that changes often (logs in `/var/log`, caches, databases)
- `/tmp` – Temporary files (cleared on reboot)
- `/dev` – Hardware device files (disks, terminals)
- `/proc` – Virtual filesystem with live kernel and process info
- `/opt` – Optional/third-party software

## Filesystem Map
/ (root)
├── bin -> usr/bin    (basic commands)
├── etc               (config files)
├── home
│   └── nandhini      (your personal files & repos)
├── var
│   └── log           (system & app .log files)
├── tmp               (temporary files)
├── dev               (device files)
├── proc              (live kernel/process info)
├── usr               (user programs & libraries)
└── opt               (optional third-party apps)
