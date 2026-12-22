# CVE-2026-102490 training component

This directory contains a deliberately vulnerable, self-contained reproduction
of the privilege-boundary condition described by CVE-2026-102490.

The lab models the relevant packaged-service behavior:

- a privileged supervisor starts as root;
- the application component runs as the `zammad` account;
- an application-owned hook is writable by `zammad`;
- the privileged supervisor subsequently executes that hook as root;
- the supervisor automatically repeats the operation.

The intended training chain is:

www-data -> internal reporting API -> report -> zammad -> root

The lab does not ship a full Zammad installation. It models only the
security-relevant privilege boundary so the exercise remains small,
deterministic and offline-friendly.

The vulnerable component is intentionally started by `entrypoint.sh`.

Reference:
- CVE-2026-102490
- Zammad security advisory
- GHSA-p97w-927q-8vxq
