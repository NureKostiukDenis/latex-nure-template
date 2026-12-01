$ErrorActionPreference = "Stop"

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "winget не знайдено. Встановіть MiKTeX вручну з https://miktex.org/download" -ForegroundColor Red
    exit 1
}

Write-Host "Встановлення MiKTeX та Strawberry Perl через winget..." -ForegroundColor Cyan
winget install --id MiKTeX.MiKTeX -e --accept-source-agreements --accept-package-agreements
winget install --id StrawberryPerl.StrawberryPerl -e --accept-source-agreements --accept-package-agreements

Write-Host "Готово! Перезапустіть термінал або VS Code, щоб оновити PATH." -ForegroundColor Green
