@echo off
rem Abre o ISS ModKit no navegador. Requer Python 3.11+: usa o do pacote de ferramentas
rem que o instalador baixou (o caminho fica em ..\modkit_data\python.txt), senao o do sistema.
chcp 65001 >nul
cd /d "%~dp0"
set "PY="
if exist "..\modkit_data\python.txt" set /p PY=<"..\modkit_data\python.txt"
if defined PY if exist "%PY%" goto pacote
where py >nul 2>nul && (py -3 -m issmodkit %*) || (python -m issmodkit %*)
goto fim
:pacote
"%PY%" -m issmodkit %*
:fim
if errorlevel 1 pause
