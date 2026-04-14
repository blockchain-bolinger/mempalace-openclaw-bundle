#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/mempalace-env.sh"

require_file "$MEMPALACE_VENV/bin/python"

cat <<CMD
Use this MCP command in a compatible client/registry:

$MEMPALACE_VENV/bin/python -m mempalace.mcp_server

Suggested wrapper path:
$OPENCLAW_HOME/tools/bin/mempalace-mcp
CMD

cat > "$OPENCLAW_HOME/tools/bin/mempalace-mcp" <<WRAP
#!/usr/bin/env bash
exec "$MEMPALACE_VENV/bin/python" -m mempalace.mcp_server
WRAP
chmod +x "$OPENCLAW_HOME/tools/bin/mempalace-mcp"

echo "[OK] MCP wrapper created: $OPENCLAW_HOME/tools/bin/mempalace-mcp"
