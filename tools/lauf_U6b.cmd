@echo off
rem Sylt 2, Lauf U6b (U6 Sand): atmos mit Regen und Flugsand (physics.aeolian) im Nachlauf ueber Xaver, Oktober und den
rem Sommerabend, abgelegt in die Archive (atmos_G3, luft_G3s, aeolian_G3). Ohne Bau. Ausgaben: docs\status\Status_U6b_*.txt.
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0.."
if not exist tools\klassen mkdir tools\klassen
set "P=C:\Users\Dan40810\Documents\NetBeansProjects"
set "SY=%CD%"
set "HH=%P%\HalligHooge"
set "ST=%SY%\docs\status"
set "ANT=ant"
where ant >nul 2>nul || set "ANT=C:\Program Files\Apache NetBeans\extide\ant\bin\ant.bat"
set "PS=powershell -NoProfile -ExecutionPolicy Bypass -File"
set "U=-Dstdout.encoding=UTF-8 -Dstderr.encoding=UTF-8"
set "CP=lib\Renderer.jar;lib\lwjgl\*"
set "UE=%ST%\Status_U6b_.txt"
set "E=0"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U6b (Sylt 2: physics.kliff, Kliffgeschichte), gestartet %DATE% %TIME%

set "L=%ST%\Status_U6b_1.txt"
>"%L%" echo Status_U6b_1
set "N=1 javac U6Flugsand"
set "C=javac --release 21 -encoding UTF-8 -nowarn -cp "lib\Renderer.jar;lib\lwjgl\*" -d tools\klassen tools\U6Flugsand.java"
call :lauf
if not "%E%"=="0" goto :abbruch
set "L=%ST%\Status_U6b_xaver.txt"
set "N=2 Flugsand Xaver"
set "C=java %U% -Xmx16g -cp "tools\klassen;lib\Renderer.jar;lib\lwjgl\*" U6Flugsand --gebiet daten\gebiet --archive daten\_u4\archiv_xaver"
call :lauf
set "L=%ST%\Status_U6b_oktober.txt"
set "N=3 Flugsand Oktober"
set "C=java %U% -Xmx16g -cp "tools\klassen;lib\Renderer.jar;lib\lwjgl\*" U6Flugsand --gebiet daten\gebiet --archive daten\_u4\archiv_oktober"
call :lauf
set "L=%ST%\Status_U6b_sommer.txt"
set "N=4 Flugsand Sommerabend"
set "C=java %U% -Xmx16g -cp "tools\klassen;lib\Renderer.jar;lib\lwjgl\*" U6Flugsand --gebiet daten\gebiet --archive daten\_u4\archiv_sommer"
call :lauf

>>"%UE%" echo --- Ergebnisse
for %%F in ("%ST%\Status_U6b_xaver.txt" "%ST%\Status_U6b_oktober.txt" "%ST%\Status_U6b_sommer.txt") do (
  >>"%UE%" echo [%%~nF]
  findstr /C:"U6 " /C:"ok " /C:"FEHLT" /C:"info" /C:"Fertig" /C:"Alles" /C:"Exception" /C:"Kliff:" /C:"fstein 4" "%%F" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo Lauf U6b fertig.
timeout /t 20 >nul
goto :eof

:bild
call :stopp || exit /b 1
set "N=3 App %2, %1"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario %2 -Ansicht abbruch -Sekunden %3 -Aufnahme %4 -Bild "%ST%\U6b_%1.png" -Log "%ST%\Status_U6b_bild_%1.txt" -Weitere "--szenen src\szenen\Sylt_echt.szenen""
call :lauf
goto :eof

:stopp
if exist "%~dp0STOPP.txt" (>>"%UE%" echo Angehalten: STOPP.txt & exit /b 1)
exit /b 0

:abbruch
>>"%UE%" echo.
>>"%UE%" echo ABBRUCH %DATE% %TIME% (Exit %E%)
echo ABBRUCH - siehe %UE%
timeout /t 30 >nul
goto :eof

:lauf
echo [%DATE% %TIME%] Start  %N%
>>"%UE%" echo [%DATE% %TIME%] Start  %N%
>>"%L%" echo.
>>"%L%" echo ^>%C%
%C% >>"%L%" 2>&1
set "E=%ERRORLEVEL%"
echo [%DATE% %TIME%] Ende   %N%  - Exit %E%
>>"%UE%" echo [%DATE% %TIME%] Ende   %N%  - Exit %E%
goto :eof
