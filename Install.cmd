@echo off
setlocal DisableDelayedExpansion
set "PSModulePath=%SystemRoot%\System32\WindowsPowerShell\v1.0\Modules"
set "BMROOT=%~dp0"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $name='Install-BadMojoMod.ps1'; $f=Join-Path $env:BMROOT $name; $rows=@(Import-Csv -LiteralPath (Join-Path $env:BMROOT 'Payload/mod-manifest.sha256.csv') | Where-Object { $_.Path -eq $name }); if ($rows.Count -ne 1 -or (Get-FileHash -LiteralPath $f).Hash -ne $rows[0].SHA256) { throw ('Missing or changed script: ' + $name) }; & $f"
set "result=%errorlevel%"
if not "%result%"=="0" (
    echo.
    echo Installation failed. Read the error above.
)
echo.
pause
exit /b %result%
