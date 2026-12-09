# run.ps1 - atajos del proyecto (solo descarga)
# Uso:
#   .\run.ps1 auth     # re-autorizar (el token dura 7 dias)
#   .\run.ps1 test     # validar credencial + API (no descarga)
#   .\run.ps1 sync     # bajar datos (sin heart-rate)
#   .\run.ps1 sync --since 2026-10-01   # args extra al script

param(
    [Parameter(Position = 0)][string]$Cmd = "help",
    [Parameter(ValueFromRemainingArguments = $true)][string[]]$Rest
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

function Get-Python {
    if (Get-Command python -ErrorAction SilentlyContinue) { return "python" }
    $known = Join-Path $env:LOCALAPPDATA "Programs\Python\Python312\python.exe"
    if (Test-Path $known) { return $known }
    if (Get-Command py -ErrorAction SilentlyContinue) { return "py" }
    throw "No encontre Python. Instala Python 3.12+ (https://www.python.org/downloads/)."
}

$py = Get-Python

switch ($Cmd.ToLower()) {
    "auth"   { & $py "scripts\authorize_google_health.py" @Rest }
    "test"   { & $py "scripts\check_and_download.py" --test @Rest }
    "sync"   { & $py "scripts\check_and_download.py" @Rest }
    default {
        Write-Host ""
        Write-Host "Google Health - descarga (atajos)" -ForegroundColor Cyan
        Write-Host "  .\run auth     # re-autorizar (token dura 7 dias)"
        Write-Host "  .\run test     # validar credencial + API (no descarga)"
        Write-Host "  .\run sync     # bajar datos (sin heart-rate)"
        Write-Host ""
        Write-Host "  Extra: .\run sync --since 2026-10-01" -ForegroundColor DarkGray
        Write-Host "  heart-rate solo con: --with-heart-rate  o  --only heart-rate" -ForegroundColor DarkGray
        Write-Host ""
    }
}
