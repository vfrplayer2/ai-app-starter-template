param(
    [switch]$SnapshotContext
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$hasError = $false

function Write-Ok {
    param([string]$Message)
    Write-Host "[OK] $Message" -ForegroundColor Green
}

function Write-Warn {
    param([string]$Message)
    Write-Host "[WARN] $Message" -ForegroundColor Yellow
}

function Write-Fail {
    param([string]$Message)
    $script:hasError = $true
    Write-Host "[FAIL] $Message" -ForegroundColor Red
}

function Test-GitTracked {
    param([string]$Path)

    if (-not (Test-Path -LiteralPath ".git")) {
        return $false
    }

    git ls-files --error-unmatch $Path *> $null
    return $LASTEXITCODE -eq 0
}

Write-Host "Validating project template hygiene..."

if (Test-Path -LiteralPath ".env") {
    if (Test-GitTracked ".env") {
        Write-Fail ".env exists and appears to be tracked by Git. Remove it from Git history and rotate secrets."
    }
    else {
        Write-Ok ".env exists locally and is not tracked"
    }
}
else {
    Write-Warn ".env does not exist. Create it locally from .env.example when secrets/config are needed."
}

$requiredFiles = @(
    ".env.example",
    "render.yaml",
    "README.md",
    "docs/google-drive-backup.md",
    "docs/notion-project-tracking.md"
)

foreach ($file in $requiredFiles) {
    if (Test-Path -LiteralPath $file) {
        Write-Ok "Required file exists: $file"
    }
    else {
        Write-Fail "Required file missing: $file"
    }
}

$localOnlyPaths = @(
    "node_modules",
    ".venv",
    ".uv-cache",
    ".uv-python"
)

foreach ($path in $localOnlyPaths) {
    if (Test-Path -LiteralPath $path) {
        Write-Warn "Local-only directory exists and must not be committed or included in snapshots: $path"
    }
}

$localOnlyPatterns = @(
    "pytest-cache-files-*"
)

foreach ($pattern in $localOnlyPatterns) {
    $matches = Get-ChildItem -Force -Directory -Filter $pattern -ErrorAction SilentlyContinue
    foreach ($match in $matches) {
        Write-Warn "Local-only temp directory exists and must not be committed or included in snapshots: $($match.Name)"
    }
}

$forbiddenPaths = @(
    "Dockerfile",
    "docker-compose.yml",
    "docker-compose.yaml",
    ".devcontainer"
)

foreach ($path in $forbiddenPaths) {
    if (Test-Path -LiteralPath $path) {
        Write-Fail "Forbidden project artifact found: $path"
    }
    else {
        Write-Ok "Forbidden artifact absent: $path"
    }
}

if ($SnapshotContext) {
    if (Test-Path -LiteralPath ".git") {
        Write-Fail ".git must not be included in snapshot contexts"
    }
    else {
        Write-Ok ".git absent in snapshot context"
    }
}
else {
    Write-Warn "Snapshot .git check skipped. Re-run with -SnapshotContext when validating exported snapshot content."
}

if ($hasError) {
    Write-Host "Project validation finished with issues." -ForegroundColor Red
    exit 1
}

Write-Host "Project validation finished." -ForegroundColor Green
