@echo off
REM Build MSI for Mango CLI (WiX v4+). Requires the `wix` CLI on PATH.
REM 1) Build:  make go-build-release-windows-amd64 VERSION=X.Y.Z
REM 2) Run from repo root:  scripts\build-msi.bat X.Y.Z
REM    Or:  scripts\build-msi.bat X.Y.Z C:\path\to\folder-with-exe
REM The MSI ProductVersion must be numeric. Drop a leading v and any release suffix.

setlocal
cd /d "%~dp0.."

if "%~1"=="" (
  echo Usage: %~nx0 ^<version^> [builddir] 1>&2
  exit /b 1
)

for /f "tokens=1 delims=-+" %%v in ("%~1") do set "MSIVERSION=%%v"
if "%MSIVERSION:~0,1%"=="v" set "MSIVERSION=%MSIVERSION:~1%"

if "%~2"=="" (
  set "BUILDDIR=bin"
) else (
  set "BUILDDIR=%~2"
)

if not exist "%BUILDDIR%\mango-cli_windows_amd64.exe" (
  echo ERROR: %BUILDDIR%\mango-cli_windows_amd64.exe not found. Build the Windows binary first. 1>&2
  exit /b 1
)

if not exist "third_party\wintun\amd64\wintun.dll" (
  echo ERROR: third_party\wintun\amd64\wintun.dll not found. Download Wintun from https://www.wintun.net/ 1>&2
  exit /b 1
)

wix build -arch x64 -d "Version=%MSIVERSION%" -d "BuildDir=%BUILDDIR%" -o "%BUILDDIR%\mango-cli_windows_installer.msi" "mango-cli.wxs"
if errorlevel 1 exit /b %errorlevel%
echo Created "%BUILDDIR%\mango-cli_windows_installer.msi" (version %MSIVERSION%)
