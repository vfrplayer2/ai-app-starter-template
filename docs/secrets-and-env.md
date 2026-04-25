# Secrets and Environment Variables

Dieses Projekt nutzt Umgebungsvariablen fuer Konfiguration. Echte Secrets duerfen nicht im Repository gespeichert werden.

## Dateien

`.env.example` wird committed und enthaelt nur sichere Platzhalter.

`.env` bleibt lokal, wird nicht committed und ist in `.gitignore` eingetragen.

Render Environment Variables speichern produktive Werte.

## Unterstuetzte Variablen

| Variable | Pflicht | Beispiel | Beschreibung |
| --- | --- | --- | --- |
| `APP_NAME` | Nein | `AI App Starter` | Anzeigename der App |
| `APP_ENV` | Nein | `local` | Umgebung, z. B. `local`, `staging`, `production` |
| `LOG_LEVEL` | Nein | `INFO` | Log-Level, z. B. `DEBUG`, `INFO`, `WARNING`, `ERROR` |
| `ALLOWED_ORIGINS` | Nein | `https://example.com,https://app.example.com` | Kommagetrennte CORS-Origin-Liste |
| `OPENAI_API_KEY` | Optional | `replace_me_optional` | Optionaler Platzhalter fuer spaetere OpenAI-Nutzung |
| `ANTHROPIC_API_KEY` | Optional | `replace_me_optional` | Optionaler Platzhalter fuer spaetere Anthropic-Nutzung |
| `DATABASE_URL` | Optional | `replace_me_optional` | Optionaler Platzhalter fuer spaetere Datenbank |

## Lokale `.env` erstellen

```powershell
Copy-Item .env.example .env
```

Oder macOS:

```bash
cp .env.example .env
```

Danach nur lokale Werte eintragen. Keine echten Werte in `.env.example`.

## Render

In Render:

1. Service oeffnen.
2. `Environment` oeffnen.
3. Variablen als Key/Value setzen.
4. Deploy neu starten, falls notwendig.

## Sicherheitsregeln

- Keine echten Secrets in Git.
- Keine Secrets in Pull Requests.
- Keine `.env` Dateien in Google Drive hochladen.
- Keine Secrets in Notion dokumentieren.
- Keine produktiven API Keys fuer lokale Tests verwenden, wenn Test Keys reichen.
- Bei versehentlichem Commit: Secret sofort rotieren und Git-Historie bereinigen.

## Optional: spaetere Datenquellen

Das Minimaltemplate erzwingt keine Datenbank. Bei Bedarf:

- SQLite lokal fuer einfache Persistenz
- DuckDB lokal fuer Analyse
- Chroma `PersistentClient` fuer lokale Vektor-Prototypen
- LanceDB fuer lokale Vektor-Indizes
- Render PostgreSQL fuer produktive relationale Daten

Auch lokale Datenbanken duerfen keine ungeprueften personenbezogenen Daten oder Secrets enthalten.
