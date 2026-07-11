# Scrapling Skill - Global Install Script
# Run this OUTSIDE of Codex (in a regular PowerShell terminal) to install globally
# This copies the skill to ~\.codex\skills\scrapling for cross-conversation access

param(
    [switch]$Force
)

$ErrorActionPreference = "Stop"
$skillSource = "C:\Users\Administrator\Documents\Codex\2026-07-11\new-chat-8\scrapling-skill"
$skillDest = "$env:USERPROFILE\.codex\skills\scrapling"

if (Test-Path $skillDest) {
    if ($Force) {
        Write-Host "Removing existing installation..." -ForegroundColor Yellow
        Remove-Item -Recurse -Force $skillDest
    } else {
        Write-Host "Skill already installed at: $skillDest" -ForegroundColor Yellow
        Write-Host "Use -Force to overwrite." -ForegroundColor Gray
        exit 1
    }
}

Write-Host "Installing Scrapling Skill Globally..." -ForegroundColor Green
Write-Host "  Source: $skillSource" -ForegroundColor Gray
Write-Host "  Dest:   $skillDest" -ForegroundColor Gray

# Copy skill files
$dirs = @("skills", "references", "templates", "scripts")
foreach ($dir in $dirs) {
    $src = Join-Path $skillSource $dir
    $dst = Join-Path $skillDest $dir
    if (Test-Path $src) {
        Copy-Item -Recurse -Force $src $dst
        Write-Host "  Copied: $dir" -ForegroundColor Gray
    }
}

# Copy SKILL.md
Copy-Item -Force (Join-Path $skillSource "skills" "scrapling" "SKILL.md") (Join-Path $skillDest "SKILL.md")
Write-Host "  Copied: SKILL.md" -ForegroundColor Gray

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  Scrapling Skill installed globally!" -ForegroundColor Green
Write-Host "  Location: $skillDest" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "The skill will be available in your NEXT Codex conversation." -ForegroundColor Cyan
Write-Host ""
Write-Host "Note: Python dependencies and browsers are at:" -ForegroundColor Gray
Write-Host "  $skillSource\python_deps" -ForegroundColor Gray
Write-Host "  $skillSource\browsers" -ForegroundColor Gray
