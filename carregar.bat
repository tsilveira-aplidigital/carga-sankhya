@echo off
REM Carrega uma extração da DSF no PostgreSQL. Uso: carregar.bat dados\dsf\20261218
REM Antes, uma vez: copie banco\conexao_exemplo.txt para banco\conexao.env e coloque a senha.
cd /d %~dp0
if exist .venv\Scripts\activate.bat call .venv\Scripts\activate.bat
python -m banco.carregar "%~1"
pause
