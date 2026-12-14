#!/usr/bin/env bash
# Read-only reference checks for Ubuntu guests before OCI migration.
set -euo pipefail
uname -m
if [[ -d /sys/firmware/efi ]]; then echo UEFI; else echo BIOS; fi
lsblk -o NAME,SIZE,TYPE,FSTYPE
ip -brief address
ip route
for module in virtio_pci virtio_blk virtio_net; do
  if modinfo "$module" >/dev/null 2>&1; then echo "$module available"; else echo "Review $module availability (may be built in)"; fi
done
if command -v cloud-init >/dev/null; then cloud-init --version; cloud-init status --long || true; fi
systemctl is-enabled serial-getty@ttyS0.service || true
systemctl is-active postgresql || true
echo "Manually verify DHCP, Oracle datasource, backup integrity and boot compatibility."
