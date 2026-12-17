@echo off
REM Instala o ambiente do transformador (rodar uma vez). Requer Python 3.12 instalado (python.org).
cd /d %~dp0
py -3 -m venv .venv
call .venv\Scripts\activate.bat
python -m pip install --upgrade pip
pip install -r requirements.txt
echo.
echo Ambiente pronto. Use rodar.bat para executar.
pause
