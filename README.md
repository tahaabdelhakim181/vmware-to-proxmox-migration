# VMware to Proxmox VE Migration

**Technology stack:** VMware ESXi | Proxmox VE | KVM | Ceph | PBS

![VMware ESXi](https://img.shields.io/badge/VMware%20ESXi-334155?style=flat-square) ![Proxmox VE](https://img.shields.io/badge/Proxmox%20VE-334155?style=flat-square) ![KVM](https://img.shields.io/badge/KVM-334155?style=flat-square) ![Ceph](https://img.shields.io/badge/Ceph-334155?style=flat-square) ![PBS](https://img.shields.io/badge/PBS-334155?style=flat-square)

Technical case study based on project documentation. Original enterprise files are not distributed.

## Architecture

```mermaid
flowchart LR
 A["VMware ESXi"] -->|VM import| B["Proxmox VE cluster"]
 B --> C["Ceph storage"]
 B --> D["Backup server"]
```

## Implementation scope
- Install three Proxmox nodes with unique hostnames.
- Create the cluster and join the remaining nodes.
- Integrate Ceph storage and PBS.
- Add ESXi as a storage source and authenticate using authorized credentials.
- Select the VM and import it to target storage.
- Configure HA groups and resources.

## Technical challenges
- Duplicate hostnames prevented cluster creation; unique names resolved the conflict.
- Limited ESXi storage was expanded using iSCSI.
- Unavailable cluster node was restarted and reintegrated.
- Target storage capacity was increased to address slow migration.

## Results and limitations
- VM import and HA configuration documented.
- Production cutover and measured downtime not established.

## Technical documentation
- [Implementation](docs/implementation.md)
- [Troubleshooting](docs/troubleshooting.md)
- [Validation](docs/validation.md)
- [Security](docs/security.md)
- [Reference examples](examples/README.md)
- [Architecture](architecture/README.md)

## Confidentiality
No proprietary configurations, credentials, personal names or internal identifiers are published. Reference examples are not execution evidence.

## Technical experience report

[Technical case study](docs/retour-experience.md): implementation stages, seven documented technical difficulties, remediation, results and lessons learned.

## Migration automation

[Reference scripts and rollback procedure](scripts/README.md)
