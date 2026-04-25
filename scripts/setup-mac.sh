#!/usr/bin/env bash
set -euo pipefail

command_exists() {
  command -v "$1" >/dev/null 2>&1
}

ok() {
  printf '[OK] %s\n' "$1"
}

warn() {
  printf '[WARN] %s\n' "$1"
}

step() {
  printf '[STEP] %s\n' "$1"
}

step "Checking native macOS setup"
printf 'This script does not use Docker, Dev Containers, Codespaces, or generated secrets.\n'

if [[ "$(uname -s)" != "Darwin" ]]; then
  warn "This script is intended for macOS."
fi

if [[ "$(uname -m)" == "arm64" ]]; then
  ok "Apple Silicon architecture detected: arm64"
else
  warn "This machine is not reporting arm64. The project should still work, but M1 review was expected."
fi

if command_exists git; then
  ok "Git is available: $(git --version)"
else
  warn "Git was not found. Install Git before continuing."
fi

if command_exists python3; then
  ok "Python is available: $(python3 --version)"
elif command_exists python; then
  ok "Python is available: $(python --version)"
else
  warn "Python was not found. Install Python 3.11 or newer."
fi

if command_exists uv; then
  ok "uv is available: $(uv --version)"
else
  warn "uv was not found. Install uv before running project commands."
fi

for path in Dockerfile docker-compose.yml docker-compose.yaml .devcontainer; do
  if [[ -e "$path" ]]; then
    warn "Forbidden project artifact found: $path"
  fi
done

if command_exists uv; then
  step "Installing project dependencies with uv sync"
  uv sync
  ok "Project dependencies are ready"
else
  warn "Skipping dependency installation because uv is missing."
fi

step "macOS setup check complete"
