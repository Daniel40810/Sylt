@echo off
rem Sylt 2, Lauf U5l (U5b-3): Optik der Sturmsee, Bilder vorher und nachher. Bau (Renderer mit dem Vorschlag hinter dem
rem Schalter -Dwasser.mess=524288, ohne ihn wie bisher), dann im Oktober-Archiv in Echtzeit je Ansicht alt und neu, dazu
rem das tiefere Auge, der Schaum ohne Schaumfeld (Befund) und HalligHooge (Sturmflut mit Seegang, Brandung) alt und neu.
rem Ausgaben: docs\status\Status_U5l_*.txt, U5l_*.png. Rund 30 min. Anhalten: tools\STOPP.txt anlegen.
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
set "UE=%ST%\Status_U5l_.txt"
set "E=0"
set "NEU=524288"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U5l (Sylt 2: Optik der Sturmsee, vorher und nachher), gestartet %DATE% %TIME%

set "L=%ST%\Status_U5l_0.txt"
>"%L%" echo Status_U5l_0
set "N=0a Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf
set "N=0b HalligHooge schliessen"
set "C=%PS% "%HH%\tools\app_schliessen.ps1""
call :lauf

call :stopp || goto :abbruch
set "L=%ST%\Status_U5l_1.txt"
>"%L%" echo Status_U5l_1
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

set "L=%ST%\Status_U5l_2.txt"
>"%L%" echo Status_U5l_2
call :bild see_tief_alt        see_tief       0
call :bild see_tief_neu        see_tief       %NEU%
call :bild see_tief_auge_neu   see_tief_auge  %NEU%
call :bild see_tief_feldaus    see_tief       8
call :bild brandung_alt        brandung       0
call :bild brandung_neu        brandung       %NEU%
call :bild spuelsaum_alt       spuelsaum      0
call :bild spuelsaum_auge_neu  spuelsaum_auge %NEU%
call :hooge hooge_alt          brandung       0
call :hooge hooge_neu          brandung       %NEU%
set "JAVA_TOOL_OPTIONS="

>>"%UE%" echo --- Bilder/s
for %%F in ("%ST%\Status_U5l_bild_*.txt") do (
  >>"%UE%" echo [%%~nF]
  findstr /C:"fstein 4" /C:"Fehler" "%%F" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo Lauf U5l fertig. Zusammenfassung: %UE%
timeout /t 20 >nul
goto :eof

:bild
call :stopp || exit /b 1
set "JAVA_TOOL_OPTIONS=-Dwasser.mess=%3"
set "N=2 Sylt oktober, %1 (wasser.mess %3)"
set "C=%PS% "%SY%\tools\u5l_probe.ps1" -Szenario oktober -Ansicht %2 -Sekunden 90 -Aufnahme 82 -Bild "%ST%\U5l_%1.png" -Log "%ST%\Status_U5l_bild_%1.txt" -Weitere "--szenen src\szenen\Sylt_echt.szenen""
call :lauf
set "JAVA_TOOL_OPTIONS="
goto :eof

:hooge
call :stopp || exit /b 1
set "JAVA_TOOL_OPTIONS=-Dwasser.mess=%3"
set "N=3 HalligHooge seegang, %1 (wasser.mess %3)"
set "C=%PS% "%SY%\tools\u5l_probe.ps1" -Projekt "%HH%" -Jar dist\HalligHooge.jar -Szenario seegang -Zeitraffer 1 -Ansicht %2 -Sekunden 90 -Aufnahme 82 -Bild "%ST%\U5l_%1.png" -Log "%ST%\Status_U5l_bild_%1.txt""
call :lauf
set "JAVA_TOOL_OPTIONS="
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
