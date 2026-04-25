# ai-app-starter-template

Schlankes GitHub Template Repository fuer neue AI- und Web-App-Projekte mit Python, FastAPI, uv, GitHub, Render, Google Drive und Notion.

## Zweck

Dieses Template ist ein sauberer Startpunkt fuer Projekte, die lokal entwickelt, ueber GitHub versioniert und dauerhaft auf Render gehostet werden. Es vermeidet bewusst Container- und Virtualisierungsabhaengigkeiten, damit dasselbe Projekt nativ auf Shadow Windows, macOS Apple Silicon und Render funktioniert.

## Zielarchitektur

```text
Shadow Neo        = Hauptentwicklung unter Windows 11
MacBook Air M1    = Review und mobile Weiterentwicklung
GitHub            = Code, Versionierung, Pull Requests, Releases
Render            = dauerhaftes Hosting
Google Drive      = kuratierte Sicherung von Doku, Exports und Snapshots
Notion            = Projektjournal, Fortschrittslog, Entscheidungslog
```

Workflow:

```text
Shadow -> GitHub -> MacBook -> GitHub -> Render
                       |
                       +-> Google Drive / Notion fuer Doku und Tracking
```

## Was enthalten ist

- Minimale FastAPI-App
- `/health` Route fuer Monitoring
- Sichere Konfiguration ueber Umgebungsvariablen
- pytest-Test fuer den Healthcheck
- uv-kompatibles `pyproject.toml`
- Render Blueprint mit Python Web Service
- Setup- und Validierungsskripte fuer Windows und macOS
- Dokumentation fuer Secrets, Render, Google Drive, Notion und Projektstart

## Bewusst nicht unterstuetzt

Dieses Template verwendet und benoetigt nicht:

- WinGet
- Docker, Docker Desktop, Docker Engine oder Docker Compose
- WSL2
- Hyper-V
- Dev Containers
- Codespaces
- Kubernetes, VMs oder Linux-first Workflows
- Shadow Neo als dauerhaft laufenden Server

## Voraussetzungen auf Shadow Windows

Installationen sollen nativ unter Windows erfolgen. Empfohlen:

- PowerShell
- Git
- Python 3.11 oder neuer
- uv
- Scoop optional fuer Installation und Updates

Beispiele mit Scoop:

```powershell
scoop install git
scoop install python
scoop install uv
```

Das Setup-Skript prueft die Umgebung, nimmt aber keine riskanten Systemaenderungen vor:

```powershell
.\scripts\setup-shadow.ps1
```

## Voraussetzungen auf macOS Apple Silicon

Empfohlen:

- macOS Terminal
- Git
- Python 3.11 oder neuer
- uv
- Apple Silicon native Python/uv Installation

Pruefung:

```bash
./scripts/setup-mac.sh
```

## Lokaler Start mit uv

Abhaengigkeiten installieren:

```bash
uv sync
```

Windows:

```powershell
.\scripts\run-local.ps1
```

macOS:

```bash
./scripts/run-local.sh
```

Direkt:

```bash
uv run uvicorn app.main:app --reload
```

Danach:

- App: `http://127.0.0.1:8000`
- Healthcheck: `http://127.0.0.1:8000/health`
- OpenAPI Docs: `http://127.0.0.1:8000/docs`

## Tests

```bash
uv run pytest
```

Die Tests setzen keine externen Services voraus.

## Deployment auf Render

Dieses Repository enthaelt `render.yaml` fuer einen Render Python Web Service.

Build Command:

```bash
pip install uv && uv sync --no-dev
```

Start Command:

```bash
uv run uvicorn app.main:app --host 0.0.0.0 --port $PORT
```

Render setzt `PORT` automatisch. Secrets und API Keys gehoeren in Render Environment Variables, nicht ins Repository.

## Verwendung als GitHub Template

1. Repository auf GitHub erstellen und Code pushen.
2. In GitHub `Settings` oeffnen.
3. Unter `General` die Option `Template repository` aktivieren.
4. Neue Projekte spaeter ueber `Use this template` erstellen.

## Sicherheitsregeln fuer Secrets

- Keine echten Secrets in Git committen.
- Lokale Secrets nur in `.env`.
- Produktions-Secrets nur in Render Environment Variables.
- `.env.example` enthaelt nur Platzhalter.
- Google Drive Snapshots vor Upload manuell pruefen.
- Pull Requests immer auf versehentliche Secrets pruefen.

## Google Drive Backup-Regeln

Google Drive ist kein Ersatz fuer GitHub. Es dient nur fuer kuratierte Sicherung von:

- Briefings
- Architektur-Dokumenten
- Prompt-Sammlungen
- Exports
- anonymisierten Testdaten
- ZIP-Snapshots nach Meilensteinen
- Notion-Exports

Aktive Repositories werden nicht ueber Google Drive synchronisiert.

## Notion Tracking-Regeln

Notion dient als Projektjournal:

- Fortschrittslog
- Entscheidungslog
- offene Punkte
- Risiken
- Deployment- und Betriebsnotizen
- Links zu GitHub, Render und Google Drive

Keine Secrets in Notion speichern.

## Optionale spaetere Erweiterungen

Dieses Template erzwingt keine Datenbank. Bei Bedarf koennen spaeter nativ und portabel ergaenzt werden:

- SQLite fuer einfache lokale Persistenz
- DuckDB fuer lokale Analyse und Tabellen
- Chroma `PersistentClient` fuer lokale Vektor-Prototypen
- LanceDB fuer lokale oder dateibasierte Vektor-Workflows
- Render PostgreSQL fuer produktive relationale Daten
- Render Background Worker fuer Jobs
- Render Cron Jobs fuer geplante Aufgaben
