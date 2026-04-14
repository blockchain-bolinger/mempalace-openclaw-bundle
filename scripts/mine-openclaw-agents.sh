#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/mempalace-env.sh"

require_file "$MEMPALACE_BIN"

mine_if_exists() {
  local wing="$1"
  local dir="$2"
  if [[ -d "$dir" ]]; then
    echo "[INFO] Mining $wing from $dir"
    "$MEMPALACE_BIN" mine "$dir" --wing "$wing"
  else
    echo "[WARN] Skipping missing directory: $dir"
  fi
}

mine_if_exists wing_mainclaw "$WORKSPACE_MAIN"
mine_if_exists wing_codingclaw "$WORKSPACE_CODING"
mine_if_exists wing_secopsclaw "$WORKSPACE_SECOPS"
mine_if_exists wing_researchclaw "$WORKSPACE_RESEARCH"

echo "[OK] Agent mining finished."
