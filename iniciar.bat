@echo off
rem Sirve ClipFlotante en http://localhost:8080 y abre el navegador.
cd /d "%~dp0"
set PORT=8080
start "" http://localhost:%PORT%
echo ClipFlotante en http://localhost:%PORT%  (cierra esta ventana para parar)
where py >nul 2>nul && (py -m http.server %PORT% --bind 127.0.0.1) || (python -m http.server %PORT% --bind 127.0.0.1)
