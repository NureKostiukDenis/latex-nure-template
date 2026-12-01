$ErrorActionPreference = "Stop"

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "winget не знайдено. Видаліть MiKTeX та Strawberry Perl через «Інстальовані програми» у Windows." -ForegroundColor Red
    exit 1
}

Write-Host "Видалення MiKTeX та Strawberry Perl через winget..." -ForegroundColor Cyan
winget uninstall --id MiKTeX.MiKTeX -e
winget uninstall --id StrawberryPerl.StrawberryPerl -e

Write-Host "Готово! Залежності видалено." -ForegroundColor Green
