#!/usr/bin/env bash
# Reference acceptance checks; not recorded target deployment results.
set -euo pipefail
[[ $# == 2 ]] || { echo "Usage: bash $0 HEALTH_URL DATABASE_HOST" >&2; exit 2; }
curl --fail --silent --show-error --max-time 15 "$1"
echo
pg_isready -h "$2" -p 5432 -t 5
