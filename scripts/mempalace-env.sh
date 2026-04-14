#!/usr/bin/env bash
set -euo pipefail

export OPENCLAW_HOME="${OPENCLAW_HOME:-/home/openclaw/.openclaw}"
export MEMPALACE_HOME="${MEMPALACE_HOME:-$HOME/.mempalace}"
export MEMPALACE_VENV="${MEMPALACE_VENV:-$OPENCLAW_HOME/tools/venvs/mempalace}"
export MEMPALACE_BIN="${MEMPALACE_BIN:-$MEMPALACE_VENV/bin/mempalace}"
export PYTHON_BIN="${PYTHON_BIN:-python3}"

export WORKSPACE_MAIN="${WORKSPACE_MAIN:-$OPENCLAW_HOME/workspace-main}"
export WORKSPACE_CODING="${WORKSPACE_CODING:-$OPENCLAW_HOME/workspace-coding}"
export WORKSPACE_SECOPS="${WORKSPACE_SECOPS:-$OPENCLAW_HOME/workspace-secops}"
export WORKSPACE_RESEARCH="${WORKSPACE_RESEARCH:-$OPENCLAW_HOME/workspace-research}"

export BACKUP_DIR="${BACKUP_DIR:-$OPENCLAW_HOME/backups/mempalace}"
export BUNDLE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

require_cmd() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "[ERROR] Missing command: $1" >&2
    exit 1
  }
}

require_file() {
  [[ -f "$1" ]] || {
    echo "[ERROR] Missing file: $1" >&2
    exit 1
  }
}

require_dir() {
  [[ -d "$1" ]] || {
    echo "[ERROR] Missing directory: $1" >&2
    exit 1
  }
}
