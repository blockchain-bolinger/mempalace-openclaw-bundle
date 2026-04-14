#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/mempalace-env.sh"

require_cmd "$PYTHON_BIN"

mkdir -p "$OPENCLAW_HOME/tools/venvs"
mkdir -p "$OPENCLAW_HOME/tools/bin"
mkdir -p "$BACKUP_DIR"
mkdir -p "$MEMPALACE_HOME"

if [[ ! -d "$MEMPALACE_VENV" ]]; then
  "$PYTHON_BIN" -m venv "$MEMPALACE_VENV"
fi

"$MEMPALACE_VENV/bin/pip" install --upgrade pip wheel setuptools
"$MEMPALACE_VENV/bin/pip" install --upgrade mempalace

cat > "$OPENCLAW_HOME/tools/bin/mempalace" <<WRAP
#!/usr/bin/env bash
exec "$MEMPALACE_VENV/bin/mempalace" "\$@"
WRAP
chmod +x "$OPENCLAW_HOME/tools/bin/mempalace"

echo "[OK] MemPalace installed."
echo "[INFO] Binary: $MEMPALACE_VENV/bin/mempalace"
echo "[INFO] Wrapper: $OPENCLAW_HOME/tools/bin/mempalace"
"$MEMPALACE_VENV/bin/mempalace" --help >/dev/null
