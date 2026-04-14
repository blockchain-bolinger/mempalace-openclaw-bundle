#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/mempalace-env.sh"

require_file "$BUNDLE_DIR/config/config.json"
require_file "$BUNDLE_DIR/config/identity.txt"
require_file "$BUNDLE_DIR/config/wing_config.json"

mkdir -p "$MEMPALACE_HOME"
mkdir -p "$BACKUP_DIR"

cp "$BUNDLE_DIR/config/config.json" "$MEMPALACE_HOME/config.json"
cp "$BUNDLE_DIR/config/identity.txt" "$MEMPALACE_HOME/identity.txt"
cp "$BUNDLE_DIR/config/wing_config.json" "$MEMPALACE_HOME/wing_config.json"

# Keep a dedicated notes area that can also be mined later.
mkdir -p "$MEMPALACE_HOME/imports/general"
mkdir -p "$MEMPALACE_HOME/imports/agents"
mkdir -p "$MEMPALACE_HOME/imports/decisions"

echo "[OK] MemPalace bootstrap complete."
echo "[INFO] Home: $MEMPALACE_HOME"
echo "[INFO] Config files copied."
