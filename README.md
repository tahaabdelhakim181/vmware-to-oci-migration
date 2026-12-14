# VMware to OCI Migration

**Technology stack:** VMware · Ubuntu · PostgreSQL · OCI

![VMware](https://img.shields.io/badge/VMware-334155?style=flat-square) ![Ubuntu](https://img.shields.io/badge/Ubuntu-334155?style=flat-square) ![PostgreSQL](https://img.shields.io/badge/PostgreSQL-334155?style=flat-square) ![OCI](https://img.shields.io/badge/OCI-334155?style=flat-square)

## Architecture

```mermaid
flowchart LR
 A["Source VM"] --> B["VMDK"]
 B --> C["Object Storage"]
 C -.->|Pending quota| D["Custom image"]
```

## Implementation
- Validate source application and database.
- Prepare x86_64 guest with DHCP, VirtIO, serial console and Oracle cloud-init datasource.
- Power off and convert database disk, calculate SHA-256 and upload to private Object Storage.
- Pending: resolve image quota, import and launch database, validate PostgreSQL, migrate application and attach load balancer.

## Results
- Source health, database connectivity and upload verified.
- Custom-image quota blocked import; final cutover pending.

## Documentation
- [Implementation](docs/implementation.md)
- [Validation](docs/validation.md)
- [Troubleshooting](docs/troubleshooting.md)
- [Security](docs/security.md)
- [Reference examples](examples/README.md)
- [Architecture](architecture/README.md)

Original enterprise files are not distributed. Examples are illustrative.

## Reference migration toolkit

- [Guest preflight](examples/guest-preflight.sh): read-only Ubuntu checks.
- [Image integrity](examples/verify_image.py): SHA-256 calculation and comparison.
- [Object Storage upload](examples/upload-image.sh): authenticated OCI CLI, private bucket required.

Power off the source before disk conversion. Use a supported VMware conversion workflow; verify boot compatibility and backups. Custom-image import and instance launch remain manual, quota-dependent steps. These utilities are reconstructed examples, not original scripts or tested migration automation.

## Migration workflow

[Migration scripts and execution sequence](scripts/README.md)
