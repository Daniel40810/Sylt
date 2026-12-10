@echo off
rem Sylt 2, Lauf U9b: wartet auf das Ende von U5c (Nachlauf), dann Bau mit den Leuchtfeuern (core.szene.Leuchtfeuer,
rem bau\feuer.txt: Kampen Iso WR 7s, Quermarke aus), Schritt kliff, und Bilder in der Nacht (Sylt_nacht.szenen, 20:50 UTC).
rem Ausgaben: Sylt\docs\status\Status_U9b_*.txt, U9b_*.png.
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0.."
set "P=C:\Users\Dan40810\Documents\NetBeansProjects"
set "SY=%CD%"
set "RE=%P%\Renderer"
set "HH=%P%\HalligHooge"
set "DS=D:\Daten\Sylt"
set "ST=%SY%\docs\status"
set "U=-Dstdout.encoding=UTF-8 -Dstderr.encoding=UTF-8"
set "ANT=ant"
where ant >nul 2>nul || set "ANT=C:\Program Files\Apache NetBeans\extide\ant\bin\ant.bat"
set "PS=powershell -NoProfile -ExecutionPolicy Bypass -File"
set "UE=%ST%\Status_U9b_.txt"
set "E=0"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U9b (Sylt 2: Bau, Tuerme und Bauwerke am Kliff), gestartet %DATE% %TIME%
for %%N in (0 1 2 3 4) do >"%ST%\Status_U9b_%%N.txt" echo Status_U9b_%%N
>>"%UE%" echo [%DATE% %TIME%] warte auf das Ende von Lauf U5c
:warte
findstr /C:"ENDE " /C:"ABBRUCH " "%ST%\Status_U5c_.txt" >nul 2>nul && goto :weiter
timeout /t 60 /nobreak >nul
goto :warte
:weiter
>>"%UE%" echo [%DATE% %TIME%] Lauf U5c ist fertig
timeout /t 20 /nobreak >nul

set "L=%ST%\Status_U9b_0.txt"
set "N=0a Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf
set "N=0b HalligHooge schliessen"
set "C=%PS% "%HH%\tools\app_schliessen.ps1""
call :lauf

call :stopp || goto :abbruch
set "L=%ST%\Status_U9b_1.txt"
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

call :stopp || goto :abbruch
set "L=%ST%\Status_U9b_2.txt"
set "N=2a Aufbereitung Sylt, Schritte gestalt und kliff"
set "C=java %U% -Xmx12g -cp "%SY%\lib\Renderer.jar" com.dan.aufbereitung.Aufbereitung "%SY%\gebiet\Sylt.rezept" --schritte gestalt,kliff"
call :lauf
if not "%E%"=="0" goto :abbruch
set "N=2b gestalt nach Sylt\daten\gebiet"
set "C=robocopy "%DS%\gebiet\gestalt" "%SY%\daten\gebiet\gestalt" /MIR /NJH /NJS /NP"
call :lauf
copy /y "%DS%\gebiet\bau\koerper.*" "%SY%\daten\gebiet\bau\" >>"%L%" 2>&1
copy /y "%DS%\gebiet\bau\kliff.bin" "%SY%\daten\gebiet\bau\" >>"%L%" 2>&1
copy /y "%DS%\gebiet\bau\gebaeude.bin" "%SY%\daten\gebiet\bau\" >>"%L%" 2>&1
copy /y "%DS%\gebiet\bau\feuer.txt" "%SY%\daten\gebiet\bau\" >>"%L%" 2>&1
copy /y "%DS%\gebiet\bau\moewen.txt" "%SY%\daten\gebiet\bau\" >>"%L%" 2>&1
if errorlevel 1 (>>"%UE%" echo kliff.bin liess sich nicht kopieren & goto :abbruch)
findstr /C:"Leuchtfeuer" /C:"Kliff:" "%L%" >>"%UE%" 2>nul

call :stopp || goto :abbruch
set "L=%ST%\Status_U9b_3.txt"
for %%A in (leuchtturm am_kliff kliffkante) do call :bild sommerabend %%A
>>"%UE%" echo --- Bilder/s
for %%F in ("%ST%\Status_U9b_3_*.txt") do (
  >>"%UE%" echo [%%~nF]
  findstr /C:"fstein 4" /C:"Fehler" "%%F" >>"%UE%" 2>nul
)

>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo Lauf U9b fertig. Zusammenfassung: %UE%
timeout /t 30 >nul
goto :eof

:bild
call :stopp || exit /b 1
set "N=4 App %1, %2"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario %1 -Ansicht %2 -Sekunden 60 -Aufnahme 40 -Bild "%ST%\U9b_nacht_%2.png" -Log "%ST%\Status_U9b_3_%1_%2.txt" -Weitere "--szenen src\szenen\Sylt_nacht.szenen""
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
if "%N:~0,2%"=="2b" if %E% LSS 8 set "E=0"
echo [%DATE% %TIME%] Ende   %N%  - Exit %E%
>>"%UE%" echo [%DATE% %TIME%] Ende   %N%  - Exit %E%
goto :eof
