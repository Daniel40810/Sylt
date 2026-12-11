@echo off
rem Sylt 2, Lauf U12a (U12 Schliff): ohne Bau. Atlas neu (Niedrigwasser), Vorschaubilder des Katalogs, Startseite vom
rem Bildschirm, Dauerlauf mit dem Regiebuch "sylt" (vier Buecher, 12 min) und das Abbild mit Verknuepfung "Sylt 2". Rund 35 min.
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
set "UE=%ST%\Status_U12a_.txt"
set "E=0"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U12a (Sylt 2: physics.kliff, Kliffgeschichte), gestartet %DATE% %TIME%

set "L=%ST%\Status_U12a_0.txt"
>"%L%" echo Status_U12a_0
set "N=0a Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf
set "N=0b HalligHooge schliessen"
set "C=%PS% "%HH%\tools\app_schliessen.ps1""
call :lauf

set "L=%ST%\Status_U12a_atlas.txt"
set "N=1 Atlas rechnen"
set "C=java %U% --enable-native-access=ALL-UNNAMED -Xmx12g -Dorg.lwjgl.system.stackSize=256 -jar dist\Sylt.jar --atlas"
call :lauf
set "L=%ST%\Status_U12a_vorschau.txt"
set "N=2 Vorschaubilder"
set "C=java %U% --enable-native-access=ALL-UNNAMED -Xmx12g -Dorg.lwjgl.system.stackSize=256 -jar dist\Sylt.jar --vorschau"
call :lauf

set "L=%ST%\Status_U12a_2.txt"
>"%L%" echo Status_U12a_2
set "N=3 Startseite"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario sommerabend -Ansicht am_kliff -Sekunden 45 -Aufnahme 35 -Bildschirm -Bild "%ST%\U12a_startseite.png" -Log "%ST%\Status_U12a_bild_startseite.txt" -Weitere "--startseite""
call :lauf
call :stopp || goto :ende
set "N=4 Dauerlauf Regiebuch sylt"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario sommerabend -Ansicht am_kliff -Sekunden 780 -Aufnahme 60 -Serie "240,420,600,760" -Bild "%ST%\U12a_dauer.png" -Log "%ST%\Status_U12a_bild_dauer.txt" -Weitere "--regie sylt""
call :lauf
set "L=%ST%\Status_U12a_abbild.txt"
set "N=5 Abbild"
set "C=call "%SY%\tools\abbild.cmd" 2.0.0 still"
call :lauf

:ende
>>"%UE%" echo --- Ergebnisse
for %%F in ("%ST%\Status_U12a_atlas.txt" "%ST%\Status_U12a_vorschau.txt" "%ST%\Status_U12a_bild_*.txt" "%SY%\docs\status\Status_Abbild.txt") do (
  >>"%UE%" echo [%%~nF]
  findstr /C:"Ebene" /C:"Vorschau" /C:"Abbild" /C:"FERTIG" /C:"Bilder/s" /C:"Speicher" /C:"Atlas" /C:"Regie" /C:"ok " /C:"FEHLT" /C:"info" /C:"Fertig" /C:"Alles" /C:"Exception" /C:"Kliff:" /C:"fstein 4" "%%F" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo Lauf U12a fertig.
timeout /t 20 >nul
goto :eof

:regie
call :stopp || exit /b 1
set "N=3 App Regiebuch %1"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario %2 -Ansicht am_kliff -Sekunden 225 -Aufnahme 50 -Serie "95,140,185" -Bild "%ST%\U12a_regie_%1.png" -Log "%ST%\Status_U12a_bild_regie_%1.txt" -Weitere "--regie %1""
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
