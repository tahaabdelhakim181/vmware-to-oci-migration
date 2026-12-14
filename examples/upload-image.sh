#!/usr/bin/env bash
# Reference upload utility. Requires authenticated OCI CLI and a private bucket.
set -euo pipefail
if [[ $# -ne 3 ]]; then echo "Usage: bash upload-image.sh IMAGE NAMESPACE BUCKET" >&2; exit 2; fi
image=$1
[[ -f "$image" ]] || { echo "Image not found" >&2; exit 1; }
sha256sum -- "$image"
oci os object put --namespace-name "$2" --bucket-name "$3" --file "$image" --name "$(basename "$image")" --no-overwrite
echo "Upload finished; verify remote object integrity before image import."
