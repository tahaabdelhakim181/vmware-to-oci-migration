#!/usr/bin/env bash
# Reference only. Original image import was blocked by quota.
set -euo pipefail
[[ $# == 4 ]] || { echo "Usage: bash $0 COMPARTMENT NAMESPACE BUCKET OBJECT" >&2; exit 2; }
oci compute image import from-object --compartment-id "$1" --namespace "$2" --bucket-name "$3" --name "$4" --source-image-type VMDK --launch-mode PARAVIRTUALIZED --wait-for-state AVAILABLE
