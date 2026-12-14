# Migration workflow

These parameterized reference scripts reconstruct the documented migration procedure. They are not verbatim company scripts.

1. Run [guest preflight](../examples/guest-preflight.sh). Review DHCP, VirtIO, Oracle cloud-init datasource, serial console and boot mode.
2. Run [database backup](03-backup-database.sh) on the source database host. Verify the archive and retain a protected copy.
3. Stop application writes and shut down the source cleanly. Confirm snapshot consolidation and disk compatibility.
4. Run [VMDK conversion](04-convert-vmdk.ps1) on the VMware host.
5. Run [image verification](../examples/verify_image.py) and [private Object Storage upload](../examples/upload-image.sh).
6. Use [custom image import](07-import-custom-image.sh) and [instance launch](08-launch-instance.sh) after confirming quota and boot settings. These steps remained pending in the original project.
7. Run [validation](09-validate-migration.sh) from an authorized application network. Check application response and database readiness; separately verify authenticated database queries and data integrity.

No live migration or infrastructure test has been performed on these reconstructed scripts.
