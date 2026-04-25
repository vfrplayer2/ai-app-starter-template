# Google Drive Backup

Google Drive ist kein Ersatz fuer GitHub. GitHub bleibt Source of Truth fuer Code, Branches, Pull Requests und Releases.

Google Drive dient nur zur kuratierten Sicherung von Doku, Exports, Prompts, anonymisierten Testdaten und ZIP-Snapshots nach Meilensteinen.

## Grundregeln

- Aktive Repositories werden nicht ueber Google Drive synchronisiert.
- Keine `.git` Ordner in Drive-Snapshots.
- Keine `.env` Dateien in Drive-Snapshots.
- Keine echten Secrets, Tokens oder API Keys in Drive ablegen.
- Keine lokalen virtuellen Umgebungen oder Caches sichern.
- Snapshots nur nach sinnvollen Meilensteinen erstellen.
- Vor jedem Upload manuell pruefen.

## Empfohlene Struktur

```text
/AI-Projects/
  /<project-name>/
    /00-Briefing/
    /01-Architecture/
    /02-Prompts/
    /03-Exports/
    /04-Snapshots/
    /05-Deployment-Notes/
    /06-Notion-Exports/
    /99-Archive/
```

## Erlaubte Inhalte

- Projektbriefings
- Architektur-Notizen
- ADR-Exports
- Prompt-Versionen ohne Secrets
- anonymisierte Testdaten
- Screenshots und Demo-Exports
- Deployment-Notizen ohne Secrets
- Notion-Exports
- ZIP-Snapshots nach Meilensteinen

## Verbotene Inhalte

- `.env`
- API Keys
- OAuth Tokens
- private SSH Keys
- Render Secrets
- personenbezogene Daten ohne klare Freigabe
- komplette aktive Git-Repositories als Sync-Quelle
- `.git` Ordner
- `.venv`
- `node_modules`
- lokale Datenbanken mit sensiblen Daten
- Modellgewichte, wenn Lizenz oder Groesse unklar sind

## Snapshot-Regel

Snapshots werden nur nach klaren Meilensteinen erstellt, zum Beispiel:

- `mvp-start`
- `mvp-demo`
- `pre-render-deploy`
- `production-launch`
- `major-refactor`

PowerShell:

```powershell
.\scripts\create-snapshot.ps1 -Milestone mvp-demo
```

Dateiname:

```text
<project-name>_snapshot_YYYY-MM-DD_<milestone>.zip
```

Vor Upload nach Google Drive:

1. ZIP lokal entpacken oder inspizieren.
2. Pruefen, dass keine `.env`, `.git`, lokalen DBs oder Secrets enthalten sind.
3. Snapshot in `/04-Snapshots/` ablegen.
4. Notion Fortschrittslog aktualisieren.
