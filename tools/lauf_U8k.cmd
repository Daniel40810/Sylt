@echo off
rem Sylt 2, Lauf U8k (U8c): Gelaende zeigt Schutt nur am und vor dem Fuss. Bau, KliffLauf Oktober neu (Kegel wie U8i),
rem KliffspielCheck Xaver, Bilder: nach, Fall, dreimal nah am Abbruch 238. Ausgaben: docs\status\Status_U8k_*.txt, U8k_*.png. Rund 15 min.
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
set "UE=%ST%\Status_U8k_.txt"
set "E=0"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U8k (Sylt 2: physics.kliff, Kliffgeschichte), gestartet %DATE% %TIME%

set "L=%ST%\Status_U8k_0.txt"
>"%L%" echo Status_U8k_0
set "N=0a Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf
set "N=0b HalligHooge schliessen"
set "C=%PS% "%HH%\tools\app_schliessen.ps1""
call :lauf

set "L=%ST%\Status_U8k_1.txt"
>"%L%" echo Status_U8k_1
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

set "L=%ST%\Status_U8k_kliff.txt"
set "N=2a KliffLauf Oktober"
set "C=java %U% -Xmx8g -cp "%CP%" com.dan.lauf.demo.KliffLauf --gebiet daten\gebiet --archiv daten\_u4\archiv_oktober --kante daten\kliff\kante.csv"
call :lauf

set "L=%ST%\Status_U8k_check.txt"
set "N=2 KliffspielCheck Xaver"
set "C=java %U% -cp "%CP%" com.dan.lauf.demo.KliffspielCheck daten\_u4\archiv_xaver"
call :lauf

set "L=%ST%\Status_U8k_2.txt"
>"%L%" echo Status_U8k_2
call :bild nach xaver_nach 80 70 abbruch
call :bild fall xaver_fall 80 34 abbruch
call :bild nah1 xaver_fall 50 30 abbruch_nah
call :bild nah2 xaver_fall 50 36 abbruch_nah
call :bild nah3 xaver_fall 50 42 abbruch_nah

>>"%UE%" echo --- Ergebnisse
for %%F in ("%ST%\Status_U8k_kliff.txt" "%ST%\Status_U8k_check.txt" "%ST%\Status_U8k_bild_*.txt") do (
  >>"%UE%" echo [%%~nF]
  findstr /C:"ok " /C:"FEHLT" /C:"info" /C:"Fertig" /C:"Alles" /C:"Exception" /C:"Kliff:" /C:"fstein 4" "%%F" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo Lauf U8k fertig.
timeout /t 20 >nul
goto :eof

:bild
call :stopp || exit /b 1
set "N=3 App %2, %1"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario %2 -Ansicht %5 -Sekunden %3 -Aufnahme %4 -Bild "%ST%\U8k_%1.png" -Log "%ST%\Status_U8k_bild_%1.txt" -Weitere "--szenen src\szenen\Sylt_echt.szenen""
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
