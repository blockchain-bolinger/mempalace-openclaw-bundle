#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/mempalace-env.sh"

TARGET="${1:-all}"
require_file "$MEMPALACE_BIN"

compress_one() {
  local wing="$1"
  echo "[INFO] Compressing $wing"
  "$MEMPALACE_BIN" compress --wing "$wing"
}

case "$TARGET" in
  all)
    compress_one wing_mainclaw
    compress_one wing_codingclaw
    compress_one wing_secopsclaw
    compress_one wing_researchclaw
    ;;
  main) compress_one wing_mainclaw ;;
  coding) compress_one wing_codingclaw ;;
  secops) compress_one wing_secopsclaw ;;
  research) compress_one wing_researchclaw ;;
  *)
    echo "Usage: $0 {all|main|coding|secops|research}"
    exit 1
    ;;
esac

echo "[OK] Compression complete: $TARGET"
