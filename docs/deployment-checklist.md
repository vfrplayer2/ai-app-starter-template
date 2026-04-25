# Deployment Checklist

## Vor dem Deployment

- [ ] Tests laufen lokal: `uv run pytest`
- [ ] App startet lokal: `uv run uvicorn app.main:app --reload`
- [ ] `/health` antwortet mit `status: ok`
- [ ] `.env.example` ist aktuell
- [ ] Keine echten Secrets im Repository
- [ ] `render.yaml` ist vorhanden
- [ ] README und relevante Doku sind aktuell
- [ ] Pull Request ist reviewed

## Render Setup

- [ ] GitHub Repository ist verbunden
- [ ] Render Service nutzt `render.yaml`
- [ ] Build Command ist korrekt
- [ ] Start Command nutzt `$PORT`
- [ ] Environment Variables sind in Render gesetzt
- [ ] Healthcheck Path ist `/health`
- [ ] Deployment ist erfolgreich

## Nach dem Deployment

- [ ] Live URL oeffnet die Root Route
- [ ] Live `/health` funktioniert
- [ ] Render Logs enthalten keine Secrets
- [ ] Notion Fortschrittslog aktualisiert
- [ ] Deployment-Notiz in Google Drive abgelegt, falls sinnvoll
- [ ] Snapshot erstellt, falls Meilenstein erreicht wurde
