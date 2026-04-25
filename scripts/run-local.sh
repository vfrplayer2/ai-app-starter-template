#!/usr/bin/env bash
set -euo pipefail

PORT="${PORT:-8000}"

printf 'Starting local app on http://127.0.0.1:%s\n' "$PORT"
uv run uvicorn app.main:app --reload --host 127.0.0.1 --port "$PORT"
