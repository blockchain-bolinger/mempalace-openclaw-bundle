#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/mempalace-env.sh"

TARGET="${1:-all}"
require_file "$MEMPALACE_BIN"

wake_one() {
  local wing="$1"
  echo "=============================="
  echo "Wake-up: $wing"
  echo "=============================="
  "$MEMPALACE_BIN" wake-up --wing "$wing"
  echo
}

case "$TARGET" in
  all)
    wake_one wing_mainclaw
    wake_one wing_codingclaw
    wake_one wing_secopsclaw
    wake_one wing_researchclaw
    ;;
  main) "$MEMPALACE_BIN" wake-up --wing wing_mainclaw ;;
  coding) "$MEMPALACE_BIN" wake-up --wing wing_codingclaw ;;
  secops) "$MEMPALACE_BIN" wake-up --wing wing_secopsclaw ;;
  research) "$MEMPALACE_BIN" wake-up --wing wing_researchclaw ;;
  general) "$MEMPALACE_BIN" wake-up ;;
  *)
    echo "Usage: $0 {all|main|coding|secops|research|general}"
    exit 1
    ;;
esac
