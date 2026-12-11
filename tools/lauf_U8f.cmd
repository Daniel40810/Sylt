@echo off
rem Sylt 2, Lauf U8f (U8a/U8b): Bau mit physics.kliff, KliffCheck, dann KliffLauf ueber Xaver und Oktober (Kliffgeschichte
rem nach daten\_u4\archiv_*\kliff\). Ausgaben: docs\status\Status_U8f_*.txt. Rund 20-40 min.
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
set "UE=%ST%\Status_U8f_.txt"
set "E=0"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U8f (Sylt 2: physics.kliff, Kliffgeschichte), gestartet %DATE% %TIME%

set "L=%ST%\Status_U8f_0.txt"
>"%L%" echo Status_U8f_0
set "N=0a Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf
set "N=0b HalligHooge schliessen"
set "C=%PS% "%HH%\tools\app_schliessen.ps1""
call :lauf

set "L=%ST%\Status_U8f_1.txt"
>"%L%" echo Status_U8f_1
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

set "L=%ST%\Status_U8f_check.txt"
set "N=2 KliffCheck --schnell"
set "C=java %U% -cp "%CP%" com.dan.physics.kliff.demo.KliffCheck --schnell"
call :lauf

call :stopp || goto :abbruch
set "L=%ST%\Status_U8f_xaver.txt"
set "N=3 KliffLauf Xaver"
set "C=java %U% -Xmx8g -cp "%CP%" com.dan.lauf.demo.KliffLauf --gebiet daten\gebiet --archiv daten\_u4\archiv_xaver --kante daten\kliff\kante.csv"
call :lauf

call :stopp || goto :abbruch
set "L=%ST%\Status_U8f_oktober.txt"
set "N=4 KliffLauf Oktober"
set "C=java %U% -Xmx8g -cp "%CP%" com.dan.lauf.demo.KliffLauf --gebiet daten\gebiet --archiv daten\_u4\archiv_oktober --kante daten\kliff\kante.csv"
call :lauf

>>"%UE%" echo --- Ergebnisse
for %%F in ("%ST%\Status_U8f_check.txt" "%ST%\Status_U8f_xaver.txt" "%ST%\Status_U8f_oktober.txt") do (
  >>"%UE%" echo [%%~nF]
  findstr /C:"ok " /C:"FEHLT" /C:"info" /C:"Fertig" /C:"Alles" /C:"Exception" "%%F" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo Lauf U8f fertig.
timeout /t 20 >nul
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
