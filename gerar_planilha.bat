@echo off
REM Gera a planilha de revisao dos de-paras em dados\saida\depara
cd /d %~dp0
if exist .venv\Scripts\activate.bat call .venv\Scripts\activate.bat
python -m banco.planilha_depara
pause
