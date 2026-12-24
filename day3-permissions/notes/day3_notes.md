# Day 3 Notes – Permissions & Ownership

## Permission Structure (`-rwxr-xr--`)
- **First char:** `-` (file), `d` (directory), `l` (symlink)
- **Next 3 (`rwx`):** Owner (User - `u`)
- **Next 3 (`r-x`):** Group (`g`)
- **Last 3 (`r--`):** Others (`o`)

## Numeric (Octal) Values
- `r` (Read) = `4`
- `w` (Write) = `2`
- `x` (Execute) = `1`
- Common modes:
  - `755` (`rwxr-xr-x`) – standard for scripts & directories
  - `644` (`rw-r--r--`) – standard for regular files
  - `444` (`r--r--r--`) – read-only file
  - `555` (`r-xr-xr-x`) – read-only directory
  - `1775` (`rwxrwxr-t`) – shared directory with sticky bit

## Key Commands
- `chmod` – Change file/directory permissions (symbolic `chmod +x` or numeric `chmod 755`)
- `chown` – Change owner (and optionally group: `chown user:group file`)
- `chgrp` – Change group ownership
- `umask` – Sets default permissions subtracted from newly created files/directories
