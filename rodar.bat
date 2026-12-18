@echo off
REM Uso: rodar.bat PASTA_DSF PASTA_SAIDA DATA_CORTE [PASTA_SANKHYA]
REM Ex.: rodar.bat C:\carga\dsf\20261218 C:\carga\saida\20261218 2026-12-18 C:\carga\sankhya
cd /d %~dp0
if exist .venv\Scripts\activate.bat call .venv\Scripts\activate.bat
if "%~4"=="" (
  python -m transformador --entrada "%~1" --saida "%~2" --corte %3
) else (
  python -m transformador --entrada "%~1" --saida "%~2" --corte %3 --sankhya "%~4"
)
pause
