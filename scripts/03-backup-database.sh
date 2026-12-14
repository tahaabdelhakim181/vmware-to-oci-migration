#!/usr/bin/env bash
# Reconstructed from the documented PostgreSQL backup workflow.
set -euo pipefail
[[ $# == 2 ]] || { echo "Usage: bash $0 DATABASE OUTPUT.dump" >&2; exit 2; }
umask 077
[[ ! -e "$2" ]] || { echo "Output already exists" >&2; exit 1; }
sudo -u postgres pg_dump --format=custom --dbname="$1" > "$2"
pg_restore --list "$2" >/dev/null
sha256sum -- "$2"
