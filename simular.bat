@echo off
REM Simula a geracao das cargas (titulos e saldos bancarios). Uso: simular.bat [AAAA-MM-DD]
cd /d %~dp0
if exist .venv\Scripts\activate.bat call .venv\Scripts\activate.bat
if "%~1"=="" (python -m banco.simular) else (python -m banco.simular --corte %1)
pause
