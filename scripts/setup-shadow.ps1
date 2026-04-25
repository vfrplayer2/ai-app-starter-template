Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Test-Command {
    param([Parameter(Mandatory = $true)][string]$Name)
    return $null -ne (Get-Command $Name -ErrorAction SilentlyContinue)
}

function Write-Ok {
    param([string]$Message)
    Write-Host "[OK] $Message" -ForegroundColor Green
}

function Write-Warn {
    param([string]$Message)
    Write-Host "[WARN] $Message" -ForegroundColor Yellow
}

function Write-Step {
    param([string]$Message)
    Write-Host "[STEP] $Message" -ForegroundColor Cyan
}

Write-Step "Checking native Shadow Windows setup"
Write-Host "This script does not use WinGet, Docker, WSL2, Hyper-V, Dev Containers, or Codespaces."

if (Test-Command "scoop") {
    Write-Ok "Scoop is available"
}
else {
    Write-Warn "Scoop was not found. Install Scoop manually if you want Scoop-based installs."
}

if (Test-Command "git") {
    $gitVersion = git --version
    Write-Ok "Git is available: $gitVersion"
}
else {
    Write-Warn "Git was not found. Install it with Scoop (`scoop install git`) or the official installer."
}

if (Test-Command "python") {
    $pythonVersion = python --version
    Write-Ok "Python is available: $pythonVersion"
}
else {
    Write-Warn "Python was not found. Install Python 3.11+ with Scoop (`scoop install python`) or python.org."
}

if (Test-Command "uv") {
    $uvVersion = uv --version
    Write-Ok "uv is available: $uvVersion"
}
else {
    Write-Warn "uv was not found. Install it with Scoop (`scoop install uv`) or the official uv installer."
}

$forbiddenProjectFiles = @(
    "Dockerfile",
    "docker-compose.yml",
    "docker-compose.yaml",
    ".devcontainer"
)

foreach ($path in $forbiddenProjectFiles) {
    if (Test-Path -LiteralPath $path) {
        Write-Warn "Forbidden project artifact found: $path"
    }
}

if (Test-Command "uv") {
    Write-Step "Installing project dependencies with uv sync"
    uv sync
    if ($LASTEXITCODE -ne 0) {
        Write-Warn "uv sync failed. Check Python version, network access, and pyproject.toml."
        exit $LASTEXITCODE
    }
    Write-Ok "Project dependencies are ready"
}
else {
    Write-Warn "Skipping dependency installation because uv is missing."
}

Write-Step "Shadow setup check complete"
