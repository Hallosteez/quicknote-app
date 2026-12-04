@echo off
setlocal
cd /d "%~dp0"
set "APP=%~dp0app\index.html"
if not exist "%APP%" (
  echo QuickNote app files are missing. Keep the app folder beside this launcher.
  pause
  exit /b 1
)
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" (
  start "QuickNote" "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" --app="file:///%APP:\=/%" --user-data-dir="%~dp0QuickNote_Data\BrowserProfile"
  exit /b
)
if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" (
  start "QuickNote" "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" --app="file:///%APP:\=/%" --user-data-dir="%~dp0QuickNote_Data\BrowserProfile"
  exit /b
)
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" (
  start "QuickNote" "%ProgramFiles%\Google\Chrome\Application\chrome.exe" --app="file:///%APP:\=/%" --user-data-dir="%~dp0QuickNote_Data\BrowserProfile"
  exit /b
)
echo Microsoft Edge or Google Chrome was not found. Install one and retry.
pause
