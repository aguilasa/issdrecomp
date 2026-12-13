@echo off
rem ISS Deluxe Recomp installer. Double-click to open it.
rem Choose the original game (.zip, .cue/.bin or the folder with both) and click Install.
set "PS=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
if not exist "%~dp0installer\installer-windows.ps1" goto naoextraido
if not exist "%~dp0setup.ps1" goto naoextraido
if not exist "%PS%" goto sempowershell
start "" "%PS%" -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -File "%~dp0installer\installer-windows.ps1"
exit /b 0

:naoextraido
echo.
echo  [EN] Extract the .zip first: right-click iss-deluxe-recomp.zip, choose
echo       "Extract All...", type C:\Jogos and open Install.bat in C:\Jogos\iss-deluxe.
echo.
echo  [PT] Extraia o .zip primeiro: clique com o botao direito em iss-deluxe-recomp.zip,
echo       escolha "Extrair Tudo...", digite C:\Jogos e abra o Install.bat de C:\Jogos\iss-deluxe.
echo.
echo  [ES] Extrae el .zip primero: clic derecho en iss-deluxe-recomp.zip, elige
echo       "Extraer todo...", escribe C:\Jogos y abre Install.bat en C:\Jogos\iss-deluxe.
echo.
pause
exit /b 1

:sempowershell
echo.
echo  [EN] Windows PowerShell was not found. The game needs Windows 10 or 11.
echo  [PT] O Windows PowerShell nao foi encontrado. O jogo precisa do Windows 10 ou 11.
echo  [ES] No se encontro Windows PowerShell. El juego necesita Windows 10 u 11.
echo.
pause
exit /b 1
