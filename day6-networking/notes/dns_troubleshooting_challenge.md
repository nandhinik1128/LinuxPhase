# Challenge: Accessible by IP, Not by Domain Name

## Problem Statement
A website loads fine when accessed via its IP address, but fails when accessed via its domain name.

## Diagnosis
This is a **DNS issue** — not a network connectivity issue and not a server downtime issue.
- **Why not network connectivity?** Packets successfully reach the destination IP.
- **Why not the server?** The server responds properly when addressed by IP.
- **Why DNS?** The system cannot translate the domain name into its IP address.

## Step-by-Step Troubleshooting Commands
1. **Confirm connectivity by IP:**
   `ping -c 3 8.8.8.8` (works -> network is fine)
2. **Test DNS resolution:**
   `nslookup example.com` or `dig example.com`
3. **Check DNS server configuration:**
   `cat /etc/resolv.conf`
4. **Check local overrides:**
   `cat /etc/hosts`
5. **Fix / Verify:**
   - Ensure a valid nameserver (e.g., `8.8.8.8` or `1.1.1.1`) is configured.
   - Restart the DNS resolver service if needed (`sudo systemctl restart systemd-resolved`).
