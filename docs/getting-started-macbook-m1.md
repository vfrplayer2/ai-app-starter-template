# Getting Started: MacBook Air M1

Dieses Projekt ist portabel fuer macOS Apple Silicon. Das MacBook ist fuer Review, mobile Weiterentwicklung und Pull Requests gedacht.

## Voraussetzungen

- Git
- Python 3.11 oder neuer
- uv
- Terminal unter macOS

## Umgebung pruefen

```bash
./scripts/setup-mac.sh
```

Das Skript prueft Git, Python, uv und Apple-Silicon-Kompatibilitaet. Es erzeugt keine Secrets und verwendet keine Docker-Abhaengigkeit.

## Repository klonen

```bash
git clone <github-repo-url>
cd <project-name>
uv sync
```

## Lokaler Start

```bash
./scripts/run-local.sh
```

Oder direkt:

```bash
uv run uvicorn app.main:app --reload
```

## Tests

```bash
uv run pytest
```

## Hinweise

- Nutze GitHub als Source of Truth.
- Halte `.env` lokal und ungetrackt.
- Pruefe Pull Requests auf Dokumentation, Tests und Secrets.
- Nutze Render fuer dauerhaftes Hosting.
