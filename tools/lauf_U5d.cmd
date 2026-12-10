@echo off
rem Sylt 2, Lauf U5d (U5b-2): Einbrueche der Bildrate und die zu ruhige Sturmsee - messen, nicht raten.
rem Baut den Renderer mit dem Bildprotokoll (lauf.Buehne, lauf.Flaechenwart; ohne die Schalter aendert sich nichts) und macht
rem vier Proben im Oktober-Archiv: Echtzeit (Sylt_echt.szenen) Am Kliff und Kliffkante, Am Kliff ohne die Tiefenbegrenzung des
rem Netzes, und Zeitraffer 30 (Sylt_probe.szenen) Am Kliff. Ausgaben: docs\status\Status_U5d_*.txt, U5d_*.png. Rund 12 min.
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
set "UE=%ST%\Status_U5d_.txt"
set "E=0"
set "PROT=-Dlauf.bildprotokoll=70 -Dseegang.protokoll=an"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U5d (Sylt 2: Bildprotokoll, Sturmsee), gestartet %DATE% %TIME%

set "L=%ST%\Status_U5d_0.txt"
>"%L%" echo Status_U5d_0
set "N=0a Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf
set "N=0b HalligHooge schliessen"
set "C=%PS% "%HH%\tools\app_schliessen.ps1""
call :lauf

call :stopp || goto :abbruch
set "L=%ST%\Status_U5d_1.txt"
>"%L%" echo Status_U5d_1
set "N=1a bauen.cmd (Renderer, Steuerhaus, HalligHooge, Abbild)"
set "C=call "%HH%\tools\bauen.cmd" "%P%""
call :lauf
if not "%E%"=="0" goto :abbruch
cd /d "%SY%"
set "N=1b ant jars und ant jar (Sylt)"
set "C=call "%ANT%" -f build.xml jars jar"
call :lauf
if not "%E%"=="0" goto :abbruch
for %%F in ("%SY%\lib\Renderer.jar") do >>"%UE%" echo lib\Renderer.jar: %%~zF Bytes  %%~tF

set "L=%ST%\Status_U5d_2.txt"
>"%L%" echo Status_U5d_2
set "JAVA_TOOL_OPTIONS=%PROT%"
call :bild echt_am_kliff am_kliff Sylt_echt.szenen 100 90
call :bild echt_kliffkante kliffkante Sylt_echt.szenen 100 90
set "JAVA_TOOL_OPTIONS=%PROT% -Dlauf.tiefenetz=aus"
call :bild echt_am_kliff_ohne_tiefe am_kliff Sylt_echt.szenen 100 90
set "JAVA_TOOL_OPTIONS=%PROT%"
call :bild raffer30_am_kliff am_kliff Sylt_probe.szenen 150 140
set "JAVA_TOOL_OPTIONS="

>>"%UE%" echo --- Bilder/s
for %%F in ("%ST%\Status_U5d_bild_*.txt") do (
  >>"%UE%" echo [%%~nF]
  findstr /C:"fstein 4" /C:"Fehler" "%%F" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo Lauf U5d fertig. Zusammenfassung: %UE%
timeout /t 20 >nul
goto :eof

:bild
call :stopp || exit /b 1
set "N=2 App oktober, %1"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario oktober -Ansicht %2 -Sekunden %4 -Aufnahme %5 -Bild "%ST%\U5d_%1.png" -Log "%ST%\Status_U5d_bild_%1.txt" -Weitere "--szenen src\szenen\%3""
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
