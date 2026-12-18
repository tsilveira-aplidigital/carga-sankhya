@echo off
REM Carrega as exportacoes do Sankhya (dados\sankhya) no PostgreSQL e atualiza os de-paras.
cd /d %~dp0
if exist .venv\Scripts\activate.bat call .venv\Scripts\activate.bat
python -m banco.carregar_sankhya dados\sankhya
pause
