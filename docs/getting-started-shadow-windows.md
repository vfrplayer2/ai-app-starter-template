# Getting Started: Shadow Windows

Dieses Projekt ist fuer native Entwicklung auf Shadow Neo mit Windows 11 gedacht. Es benoetigt kein WSL2, kein Docker, keine Dev Containers und kein WinGet.

## Voraussetzungen

- PowerShell
- Git
- Python 3.11 oder neuer
- uv
- Optional: Scoop als Paketmanager

## Installation mit Scoop

Wenn Scoop bereits installiert ist:

```powershell
scoop install git
scoop install python
scoop install uv
```

Wenn Scoop fehlt, installiere Scoop nach der offiziellen Anleitung oder nutze manuelle Installer fuer Git, Python und uv.

## Projekt pruefen

```powershell
.\scripts\setup-shadow.ps1
```

Das Skript prueft:

- Scoop
- Git
- Python
- uv
- Projektabhaengigkeiten via `uv sync`
- Verbotene Container-/Virtualisierungsdateien im Projekt

Es fuehrt keine riskanten Systemaenderungen aus.

## Lokaler Start

```powershell
uv sync
.\scripts\run-local.ps1
```

Oder direkt:

```powershell
uv run uvicorn app.main:app --reload
```

## Tests

```powershell
uv run pytest
```

## Shadow-Regeln

- Shadow ist die Hauptentwicklungsmaschine.
- Shadow ist kein dauerhafter Server.
- Langfristiges Hosting erfolgt auf Render.
- Code wird ueber GitHub synchronisiert.
- Doku und Snapshots werden kuratiert nach Google Drive exportiert.
