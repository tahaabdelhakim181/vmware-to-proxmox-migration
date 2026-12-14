#!/usr/bin/env bash
# Independent reference. Import an exported VMware disk into an existing stopped VM.
set -euo pipefail
[[ $# == 3 ]] || { echo "Usage: bash $0 VMID EXPORTED_DISK STORAGE" >&2; exit 2; }
[[ "$1" =~ ^[0-9]+$ && -f "$2" ]] || exit 2
[[ "$(qm status "$1")" == "status: stopped" ]] || { echo "VM must be stopped" >&2; exit 1; }
pvesm status
qemu-img info "$2"
echo "Confirm source is offline, snapshots consolidated and target capacity sufficient."
read -r -p "Type IMPORT to continue: " answer
[[ "$answer" == IMPORT ]] || exit 1
qm importdisk "$1" "$2" "$3"
qm config "$1"
echo "Review unused disk, controller, boot order and firmware before starting."
