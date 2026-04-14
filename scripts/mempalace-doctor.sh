#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/mempalace-env.sh"

fail=0

check_file() {
  local path="$1"
  if [[ -f "$path" ]]; then
    echo "[OK] File exists: $path"
  else
    echo "[FAIL] File missing: $path"
    fail=1
  fi
}

check_dir() {
  local path="$1"
  if [[ -d "$path" ]]; then
    echo "[OK] Dir exists: $path"
  else
    echo "[FAIL] Dir missing: $path"
    fail=1
  fi
}

check_dir "$OPENCLAW_HOME"
check_dir "$MEMPALACE_HOME"
check_dir "$BACKUP_DIR"
check_dir "$WORKSPACE_MAIN"
check_dir "$WORKSPACE_CODING"
check_dir "$WORKSPACE_SECOPS"
check_dir "$WORKSPACE_RESEARCH"
check_file "$MEMPALACE_HOME/config.json"
check_file "$MEMPALACE_HOME/identity.txt"
check_file "$MEMPALACE_HOME/wing_config.json"
check_file "$MEMPALACE_BIN"

if [[ -f "$MEMPALACE_BIN" ]]; then
  if "$MEMPALACE_BIN" status >/dev/null 2>&1; then
    echo "[OK] mempalace status succeeded"
  else
    echo "[WARN] mempalace status returned non-zero. Base files may exist, but index may not be initialized yet."
  fi
fi

if [[ "$fail" -ne 0 ]]; then
  echo "[RESULT] Doctor found blocking issues."
  exit 1
fi

echo "[RESULT] Doctor finished. Core structure looks healthy."
