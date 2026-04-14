#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/mempalace-env.sh"

LATEST="$(ls -1t "$BACKUP_DIR"/mempalace-backup-*.tar.gz 2>/dev/null | head -n 1 || true)"

if [[ -z "$LATEST" ]]; then
  echo "[ERROR] No backup archives found in $BACKUP_DIR"
  exit 1
fi

echo "[INFO] Restoring latest backup: $LATEST"
tar -xzf "$LATEST" -C / || {
  echo "[ERROR] Restore failed."
  exit 1
}

echo "[OK] Restore finished."
