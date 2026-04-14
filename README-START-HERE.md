# MemPalace + OpenClaw High-End Bundle

Dieses Bundle richtet MemPalace sauber für dein OpenClaw-Setup mit diesen vier Agenten ein:

- MainClaw
- CodingClaw
- SecOpsClaw
- ResearchClaw

## Enthalten

### Docs
- `docs/TODO-MEMPALACE-SETUP.md` – saubere, detaillierte Abarbeitungsliste

### Konfiguration
- `config/config.json` – empfohlene globale MemPalace-Konfiguration
- `config/identity.txt` – Layer-0-Basisidentität für dein Setup
- `config/wing_config.json` – voroptimierte Wing-Struktur für die vier Agenten

### Skripte
- `scripts/install-mempalace.sh` – Python venv + MemPalace + Verzeichnisstruktur installieren
- `scripts/bootstrap-mempalace-openclaw.sh` – MemPalace-Home initialisieren und Konfig kopieren
- `scripts/mine-openclaw-agents.sh` – die vier Agent-Workspaces indizieren
- `scripts/mempalace-refresh.sh` – Re-Index / Refresh nach Änderungen
- `scripts/mempalace-wakeup.sh` – Wake-up für alle oder einzelne Wings
- `scripts/mempalace-compress.sh` – AAAK-Kompression für einzelne oder alle Wings
- `scripts/mempalace-doctor.sh` – Health-Checks
- `scripts/mempalace-backup.sh` – Backup des MemPalace-Zustands
- `scripts/mempalace-restore-latest.sh` – letztes Backup wiederherstellen
- `scripts/mempalace-register-mcp.sh` – MCP-Startbefehl anzeigen / Wrapper bereitstellen

## Empfohlene Reihenfolge

1. `docs/TODO-MEMPALACE-SETUP.md` lesen
2. `scripts/install-mempalace.sh`
3. `scripts/bootstrap-mempalace-openclaw.sh`
4. `scripts/mine-openclaw-agents.sh`
5. `scripts/mempalace-doctor.sh`
6. `scripts/mempalace-wakeup.sh all`
7. Optional: `scripts/mempalace-compress.sh all`

## Wichtige Annahmen

Dieses Bundle ist auf diese OpenClaw-Struktur optimiert:

- `/home/openclaw/.openclaw/workspace-main`
- `/home/openclaw/.openclaw/workspace-coding`
- `/home/openclaw/.openclaw/workspace-secops`
- `/home/openclaw/.openclaw/workspace-research`
- `/home/openclaw/.openclaw/tools`
- `~/.mempalace`

Falls deine Pfade leicht abweichen, passe in `scripts/mempalace-env.sh` die Variablen an.
