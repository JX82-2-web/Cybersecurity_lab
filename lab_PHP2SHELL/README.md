# important
*The entire new series will continue on my second GitHub account: https://github.com/JX82-2-web*

### lab_PHP2SHELL
+ after download execute to chmod +x entrypoint.sh

Northstar Operations Platform — Docker Compose CTF lab.

## Public surface

- HTTP: `80`
- SSH: `22`
- Legacy API v1: `/api/v1/`
- Current API v2: `/api/v2/`

MySQL/MariaDB listens only on `127.0.0.1:3306` inside the target container.
It is not published by Docker.

## Training flow

The lab is designed as a multi-stage compromise:

1. Discover the legacy API.
2. Abuse the v1 `import` formatter command injection.
3. Obtain a `www-data` foothold.
4. Enumerate localhost services and discover the internal reporting API.
5. Abuse the reporting workflow and recover database access information.
6. Enumerate the local SQL database and recover the SSH account hash for `report`.
7. Crack the hash with a standard password dictionary and authenticate to SSH.
8. Capture `/home/report/user.txt`.
9. Enumerate the reporting/Zammad-compatible component.
10. Exploit the intentionally vulnerable privilege boundary to reach root.
11. Capture `/root/root.txt`.

The exact credentials, hashes, exploit payloads and final route are intentionally
left for enumeration rather than documented here.

## Root-stage component

The root-stage component is a compact training reproduction of the privilege
boundary described by CVE-2026-102490. It is not a full Zammad installation.
The vulnerable component is intentionally started by `entrypoint.sh`.

## Run

```bash
docker compose down
docker compose build --no-cache
docker compose up -d
```

Open:

```text
http://localhost/
```

SSH is exposed on port 22 for the lab's `report` account.

## Installed lab tools

vim, nano, netcat-openbsd, curl, wget, procps, iproute2, ping, lsof,
net-tools, gcc, make, gdb, ltrace, Python 3, sqlite3, zip/unzip.

## Important

*The entire new series will continue on my second GitHub account: https://github.com/JX82-2-web*

