@echo off
rem Sylt 2, Lauf U5g (U5b-2): nach dem Befund aus U5f - NahfeldKarte.close wartet nicht mehr auf das ganze Geraet
rem (vkDeviceWaitIdle hielt den Bau der Flaeche in Echtzeit ueber 100 s an). Bau, dann vier Proben im Oktober-Archiv:
rem Echtzeit von 9 m Hoehe in die Brandung mit und ohne Tiefenbegrenzung des Netzes (Aufnahme nach 110 s), Zeitraffer 30
rem Am Kliff, Echtzeit Kliffkante. Ausgaben: docs\status\Status_U5g_*.txt, U5g_*.png. Rund 14 min.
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
set "UE=%ST%\Status_U5g_.txt"
set "E=0"
set "PROT=-Dlauf.bildprotokoll=70 -Dseegang.protokoll=an"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U5g (Sylt 2: Bau ohne Warten auf das Geraet), gestartet %DATE% %TIME%

set "L=%ST%\Status_U5g_0.txt"
>"%L%" echo Status_U5g_0
set "N=0a Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf
set "N=0b HalligHooge schliessen"
set "C=%PS% "%HH%\tools\app_schliessen.ps1""
call :lauf

call :stopp || goto :abbruch
set "L=%ST%\Status_U5g_1.txt"
>"%L%" echo Status_U5g_1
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

set "L=%ST%\Status_U5g_2.txt"
>"%L%" echo Status_U5g_2
set "JAVA_TOOL_OPTIONS=%PROT%"
call :bild hoch_wie_gebaut brandung_hoch Sylt_echt.szenen 120 110
set "JAVA_TOOL_OPTIONS=%PROT% -Dlauf.tiefenetz=aus"
call :bild hoch_ohne_tiefe brandung_hoch Sylt_echt.szenen 120 110
set "JAVA_TOOL_OPTIONS=%PROT%"
call :bild raffer30_am_kliff am_kliff Sylt_probe.szenen 150 140
call :bild echt_kliffkante kliffkante Sylt_echt.szenen 100 90
set "JAVA_TOOL_OPTIONS="

>>"%UE%" echo --- Bilder/s
for %%F in ("%ST%\Status_U5g_bild_*.txt") do (
  >>"%UE%" echo [%%~nF]
  findstr /C:"fstein 4" /C:"Fehler" "%%F" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo Lauf U5g fertig. Zusammenfassung: %UE%
timeout /t 20 >nul
goto :eof

:bild
call :stopp || exit /b 1
set "N=2 App oktober, %1"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario oktober -Ansicht %2 -Sekunden %4 -Aufnahme %5 -Bild "%ST%\U5g_%1.png" -Log "%ST%\Status_U5g_bild_%1.txt" -Weitere "--szenen src\szenen\%3""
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
