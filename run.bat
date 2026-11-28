@echo off
rem Starts Durrty OPTCG Coach from this folder.
rem Builds the exe first if it's missing or if any source file changed since the last build.
setlocal
cd /d "%~dp0"
set "EXE=Durrty OPTCG Coach.exe"
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$exe = Get-Item -LiteralPath '%EXE%' -ErrorAction SilentlyContinue;" ^
  "if (-not $exe) { exit 1 };" ^
  "$changed = Get-ChildItem -LiteralPath 'src' -Recurse -File | Where-Object { $_.FullName -notmatch '\\(bin|obj)\\' -and $_.LastWriteTime -gt $exe.LastWriteTime } | Select-Object -First 1;" ^
  "if ($changed) { exit 1 } else { exit 0 }"
if errorlevel 1 (
  call build.bat nostart
  if errorlevel 1 exit /b 1
)
start "" "%EXE%"
