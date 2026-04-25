# Render Deployment

Dieses Template ist fuer Render Web Services vorbereitet. Es nutzt keine Container-Konfiguration und benoetigt kein Docker.

## Setup

1. Repository auf GitHub pushen.
2. In Render `New` -> `Blueprint` oder `Web Service` auswaehlen.
3. GitHub Repository verbinden.
4. `render.yaml` im Repo-Root verwenden.
5. Environment Variables in Render setzen.
6. Deployment starten.

## Blueprint

`render.yaml` definiert:

- Runtime: Python
- Service Type: Web Service
- Build Command mit uv
- Start Command mit uvicorn
- Healthcheck auf `/health`

Build Command:

```bash
pip install uv && uv sync --no-dev
```

Start Command:

```bash
uv run uvicorn app.main:app --host 0.0.0.0 --port $PORT
```

Render setzt `$PORT` automatisch.

## Environment Variables

Mindestens empfohlen:

```text
APP_NAME=<project display name>
APP_ENV=production
LOG_LEVEL=INFO
ALLOWED_ORIGINS=<optional comma-separated origins>
```

Optionale Secrets:

```text
OPENAI_API_KEY=<secret>
ANTHROPIC_API_KEY=<secret>
DATABASE_URL=<secret-or-managed-service-url>
```

Echte Secrets gehoeren nur in Render Environment Variables, niemals in Git.

## Healthcheck

Healthcheck Path:

```text
/health
```

Erwartete Antwort:

```json
{
  "status": "ok"
}
```

## Preview Deployments optional

Fuer Pull Requests koennen spaeter Preview Deployments aktiviert werden. Das ist optional und sollte erst genutzt werden, wenn der Projektworkflow stabil ist.

## Staging und Production optional

Ein einfacher Branching-Ansatz:

- `main` fuer Production
- `develop` oder `staging` fuer Vorabtests

Optional kann ein zweiter Render Service fuer Staging angelegt werden.

## Spaetere Erweiterungen optional

- Render PostgreSQL fuer produktive relationale Daten
- Background Worker fuer asynchrone Jobs
- Cron Jobs fuer geplante Aufgaben
- Separate Staging/Production Services

Diese Erweiterungen sind nicht Teil des Minimalstarts.
