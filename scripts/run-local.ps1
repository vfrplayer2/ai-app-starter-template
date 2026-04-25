Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$port = if ($env:PORT) { $env:PORT } else { "8000" }

Write-Host "Starting local app on http://127.0.0.1:$port"
uv run uvicorn app.main:app --reload --host 127.0.0.1 --port $port
