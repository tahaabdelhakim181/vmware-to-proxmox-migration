#!/usr/bin/env bash
# Read-only reference checks on the target Proxmox node.
set -euo pipefail
[[ $# == 1 && "$1" =~ ^[0-9]+$ ]] || { echo "Usage: bash $0 VMID" >&2; exit 2; }
qm status "$1"
qm config "$1"
pvesm status
if ! qm agent "$1" ping; then echo "Guest agent unavailable; verify guest manually." >&2; fi
echo "Separately validate guest networking, application health and backup recovery."
