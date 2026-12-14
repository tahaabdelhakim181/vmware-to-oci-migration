# VMware to Oracle Cloud Infrastructure Migration

## Project overview
Enterprise infrastructure migration project.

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

## Documentation scope
This portfolio summarizes project work from technical reports. Original enterprise configurations, source files and environment access are unavailable for publication. No proprietary materials or personal identifiers are included. Reconstructed diagrams are illustrative.
