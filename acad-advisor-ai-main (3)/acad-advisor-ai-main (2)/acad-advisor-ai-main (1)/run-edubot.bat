@echo off
echo ========================================================
echo          🚀 Starting EduBot AI Assistant 🚀
echo ========================================================
echo.

if exist "%~dp0backend" (
    set "BACKEND_DIR=%~dp0backend"
    set "FRONTEND_DIR=%~dp0acad-advisor-ai-main"
) else (
    set "BACKEND_DIR=%~dp0acad-advisor-ai-main (2)\acad-advisor-ai-main (1)\backend"
    set "FRONTEND_DIR=%~dp0acad-advisor-ai-main (2)\acad-advisor-ai-main (1)\acad-advisor-ai-main"
)

start "EduBot Backend Server" cmd /k "cd /d "%BACKEND_DIR%" && node server.js"
start "EduBot Frontend App" cmd /k "cd /d "%FRONTEND_DIR%" && npm run dev"

echo ✅ Backend and Frontend launching...
echo 🌐 Open browser at: http://localhost:5173 or http://localhost:8081
echo ========================================================
