# Scrapling Skill - Auto Environment Setup
# Source this in PowerShell: . ".\scripts\activate.ps1"

# Auto-detect skill root (directory where this script resides, up one level)
$SKILL_ROOT = Split-Path -Parent $PSScriptRoot

$env:PYTHONPATH = "$SKILL_ROOT\python_deps"
$env:PLAYWRIGHT_BROWSERS_PATH = "$SKILL_ROOT\browsers"

# Try common Python locations
$PYTHON_EXE = $null
if (Get-Command python -ErrorAction SilentlyContinue) {
    $PYTHON_EXE = (Get-Command python).Source
} elseif (Get-Command python3 -ErrorAction SilentlyContinue) {
    $PYTHON_EXE = (Get-Command python3).Source
}
# Fallback: check Codex bundled Python
if (-not $PYTHON_EXE) {
    $bundled = "$env:LOCALAPPDATA\..\..\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe"
    if (Test-Path $bundled) { $PYTHON_EXE = $bundled }
}

if (-not $PYTHON_EXE) {
    Write-Warning "[Scrapling] Python not found. Install Python or use a persistent venv (see references/env.local.md)."
    return
}

# Helper functions
function Invoke-Scrapling {
    & $PYTHON_EXE -c "from scrapling.cli import main; main()" @args
}
Set-Alias -Name scrapling -Value Invoke-Scrapling

function Invoke-ScraplingPy {
    & $PYTHON_EXE @args
}
Set-Alias -Name scrapling-py -Value Invoke-ScraplingPy

Write-Host "[Scrapling] Environment ready (Python: $PYTHON_EXE)" -ForegroundColor Green
