# Logical architecture

```mermaid
flowchart LR
 A["VMware ESXi"] -->|VM import| B["Proxmox VE cluster"]
 B --> C["Ceph storage"]
 B --> D["Backup server"]
```

Illustrative logical topology; no internal addresses or identifiers.
