@echo off
REM Abre el prototipo en http://localhost:8000 (necesario para usar la camara)
cd /d "%~dp0"
where python >nul 2>nul
if errorlevel 1 (
  echo No encontre Python. Instalalo desde https://www.python.org/ ^(marca "Add to PATH"^).
  pause
  exit /b
)
start "" http://localhost:8000
echo Servidor activo en http://localhost:8000  -  cierra esta ventana para detenerlo.
python -m http.server 8000
