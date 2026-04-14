# To-do-Liste: MemPalace sauber in OpenClaw integrieren

## Zielbild

MemPalace wird als **persistente lokale Memory-Schicht** für dein OpenClaw-System genutzt. Es speichert nicht nur generische Konversationen, sondern vor allem:

- Architekturentscheidungen
- Setup-Änderungen
- Skripte, Playbooks und Checklisten
- Agent-spezifisches Wissen
- wiederkehrende Befehle, Debugging-Erkenntnisse und Betriebswissen

Das Setup ist auf vier Wings optimiert:

- `wing_mainclaw`
- `wing_codingclaw`
- `wing_secopsclaw`
- `wing_researchclaw`

---

## Phase 1 – Basis sauber vorbereiten

### 1. Python-Umgebung isolieren
- Eine eigene venv für MemPalace nutzen
- Nicht in die globale Python-Umgebung mischen
- Ziel: saubere Updates, saubere Rollbacks

### 2. Verzeichnisstruktur festziehen
Prüfen, dass diese Pfade existieren:

- `/home/openclaw/.openclaw/workspace-main`
- `/home/openclaw/.openclaw/workspace-coding`
- `/home/openclaw/.openclaw/workspace-secops`
- `/home/openclaw/.openclaw/workspace-research`
- `/home/openclaw/.openclaw/tools`
- `/home/openclaw/.openclaw/backups`
- `~/.mempalace`

### 3. Backup-Punkt vor Integration
Vor dem ersten produktiven Lauf:

- OpenClaw-Config sichern
- Agent-Dateien sichern
- spätere Restore-Route testen

---

## Phase 2 – MemPalace installieren

### 4. MemPalace installieren
- venv erstellen
- `pip`, `wheel`, `setuptools` aktualisieren
- `mempalace` installieren

### 5. CLI prüfen
Testen:

- `mempalace --help`
- `mempalace status`

Wenn das sauber läuft, ist die Basis intakt.

---

## Phase 3 – Palace-Struktur für OpenClaw definieren

### 6. Layer-0-Identität setzen
Die Datei `~/.mempalace/identity.txt` sollte nicht generisch sein, sondern dein reales System beschreiben:

- Orchestrator: MainClaw
- Spezialisten: CodingClaw, SecOpsClaw, ResearchClaw
- Primary model: `openai-codex/gpt-5.4`
- Fallback: `google-gemini-cli/gemini-3-flash-preview`
- Ziel: lokales, gehärtetes, produktionsnahes Multi-Agent-System

### 7. Wing-Struktur fest definieren
Für dein Setup ist **eine stabile, manuell gepflegte Wing-Struktur** sinnvoller als eine rein automatische Zuordnung.

Empfohlene Wings:

- `wing_mainclaw`
- `wing_codingclaw`
- `wing_secopsclaw`
- `wing_researchclaw`
- optional: `wing_general`

### 8. Schlüsselwörter pro Wing pflegen
Jeder Wing bekommt Keywords für bessere Zuordnung.

Beispiele:

- MainClaw: orchestration, delegation, routing, planner
- CodingClaw: frontend, backend, script, bugfix, vercel, supabase
- SecOpsClaw: pentest, audit, recon, exploit, hardening
- ResearchClaw: osint, entity, domain, phone, company, social

---

## Phase 4 – Die vier Agent-Workspaces minen

### 9. MainClaw minen
Was rein soll:

- AGENTS.md
- IDENTITY.md
- SOUL.md
- TOOLS.md
- USER.md
- HEARTBEAT.md
- MEMORY.md
- Projekt-Notizen
- Setup-Checklisten

### 10. CodingClaw minen
Zusätzlich wichtig:

- Skripte
- Code-Templates
- Deployment-Notizen
- Fehleranalysen
- Backend-/Frontend-Patterns

### 11. SecOpsClaw minen
Zusätzlich wichtig:

- Audit-Dateien
- Playbooks
- autorisierte Testnotizen
- Härtungs-Checklisten
- Lab-Dokumentation

### 12. ResearchClaw minen
Zusätzlich wichtig:

- OSINT-Methodik
- Recherche-Templates
- Quellenmodelle
- Dorking-Listen
- Bewertungsraster

---

## Phase 5 – Betriebsmodus optimieren

### 13. Refresh-Workflow definieren
Nach jeder relevanten Änderung sollte ein Re-Mine möglich sein.

Empfehlung:

- nach Agent-Datei-Änderungen
- nach neuen Skripten
- nach neuen Projekt-Checklisten
- nach Architekturentscheidungen

### 14. Wake-up-Workflow definieren
Regelmäßig nutzen:

- `mempalace wake-up`
- `mempalace wake-up --wing <wing>`

Das ist besonders stark für:

- Session-Start
- Agent-Wechsel
- längere Unterbrechungen

### 15. Kompression gezielt aktivieren
AAAK-Kompression nur nach einer stabilen ersten Indizierung fahren.

Empfehlung:

- zuerst Basis testen
- danach selektiv je Wing komprimieren

---

## Phase 6 – MCP-Anbindung vorbereiten

### 16. MCP-Server bereitstellen
MemPalace stellt einen MCP-Server bereit. Das ist der entscheidende Schritt, damit ein kompatibler AI-Client das Memory aktiv nutzen kann.

### 17. Wrapper-Befehl festlegen
Für dein Setup ist ein stabiler Wrapper sinnvoll, damit überall dieselbe venv verwendet wird.

### 18. Integration später in OpenClaw-Client bzw. MCP-Registry referenzieren
Je nach deinem konkreten OpenClaw-Startmechanismus:

- zentraler MCP-Registry-Eintrag
- Client-spezifischer Startbefehl
- Shell alias / launcher script

---

## Phase 7 – Härtung und Betrieb

### 19. Backup-Strategie aktivieren
Sichern:

- `~/.mempalace`
- OpenClaw-Agent-Dateien
- relevante Tool-Skripte

### 20. Restore testen
Ein Backup ohne Restore-Test ist wertlos.

Mindestens einmal prüfen:

- Backup erzeugen
- in Testpfad entpacken
- Struktur validieren

### 21. Doctor-Checks regelmäßig fahren
Wöchentlich oder nach größeren Umbauten:

- CLI vorhanden?
- Config vorhanden?
- Identity vorhanden?
- Wing-Konfig vorhanden?
- Workspaces vorhanden?
- Indexierung bereits gelaufen?

---

## Phase 8 – Was du danach als Nächstes optimieren solltest

### 22. Auto-Refresh bauen
Später sinnvoll:

- cronjob oder systemd timer
- nur geänderte Agent-Ordner erneut indizieren

### 23. Hook-basierte Saves prüfen
MemPalace bringt Hooks mit. Das kann später für chat- oder clientseitige Save-Automation nützlich sein.

### 24. Wissenshygiene etablieren
Wichtig für gute Trefferqualität:

- keine unnötigen Dumps
- klare Dateinamen
- agent-spezifische Themen sauber trennen
- alte Experimentaldateien archivieren

### 25. Decision Logs standardisieren
Stark für spätere Memory-Qualität:

- zentrale Decision-Logs je Agent
- kurze, klare Architekturentscheidungen
- Datumspräfixe

---

## Empfohlener operativer Ablauf

1. Installieren
2. Bootstrappen
3. Konfig kopieren
4. Agent-Workspaces indizieren
5. Doctor laufen lassen
6. Wake-up testen
7. Kompression testen
8. Backup erstellen
9. Restore testen
10. MCP anbinden

---

## Erfolgskriterien

Das Setup ist fertig, wenn:

- `mempalace status` ohne Fehler läuft
- alle vier Agent-Wings vorhanden sind
- Wake-up pro Wing funktioniert
- die Agent-Workspaces durchsuchbar sind
- Backup und Restore funktionieren
- MCP-Wrapper verfügbar ist
