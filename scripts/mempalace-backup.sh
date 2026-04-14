#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/mempalace-env.sh"

mkdir -p "$BACKUP_DIR"
STAMP="$(date +%Y%m%d-%H%M%S)"
ARCHIVE="$BACKUP_DIR/mempalace-backup-$STAMP.tar.gz"

tar -czf "$ARCHIVE" \
  -C "$HOME" .mempalace \
  -C "/" home/openclaw/.openclaw/workspace-main \
  -C "/" home/openclaw/.openclaw/workspace-coding \
  -C "/" home/openclaw/.openclaw/workspace-secops \
  -C "/" home/openclaw/.openclaw/workspace-research \
  >/dev/null 2>&1 || {
    echo "[ERROR] Backup failed. Check paths and permissions."
    exit 1
  }

echo "[OK] Backup written to: $ARCHIVE"
