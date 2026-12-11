@echo off
rem Sylt 2, Lauf U8c (U8-0): Treppenkante. Xaver, Kliffkante, kurz vor dem Scheitel; dasselbe Bild mit je einem Teil aus.
rem Ohne Bau. Ausgaben: docs\status\Status_U8c_*.txt, U8c_*.png. Rund 13 min.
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
set "UE=%ST%\Status_U8c_.txt"
set "E=0"
set "PROT=-Dlauf.bildprotokoll=70 -Dseegang.protokoll=an"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U8c (Sylt 2: Treppenkante), gestartet %DATE% %TIME%

set "L=%ST%\Status_U8c_0.txt"
>"%L%" echo Status_U8c_0
set "N=0a Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf
set "N=0b HalligHooge schliessen"
set "C=%PS% "%HH%\tools\app_schliessen.ps1""
call :lauf

set "L=%ST%\Status_U8c_2.txt"
>"%L%" echo Status_U8c_2
set "JAVA_TOOL_OPTIONS="
call :bild kk_normal kliffkante Sylt_echt.szenen 120 110
set "JAVA_TOOL_OPTIONS=-Dwasser.front=aus"
call :bild kk_front_aus kliffkante Sylt_echt.szenen 90 82
set "JAVA_TOOL_OPTIONS=-Dlauf.auflauf=aus"
call :bild kk_auflauf_aus kliffkante Sylt_echt.szenen 90 82
set "JAVA_TOOL_OPTIONS=-Dlauf.ufer=aus"
call :bild kk_ufer_aus kliffkante Sylt_echt.szenen 90 82
set "JAVA_TOOL_OPTIONS=-Dlauf.brandung=aus"
call :bild kk_brandung_aus kliffkante Sylt_echt.szenen 90 82
set "JAVA_TOOL_OPTIONS=-Dlauf.tiefenetz=aus"
call :bild kk_tiefenetz_aus kliffkante Sylt_echt.szenen 90 82
set "JAVA_TOOL_OPTIONS=-Dwasser.mess=1"
call :bild kk_clipmap_aus kliffkante Sylt_echt.szenen 90 82
set "JAVA_TOOL_OPTIONS="

>>"%UE%" echo --- Bilder/s
for %%F in ("%ST%\Status_U8c_bild_*.txt") do (
  >>"%UE%" echo [%%~nF]
  findstr /C:"fstein 4" /C:"Fehler" "%%F" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo Lauf U8c fertig. Zusammenfassung: %UE%
timeout /t 20 >nul
goto :eof

:bild
call :stopp || exit /b 1
set "N=2 App xaver, %1"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario xaver -Ansicht %2 -Sekunden %4 -Aufnahme %5 -Bild "%ST%\U8c_%1.png" -Log "%ST%\Status_U8c_bild_%1.txt" -Weitere "--szenen src\szenen\%3""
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
