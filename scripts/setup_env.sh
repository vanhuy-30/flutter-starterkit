#!/usr/bin/env bash
# Creates the env files the app loads, without touching existing ones.

set -euo pipefail

cd "$(dirname "$0")/.."

for env in dev staging production; do
  file="assets/env/.env.${env}"
  if [[ -f "${file}" ]]; then
    echo "Kept    ${file}"
  else
    sed "s/^ENV=.*/ENV=${env}/" assets/env/.env.example > "${file}"
    echo "Created ${file}"
  fi
done
