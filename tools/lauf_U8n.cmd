@echo off
rem Sylt 2, Lauf U8n (U8d): Bau mit Regiebuch „Die Sturmflut“ und der Chronik der Abbrueche (Steuerhaus). Probe 1: das
rem Regiebuch mit sechs Bildern; Probe 2: aus dem Oktober ueber die Chronik zu Abbruch 238 bei Xaver. Rund 12 min.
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
set "UE=%ST%\Status_U8n_.txt"
set "E=0"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U8n (Sylt 2: physics.kliff, Kliffgeschichte), gestartet %DATE% %TIME%

set "L=%ST%\Status_U8n_0.txt"
>"%L%" echo Status_U8n_0
set "N=0a Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf
set "N=0b HalligHooge schliessen"
set "C=%PS% "%HH%\tools\app_schliessen.ps1""
call :lauf

set "L=%ST%\Status_U8n_1.txt"
>"%L%" echo Status_U8n_1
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

set "L=%ST%\Status_U8n_2.txt"
>"%L%" echo Status_U8n_2
set "N=3 App Regiebuch Die Sturmflut"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario xaver -Ansicht am_kliff -Sekunden 230 -Aufnahme 40 -Serie "70,100,135,175,205" -Bild "%ST%\U8n_regie.png" -Log "%ST%\Status_U8n_bild_regie.txt" -Weitere "--regie sturmflut""
call :lauf
set "JAVA_TOOL_OPTIONS=-Dsteuerhaus.abbrueche=xaver:238"
set "N=4 App Chronik der Abbrueche, Sprung zu 238"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario oktober -Ansicht am_kliff -Sekunden 75 -Aufnahme 30 -Serie "50,65" -Bild "%ST%\U8n_chronik.png" -Log "%ST%\Status_U8n_bild_chronik.txt""
call :lauf
set "JAVA_TOOL_OPTIONS="

>>"%UE%" echo --- Ergebnisse
for %%F in ("%ST%\Status_U8n_kliff.txt" "%ST%\Status_U8n_check.txt" "%ST%\Status_U8n_bild_*.txt") do (
  >>"%UE%" echo [%%~nF]
  findstr /C:"Abbr" /C:"Regie" /C:"ok " /C:"FEHLT" /C:"info" /C:"Fertig" /C:"Alles" /C:"Exception" /C:"Kliff:" /C:"fstein 4" "%%F" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo Lauf U8n fertig.
timeout /t 20 >nul
goto :eof

:bild
call :stopp || exit /b 1
set "N=3 App %2, %1"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario %2 -Ansicht %5 -Sekunden %3 -Aufnahme %4 -Bild "%ST%\U8n_%1.png" -Log "%ST%\Status_U8n_bild_%1.txt" -Weitere "--szenen src\szenen\Sylt_echt.szenen""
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
