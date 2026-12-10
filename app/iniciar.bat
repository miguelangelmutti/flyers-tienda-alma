@echo off
cd /d "%~dp0"
echo Abriendo el armador de flyers en http://localhost:8765 ...
echo (Cerra esta ventana para apagarlo)
start "" cmd /c "timeout /t 1 >nul & start http://localhost:8765/"
python -m http.server 8765 --bind 127.0.0.1
