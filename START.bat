@echo off
setlocal
cd /d "%~dp0"
where python >nul 2>nul
if %errorlevel%==0 goto PYTHON
where py >nul 2>nul
if %errorlevel%==0 goto PYLAUNCHER
echo.
echo Python is not installed or is not available in PATH.
echo Install Python from https://www.python.org/downloads/windows/
echo IMPORTANT: tick "Add python.exe to PATH" during installation.
pause
exit /b 1
:PYTHON
start "CBSE Study Platform" cmd /k "python -m http.server 5173"
timeout /t 2 /nobreak >nul
start "" "http://127.0.0.1:5173/"
exit /b 0
:PYLAUNCHER
start "CBSE Study Platform" cmd /k "py -m http.server 5173"
timeout /t 2 /nobreak >nul
start "" "http://127.0.0.1:5173/"
exit /b 0
