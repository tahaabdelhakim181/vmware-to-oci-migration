# VMware to Oracle Cloud Infrastructure Migration

## Project overview
2025–2026 concurrent internship, eight months.

Rehost a two-tier Ubuntu application while preserving service dependencies and database integrity.

## Logical architecture

```mermaid
flowchart LR
  VMware --> VMDK --> ObjectStorage
  ObjectStorage -. pending import .-> OCICompute
```

*Reconstructed logical diagram based on the project report; not a physical network inventory.*

## Implementation
The source application used Nginx, Gunicorn and Flask with a separate PostgreSQL VM. The database was prepared first: x86_64, DHCP, VirtIO, serial console, Oracle cloud-init datasource and database backup checks. A powered-off disk was converted into a single VMDK, SHA-256 checked and uploaded to private Object Storage.

## Troubleshooting and limitations
PostgreSQL listening and schema privileges, Gunicorn service paths, Nginx reverse proxy and DHCP changes were addressed. OCI Arm capacity issues affected a test instance; the migrated x86 guest requires a compatible x86 shape.

## Results and project status
Source health and database connectivity, disk preparation and upload were validated. Custom-image-count quota blocked image import. Database launch, application migration and final cutover remain pending at report submission.

## Source and attribution
Internship report, sections 1.2, 5.4–5.5 and 6.1–6.2. This documentation summarizes original project work. Full reports, credentials and sensitive infrastructure identifiers are intentionally excluded.
