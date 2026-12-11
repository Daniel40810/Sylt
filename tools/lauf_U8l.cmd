@echo off
rem Sylt 2, Lauf U8l (U8c): nur Bilder, ohne Bau. Abbruch 238 (Xaver, 12:05 UTC) von West, viermal kurz nach dem Abbruch.
rem Ausgaben: docs\status\Status_U8l_*.txt, U8l_*.png. Rund 6 min.
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0.."
set "P=C:\Users\Dan40810\Documents\NetBeansProjects"
set "SY=%CD%"
set "HH=%P%\HalligHooge"
set "ST=%SY%\docs\status"
set "ANT=ant"
where ant >nul 2>nul || set "ANT=C:\Program Files\Apache NetBeans\extide\ant\bin\ant.bat"
set "PS=powershell -NoProfile -ExecutionPolicy Bypass -File"
set "U=-Dstdout.encoding=UTF-8 -Dstderr.encoding=UTF-8"
set "CP=lib\Renderer.jar;lib\lwjgl\*"
set "UE=%ST%\Status_U8l_.txt"
set "E=0"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U8l (Sylt 2: physics.kliff, Kliffgeschichte), gestartet %DATE% %TIME%

set "L=%ST%\Status_U8l_0.txt"
>"%L%" echo Status_U8l_0
set "N=0a Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf
set "N=0b HalligHooge schliessen"
set "C=%PS% "%HH%\tools\app_schliessen.ps1""
call :lauf

set "L=%ST%\Status_U8l_2.txt"
>"%L%" echo Status_U8l_2
call :bild ost30 xaver_fall 45 30 abbruch_ost
call :bild ost31 xaver_fall 45 31 abbruch_ost
call :bild ost32 xaver_fall 45 32 abbruch_ost
call :bild ost34 xaver_fall 45 34 abbruch_ost

>>"%UE%" echo --- Ergebnisse
for %%F in ("%ST%\Status_U8l_bild_*.txt") do (
  >>"%UE%" echo [%%~nF]
  findstr /C:"ok " /C:"FEHLT" /C:"info" /C:"Fertig" /C:"Alles" /C:"Exception" /C:"Kliff:" /C:"fstein 4" "%%F" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo Lauf U8l fertig.
timeout /t 20 >nul
goto :eof

:bild
call :stopp || exit /b 1
set "N=3 App %2, %1"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario %2 -Ansicht %5 -Sekunden %3 -Aufnahme %4 -Bild "%ST%\U8l_%1.png" -Log "%ST%\Status_U8l_bild_%1.txt" -Weitere "--szenen src\szenen\Sylt_echt.szenen""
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
