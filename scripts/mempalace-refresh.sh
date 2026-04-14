#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/mempalace-env.sh"

TARGET="${1:-all}"
require_file "$MEMPALACE_BIN"

case "$TARGET" in
  all)
    "$(dirname "$0")/mine-openclaw-agents.sh"
    ;;
  main)
    "$MEMPALACE_BIN" mine "$WORKSPACE_MAIN" --wing wing_mainclaw
    ;;
  coding)
    "$MEMPALACE_BIN" mine "$WORKSPACE_CODING" --wing wing_codingclaw
    ;;
  secops)
    "$MEMPALACE_BIN" mine "$WORKSPACE_SECOPS" --wing wing_secopsclaw
    ;;
  research)
    "$MEMPALACE_BIN" mine "$WORKSPACE_RESEARCH" --wing wing_researchclaw
    ;;
  *)
    echo "Usage: $0 {all|main|coding|secops|research}"
    exit 1
    ;;
esac

echo "[OK] Refresh complete: $TARGET"
