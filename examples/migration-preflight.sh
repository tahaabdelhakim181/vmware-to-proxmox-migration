#!/usr/bin/env bash
# Independent reference diagnostic; not original enterprise code.
set -euo pipefail
for cmd in pveversion pvesm qm; do command -v "$cmd" >/dev/null || { echo "Missing $cmd" >&2; exit 1; }; done
pveversion
pvesm status
qm list
if command -v pvecm >/dev/null; then pvecm status; fi
echo "Review target capacity, guest compatibility and backups before importing."
