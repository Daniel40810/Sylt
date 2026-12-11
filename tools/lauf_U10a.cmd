@echo off
rem Sylt 2, Lauf U10a (U6 Sand, U10 Wetter und Klang): Bau (Klang des Abbruchs), Flugsand im Sommerabend (ohne Vorlauf),
rem KliffspielCheck, dann Bilder: Sandfegen (Sommerabend, Xaver) und die sieben neuen Wetterlagen. Rund 20 min.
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
set "UE=%ST%\Status_U10a_.txt"
set "E=0"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U10a (Sylt 2: physics.kliff, Kliffgeschichte), gestartet %DATE% %TIME%

set "L=%ST%\Status_U10a_0.txt"
>"%L%" echo Status_U10a_0
set "N=0a Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf
set "N=0b HalligHooge schliessen"
set "C=%PS% "%HH%\tools\app_schliessen.ps1""
call :lauf

set "L=%ST%\Status_U10a_1.txt"
>"%L%" echo Status_U10a_1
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

set "L=%ST%\Status_U10a_flugsand.txt"
set "N=2a javac U6Flugsand"
set "C=javac --release 21 -encoding UTF-8 -nowarn -cp "lib\Renderer.jar;lib\lwjgl\*" -d tools\klassen tools\U6Flugsand.java"
call :lauf
set "N=2b Flugsand Sommerabend"
set "C=java %U% -Xmx16g -cp "tools\klassen;lib\Renderer.jar;lib\lwjgl\*" U6Flugsand --gebiet daten\gebiet --archive daten\_u4\archiv_sommer --vorlauf 0"
call :lauf

set "L=%ST%\Status_U10a_check.txt"
set "N=2c KliffspielCheck Xaver"
set "C=java %U% -cp "%CP%" com.dan.lauf.demo.KliffspielCheck daten\_u4\archiv_xaver"
call :lauf

set "L=%ST%\Status_U10a_2.txt"
>"%L%" echo Status_U10a_2
call :bild sand_sommer sommerabend 60 50 sandfegen
call :bild sand_xaver xaver 60 50 sandfegen
call :bild seenebel seenebel 60 50 am_kliff
call :bild nebelmorgen nebelmorgen 60 50 leuchtturm
call :bild gewitter gewitter 75 65 spuelsaum
call :bild landregen landregen 60 50 kliffkante
call :bild hagel hagel 60 50 am_kliff
call :bild schneesturm schneesturm 60 50 uwe_duene
call :bild wintertag wintertag 60 50 kliffkante

>>"%UE%" echo --- Ergebnisse
for %%F in ("%ST%\Status_U10a_flugsand.txt" "%ST%\Status_U10a_check.txt" "%ST%\Status_U10a_bild_*.txt") do (
  >>"%UE%" echo [%%~nF]
  findstr /C:"U6 " /C:"Wetter" /C:"ok " /C:"FEHLT" /C:"info" /C:"Fertig" /C:"Alles" /C:"Exception" /C:"Kliff:" /C:"fstein 4" "%%F" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo Lauf U10a fertig.
timeout /t 20 >nul
goto :eof

:bild
call :stopp || exit /b 1
set "N=3 App %2, %1"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario %2 -Ansicht %5 -Sekunden %3 -Aufnahme %4 -Bild "%ST%\U10a_%1.png" -Log "%ST%\Status_U10a_bild_%1.txt""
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
