# Implementation

1. Validate source application and database.
2. Prepare x86_64 guest with DHCP, VirtIO, serial console and Oracle cloud-init datasource.
3. Power off and convert database disk, calculate SHA-256 and upload to private Object Storage.
4. Pending: resolve image quota, import and launch database, validate PostgreSQL, migrate application and attach load balancer.
