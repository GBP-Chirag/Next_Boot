#!/usr/bin/env bash
set -euo pipefail

DRY_RUN=false
TARGET_BIN_DIR="${HOME}/.local/bin"
SOURCE_BIN="${1:-./bin/myapp}"

for arg in "$@"; do
  if [ "$arg" = "--dry-run" ]; then
    DRY_RUN=true
  fi
done

echo "Target directory: ${TARGET_BIN_DIR}"
if [ "$DRY_RUN" = true ]; then
  echo "[dry-run] Would create ${TARGET_BIN_DIR} and install ${SOURCE_BIN}"
  exit 0
fi

mkdir -p "${TARGET_BIN_DIR}"
cp "${SOURCE_BIN}" "${TARGET_BIN_DIR}/"
chmod +x "${TARGET_BIN_DIR}/$(basename "${SOURCE_BIN}")"
echo "Installed to ${TARGET_BIN_DIR}"
