param(
    [string]$Milestone = "manual",
    [string]$OutputDir = "snapshots",
    [string]$ProjectName = (Split-Path -Leaf (Get-Location))
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Convert-To-SafeName {
    param([string]$Value)
    return ($Value -replace '[^A-Za-z0-9._-]', '-')
}

$safeProjectName = Convert-To-SafeName $ProjectName
$safeMilestone = Convert-To-SafeName $Milestone
$date = Get-Date -Format "yyyy-MM-dd"
$snapshotName = "${safeProjectName}_snapshot_${date}_${safeMilestone}.zip"

$root = (Get-Location).ProviderPath.TrimEnd('\', '/')
$outputPath = Join-Path $root $OutputDir
$zipPath = Join-Path $outputPath $snapshotName

New-Item -ItemType Directory -Path $outputPath -Force | Out-Null

$excludedDirs = @(
    ".git",
    ".venv",
    "node_modules",
    "__pycache__",
    ".pytest_cache",
    ".ruff_cache",
    ".mypy_cache",
    ".chroma",
    "lancedb",
    "models",
    "embeddings_cache",
    $OutputDir
)

$excludedDirPatterns = @(
    "pytest-cache-files-*"
)

$excludedFiles = @(
    ".env"
)

$excludedExtensions = @(
    ".sqlite",
    ".sqlite3",
    ".duckdb",
    ".pyc",
    ".log",
    ".zip"
)

function Test-IsExcluded {
    param([string]$RelativePath)

    $parts = $RelativePath -split '[\\/]'

    foreach ($part in $parts) {
        if ($excludedDirs -contains $part) {
            return $true
        }

        foreach ($pattern in $excludedDirPatterns) {
            if ($part -like $pattern) {
                return $true
            }
        }
    }

    $leaf = Split-Path -Leaf $RelativePath
    if ($excludedFiles -contains $leaf) {
        return $true
    }

    $extension = [System.IO.Path]::GetExtension($RelativePath)
    if ($excludedExtensions -contains $extension) {
        return $true
    }

    return $false
}

$tempBase = [System.IO.Path]::GetTempPath().TrimEnd('\', '/')
$tempRoot = Join-Path $tempBase ("ai-app-snapshot-" + [guid]::NewGuid().ToString())

New-Item -ItemType Directory -Path $tempRoot -Force | Out-Null

try {
    $files = Get-ChildItem -Path $root -Recurse -File -Force -ErrorAction SilentlyContinue | Where-Object {
        $relative = $_.FullName.Substring($root.Length).TrimStart('\', '/')
        -not (Test-IsExcluded $relative)
    }

    foreach ($file in $files) {
        $relative = $file.FullName.Substring($root.Length).TrimStart('\', '/')
        $target = Join-Path $tempRoot $relative
        $targetDir = Split-Path -Parent $target
        New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
        Copy-Item -LiteralPath $file.FullName -Destination $target -Force
    }

    if (-not (Get-ChildItem -Path $tempRoot -Recurse -File -Force)) {
        throw "No files available for snapshot after exclusions."
    }

    Compress-Archive -Path (Join-Path $tempRoot "*") -DestinationPath $zipPath -Force
}
finally {
    $resolvedTemp = Resolve-Path -LiteralPath $tempRoot -ErrorAction SilentlyContinue
    if ($resolvedTemp -and $resolvedTemp.Path.StartsWith($tempBase, [System.StringComparison]::OrdinalIgnoreCase)) {
        Remove-Item -LiteralPath $tempRoot -Recurse -Force
    }
}

Write-Host "Snapshot created: $zipPath" -ForegroundColor Green
Write-Host "Manual check required before Google Drive upload:" -ForegroundColor Yellow
Write-Host "- Confirm the ZIP contains no .env, .git, local DB files, model caches, API keys, or personal data."
Write-Host "- Upload only after a meaningful milestone."
