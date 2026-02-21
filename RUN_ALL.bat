@echo off
title Web-OS Portfolio Platform
color 0A
echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║         Web-OS Portfolio Platform - Starting...              ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

echo [1/3] Backend serverni ishga tushirish...
start "Backend Server" /min cmd /k "cd backend && python manage.py runserver 8000"

echo [2/3] Frontend serverni ishga tushirish...
start "Frontend Server" /min cmd /k "cd .. && python start_frontend.py"

echo [3/3] Browserlarni ochish...
timeout /t 3 >nul
start http://localhost:8000/admin
start http://localhost:3000

echo.
echo ✅ Barcha serverlar ishga tushirildi!
echo.
echo 📍 Manzillar:
echo    Backend API: http://localhost:8000/api/
echo    Admin Panel: http://localhost:8000/admin
echo    Frontend:   http://localhost:3000
echo.
echo 🔐 Admin login:
echo    Username: admin
echo    Password: admin123
echo.
echo 🎯 Web-OS Portfolio Platform tayyor!
echo    Iltimos, browserlarda ochilgan saytlarni ko'ring.
echo.
echo ⚠️  Serverlarni to'xtatish uchun barcha cmd oynalarini yoping.
echo.
pause
