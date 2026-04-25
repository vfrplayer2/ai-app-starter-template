# Architecture Decision Log

Dieses ADR-Log dokumentiert initiale Architekturentscheidungen. Neue Entscheidungen werden unten ergaenzt.

## ADR-001: GitHub ist Source of Truth fuer Code

**Datum:** YYYY-MM-DD

**Entscheidung:** Code, Branches, Pull Requests und Releases werden in GitHub verwaltet.

**Kontext:** Das Projekt soll zwischen Shadow Windows, MacBook und Render portabel bleiben.

**Alternativen:** Google Drive Sync, lokale ZIP-Ablage, manuelle Dateikopien.

**Begruendung:** GitHub bietet Versionierung, Reviews, Issues, Releases und klare Historie.

**Auswirkungen:** Google Drive speichert nur kuratierte Artefakte, nicht das aktive Repository.

**Reversibilitaet:** Hoch. Das Git-Repository kann spaeter zu einem anderen Git-Host migriert werden.

## ADR-002: Render ist Hosting-Ziel

**Datum:** YYYY-MM-DD

**Entscheidung:** Produktives Hosting erfolgt auf Render.

**Kontext:** Shadow darf kein dauerhaft laufender Server sein.

**Alternativen:** Shadow als Server, VPS, Kubernetes, lokale Server.

**Begruendung:** Render bietet GitHub-Integration, Managed Runtime, Environment Variables und Healthchecks ohne Containerpflicht.

**Auswirkungen:** `render.yaml` liegt im Repo. Deployments laufen ueber GitHub.

**Reversibilitaet:** Mittel. FastAPI und uv bleiben portabel, aber Deploy-Konfiguration muss angepasst werden.

## ADR-003: Google Drive ist nur kuratierte Sicherung

**Datum:** YYYY-MM-DD

**Entscheidung:** Google Drive speichert Doku, Exports und Snapshots, aber keinen aktiven Code-Sync.

**Kontext:** Drive-Sync kann Git-Repositories beschaedigen oder Secrets versehentlich verbreiten.

**Alternativen:** Vollstaendiger Repo-Sync ueber Drive, manuelle lokale Backups.

**Begruendung:** Kuratierte Snapshots sind klarer, sicherer und leichter zu auditieren.

**Auswirkungen:** Snapshots werden als ZIP erstellt und vor Upload manuell geprueft.

**Reversibilitaet:** Hoch. Backup-Regeln koennen projektweise angepasst werden.

## ADR-004: Notion ist Projektjournal und Entscheidungslog

**Datum:** YYYY-MM-DD

**Entscheidung:** Notion dokumentiert Fortschritt, Entscheidungen, Risiken und naechste Schritte.

**Kontext:** Projekttracking soll getrennt vom Code, aber mit Links zu GitHub, Render und Drive erfolgen.

**Alternativen:** GitHub Issues only, lokale Markdown-Notizen, Google Docs.

**Begruendung:** Notion ist gut fuer laufende Projektkommunikation und strukturierte Logs.

**Auswirkungen:** Keine Secrets in Notion. Technische Details mit Code-Bezug bleiben im Repository.

**Reversibilitaet:** Hoch. Notion-Seiten koennen exportiert und in Markdown ueberfuehrt werden.

## ADR-005: Shadow Neo ist Entwicklungsmaschine, kein Server

**Datum:** YYYY-MM-DD

**Entscheidung:** Shadow Neo wird fuer Entwicklung genutzt, nicht fuer dauerhaftes Hosting.

**Kontext:** Shadow ist ein Cloud-PC, aber kein stabiler Produktionsserver.

**Alternativen:** Shadow dauerhaft laufen lassen, eigener Buildserver, VM.

**Begruendung:** Produktionsbetrieb braucht kontrollierte Deployments, Logs, Healthchecks und Secrets-Management.

**Auswirkungen:** Hosting, Healthchecks und produktive Env Vars liegen bei Render.

**Reversibilitaet:** Niedrig. Diese Regel ist eine Betriebs- und Sicherheitsgrenze.

## ADR-006: uv ist Python-Projektmanager

**Datum:** YYYY-MM-DD

**Entscheidung:** Python-Abhaengigkeiten und lokale Runs werden mit uv verwaltet.

**Kontext:** Das Projekt muss schnell, reproduzierbar und auf Windows/macOS/Render lauffaehig sein.

**Alternativen:** pip + venv, Poetry, Pipenv, Conda.

**Begruendung:** uv ist schnell, modern und gut fuer native Python-Projekte geeignet.

**Auswirkungen:** Setup, Tests und Render Build verwenden uv.

**Reversibilitaet:** Mittel. Ein Wechsel zu pip/venv waere moeglich, aber Scripts und Doku muessten angepasst werden.

## ADR-007: FastAPI ist Backend-Default

**Datum:** YYYY-MM-DD

**Entscheidung:** Das Minimaltemplate startet mit FastAPI.

**Kontext:** AI-/Web-App-Projekte brauchen haeufig HTTP APIs, Healthchecks und spaetere Integrationen.

**Alternativen:** Flask, Django, Starlette only.

**Begruendung:** FastAPI ist leichtgewichtig, typisiert und passt gut zu uvicorn und Render.

**Auswirkungen:** App-Entry-Point ist `app.main:app`.

**Reversibilitaet:** Mittel. Ein Frameworkwechsel ist moeglich, sobald die API-Oberflaeche klein ist.

## ADR-008: Docker, WSL2 und Dev Containers sind ausgeschlossen

**Datum:** YYYY-MM-DD

**Entscheidung:** Das Template nutzt keine Docker-, WSL2-, Hyper-V-, Dev-Container- oder Codespaces-Abhaengigkeiten.

**Kontext:** Der Workflow soll Windows-nativ und macOS-kompatibel bleiben.

**Alternativen:** Docker Compose, Dev Containers, WSL2-first Setup, Codespaces.

**Begruendung:** Die Zielumgebung fordert native Entwicklung ohne Virtualisierung oder Container.

**Auswirkungen:** Alle Befehle muessen lokal mit PowerShell, macOS Terminal und Render Python Runtime funktionieren.

**Reversibilitaet:** Niedrig. Spaetere Architektur darf nicht zwingend Docker benoetigen.
