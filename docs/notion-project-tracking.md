# Notion Project Tracking Template

Kopiere diese Vorlage in eine neue Notion-Projektseite. Keine Secrets in Notion speichern.

## Projektuebersicht

**Projektname:** `<project-name>`

**Kurzbeschreibung:** `<one paragraph>`

**Ziel:** `<business or product outcome>`

**MVP-Scope:**

- `<must-have 1>`
- `<must-have 2>`
- `<must-have 3>`

**Nicht im Scope:**

- `<out-of-scope 1>`
- `<out-of-scope 2>`

## Links

**GitHub Repo:** `<repo-url>`

**Render Deployment:** `<render-url>`

**Google Drive Projektordner:** `/AI-Projects/<project-name>/`

**Lokale Startanleitung:** `README.md`

## Fortschrittslog

| Datum | Status | Notiz | Naechster Schritt |
| --- | --- | --- | --- |
| YYYY-MM-DD | Started | Template initialisiert | MVP-Scope bestaetigen |

## Entscheidungslog

| Datum | Entscheidung | Kontext | Auswirkung |
| --- | --- | --- | --- |
| YYYY-MM-DD | GitHub ist Source of Truth | Code muss versioniert und reviewbar sein | Google Drive nur fuer kuratierte Artefakte |

## Naechste Schritte

- [ ] Projektziel finalisieren
- [ ] MVP-Endpunkte definieren
- [ ] `.env.example` pruefen
- [ ] Render Service verbinden
- [ ] Ersten Meilenstein-Snapshot planen

## Risiken und offene Punkte

| Risiko / Frage | Auswirkung | Naechste Aktion | Owner |
| --- | --- | --- | --- |
| `<risk>` | `<impact>` | `<action>` | `<name>` |

## Deployment- und Betriebsnotizen

**Render Service:** `<service-name>`

**Branch:** `main`

**Healthcheck:** `/health`

**Build Command:** `pip install uv && uv sync --no-dev`

**Start Command:** `uv run uvicorn app.main:app --host 0.0.0.0 --port $PORT`

**Environment Variables:** Nur Namen dokumentieren, keine Werte.

- `APP_NAME`
- `APP_ENV`
- `LOG_LEVEL`
- `ALLOWED_ORIGINS`
- `OPENAI_API_KEY` optional
- `ANTHROPIC_API_KEY` optional
- `DATABASE_URL` optional

## Google Drive Ablage

```text
/AI-Projects/<project-name>/
  /00-Briefing/
  /01-Architecture/
  /02-Prompts/
  /03-Exports/
  /04-Snapshots/
  /05-Deployment-Notes/
  /06-Notion-Exports/
  /99-Archive/
```

## Keine Secrets

In Notion niemals speichern:

- API Keys
- Tokens
- private Keys
- `.env` Inhalte
- personenbezogene Daten ohne Freigabe
- produktive Datenbank-URLs
