@echo off
color 0B
echo ==================================================
echo        POLYMATH AI - ABSOLUTE PATH STARTER       
echo ==================================================

set "WORKSPACE_ROOT=%~dp0"
set "BACKEND_DIR=%WORKSPACE_ROOT%emergent-project\backend"
set "FRONTEND_DIR=%WORKSPACE_ROOT%emergent-project\frontend"
set "PYTHON_EXE=%WORKSPACE_ROOT%.venv\Scripts\python.exe"

echo.
echo [*] Checking and installing any missing libraries (bcrypt, PyJWT, cryptography)...
"%PYTHON_EXE%" -m pip install bcrypt PyJWT cryptography

echo.
echo [1/2] Starting Frontend Server (Port 3000) in a new window...
cd /d "%FRONTEND_DIR%"
start "Polymath Frontend" cmd /c "npm start"

echo.
echo [2/2] Starting Backend Server (Port 8000)...
cd /d "%BACKEND_DIR%"
"%PYTHON_EXE%" -m uvicorn server:app --reload --port 8000

echo.
echo [ERROR] Backend crashed or stopped! Please check the error above.
pause
