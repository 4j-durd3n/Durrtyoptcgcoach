@echo off
rem Builds "Durrty OPTCG Coach.exe" (one self-contained file) into this folder.
rem   build.bat          build, then start the app
rem   build.bat nostart  build only (used by run.bat)
setlocal
cd /d "%~dp0"
where dotnet >nul 2>nul
if errorlevel 1 (
  echo The .NET 8 SDK wasn't found. It comes with Visual Studio 2022, or get it from https://dotnet.microsoft.com/download
  pause
  exit /b 1
)
tasklist /fi "imagename eq Durrty OPTCG Coach.exe" | find /i "Durrty OPTCG Coach.exe" >nul
if not errorlevel 1 (
  echo Durrty OPTCG Coach is running. Close it first, then build again.
  pause
  exit /b 1
)
echo Building Durrty OPTCG Coach.exe ...
dotnet publish src\DurrtyOPTCGCoach\DurrtyOPTCGCoach.csproj -c Release -p:PublishProfile=FolderProfile -nologo -v:minimal
if errorlevel 1 (
  echo.
  echo Build failed. See the errors above.
  pause
  exit /b 1
)
echo.
echo Built: "%~dp0Durrty OPTCG Coach.exe"
if /i "%~1"=="nostart" exit /b 0
start "" "%~dp0Durrty OPTCG Coach.exe"
