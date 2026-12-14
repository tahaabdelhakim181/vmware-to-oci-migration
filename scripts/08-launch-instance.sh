#!/usr/bin/env bash
# Reference only. Review image compatibility, quota, costs and private subnet before use.
set -euo pipefail
[[ $# == 1 && -f "$1" ]] || { echo "Usage: bash $0 REVIEWED_LAUNCH_JSON" >&2; exit 2; }
# Generate the input template using: oci compute instance launch --generate-full-command-json-input
# Specify image, x86 shape, availability domain, compartment, private subnet,
# SSH public key and assignPublicIp=false in the reviewed input.
oci compute instance launch --from-json "file://$1" --wait-for-state RUNNING
