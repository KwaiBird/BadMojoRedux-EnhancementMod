@echo off
setlocal DisableDelayedExpansion
set "PSModulePath=%SystemRoot%\System32\WindowsPowerShell\v1.0\Modules"
set "BMROOT=%~dp0"
set "log=%~dp0BadMojoMod-uninstall.log"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $name='Uninstall-BadMojoMod.ps1'; $f=Join-Path $env:BMROOT $name; $rows=@(Import-Csv -LiteralPath (Join-Path $env:BMROOT 'Payload/mod-manifest.sha256.csv') | Where-Object { $_.Path -eq $name }); if ($rows.Count -ne 1 -or (Get-FileHash -LiteralPath $f).Hash -ne $rows[0].SHA256) { throw ('Missing or changed script: ' + $name) }; & $f"
set "result=%errorlevel%"
if not "%result%"=="0" (
    echo.
    echo Uninstall stopped. Read the error above and %log%.
    echo.
    pause
    exit /b %result%
)
del /f /q "%~dp0Uninstall-BadMojoMod.ps1"
if exist "%~dp0Uninstall-BadMojoMod.ps1" (
    >> "%log%" echo Could not remove Uninstall-BadMojoMod.ps1.
    echo Could not remove Uninstall-BadMojoMod.ps1. See %log%.
    pause
    exit /b 1
)
>> "%log%" echo Removed Uninstall-BadMojoMod.ps1.
>> "%log%" echo Removing Uninstall.cmd; uninstall log remains here.
echo Uninstall complete. The original launcher and SAVE directory are preserved.
echo Log: %log%
(goto) 2>nul & del /f /q "%~f0"
