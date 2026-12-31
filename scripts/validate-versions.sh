#!/usr/bin/env bash
# Check that every default image version matches the platform version in package.json.
# Docs: docs/RELEASE.md
set -euo pipefail

ROOT_DIR="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
cd "${ROOT_DIR}"

expected="$(sed -n 's/^  "version": "\(.*\)",$/\1/p' package.json)"
if [[ -z "${expected}" ]]; then
  echo "Could not read version from package.json" >&2
  exit 1
fi

files=(
  .env.example
  docker/compose/docker-compose.apps.yml
  docker/stack/docker-stack.yml
  docs/DOCKER_STACK.md
  docs/en/DOCKER_STACK.md
)

failed=0
for file in "${files[@]}"; do
  # Matches SERVICE_VERSION=1.2.3 and ${SERVICE_VERSION:-1.2.3}
  versions="$(grep -oE 'SERVICE_VERSION(=|:-)[0-9][^ }]*' "${file}" | sed -E 's/^SERVICE_VERSION(=|:-)//' | sort -u || true)"
  if [[ "${versions}" != "${expected}" ]]; then
    echo "${file}: expected ${expected}, found: ${versions//$'\n'/, }" >&2
    failed=1
  fi
done

if [[ "${failed}" -ne 0 ]]; then
  exit 1
fi
echo "Default image versions match ${expected}"
