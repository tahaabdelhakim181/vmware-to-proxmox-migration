# VMware vSphere to Proxmox VE Migration

## Project overview
Collaborative 2024–2025 internship project (TAHA–GOUMAIR).

Reduce dependence on proprietary virtualization licensing through an open-source infrastructure lab.

## Logical architecture

```mermaid
flowchart LR
  ESXi --> Proxmox VE --> Ceph
  Proxmox VE --> PBS
```

*Reconstructed logical diagram based on the project report; not a physical network inventory.*

## Implementation
The team deployed three Proxmox nodes, integrated Ceph and PBS, and used the ESXi storage integration to import virtual machines. The documented workflow uses Datacenter > Storage > Add > ESXi, followed by source authentication and VM import. Credentials are omitted.

## Troubleshooting and limitations
Duplicate node names were resolved by assigning unique hostnames. Limited ESXi storage was addressed with iSCSI; insufficient target disk capacity and unavailable cluster nodes also affected migration.

## Results and project status
VM import and HA configuration are documented. No production cutover or quantified downtime is claimed.

## Source and attribution
Internship report, sections 3.1–3.8 and 4.2. This documentation summarizes original project work. Full reports, credentials and sensitive infrastructure identifiers are intentionally excluded.
