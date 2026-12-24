# Task 6 Notes – Networking & Connectivity

## Core Concepts
- **IP Address:** Logical address identifying a device on a network (e.g., `172.x.x.x` or `192.168.x.x`).
- **MAC Address:** Physical hardware address burned into a network card (e.g., `00:15:5d:xx:xx:xx`).
- **Default Gateway:** The router IP your system sends traffic to when reaching external networks.
- **DNS (Domain Name System):** Translates human-readable domain names (like `google.com`) into IP addresses.
- **Ports:** Logical endpoints for services on a host (e.g., `22` SSH, `80` HTTP, `443` HTTPS, `53` DNS).
- **TCP vs UDP:**
  - *TCP:* Connection-oriented, reliable, ordered delivery (HTTP, SSH, FTP).
  - *UDP:* Connectionless, faster, lower overhead (DNS, video streaming, gaming).

## Key Commands
- `ip a` / `ip route` – View interfaces, IP/MAC addresses, and default gateway
- `hostname -I` – Quick display of local IP address(es)
- `ss -tuln` – View listening TCP/UDP ports
- `ping` – Test reachability to a host or IP
- `dig` / `nslookup` – Query DNS records
- `traceroute` – Trace the network hops packets take to a destination
- `curl` / `wget` – Fetch URLs and download files from the terminal
