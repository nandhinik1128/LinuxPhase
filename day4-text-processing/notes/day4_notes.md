# Day 4 Notes – Text Processing

## Core Tools
- `grep` – Search text using patterns (`-i` ignore case, `-c` count, `-o` only match, `-E` extended regex)
- `awk` – Field-based text processing (`awk '{print $1, $4}' file`)
- `sed` – Stream editor for find-and-replace (`sed 's/old/new/g' file`)
- `cut` – Slice columns by delimiter (`cut -d' ' -f1,3 file`)
- `tr` – Translate or delete characters (`tr 'A-Z' 'a-z'`)
- `sort` – Sort lines (`-n` numeric, `-r` reverse)
- `uniq` – Filter/count adjacent duplicate lines (`-c` count; usually paired after `sort`)
- `wc` – Count lines (`-l`), words (`-w`), and bytes/characters (`-c`)

## Useful Pipeline Example
Extract IP addresses and rank them by frequency:
`grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' sample_server.log | sort | uniq -c | sort -nr`
