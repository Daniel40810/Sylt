@echo off
rem Sylt 2, Lauf U5a (Sylt Werkbuch 2, Abschnitt 9, U5): Buhnen, Nachpruefung Sommerabend, Bilder der Brandung aus den Archiven.
rem Wartet, bis Lauf U4a fertig ist (ENDE oder ABBRUCH in Status_U4a_.txt), dann ohne Netz rund 25 min:
rem 0 Sylt und HalligHooge schliessen
rem 1 bauen.cmd (Renderer mit gestalt.buhne, Steuerhaus, HalligHooge), dann in Sylt ant jars und ant jar
rem 2 Aufbereitung Sylt, Schritt gestalt nach D:\Daten\Sylt\gebiet (Buhnen als Pfahlbuhnen), dann gestalt und bau\koerper.*
rem   nach Sylt\daten\gebiet
rem 3 U4Lauf --nur-pruefung am Archiv Sommerabend (neue Pruefung der Hoch- und Niedrigwasser)
rem 4 Bilder: Sommerabend und Oktober je in Spuelsaum, Am Kliff, Kliffkante, Vogelauge (60 s, Aufnahme nach 40 s; Tageslicht)
rem Ausgaben: Sylt\docs\status\Status_U5a_*.txt, U5a_*.png. Anhalten zwischen zwei Schritten: STOPP.txt neben dieses Skript.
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
set "UE=%ST%\Status_U5a_.txt"
set "E=0"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U5a (Sylt 2: Buhnen, Nachpruefung, Bilder der Brandung), gestartet %DATE% %TIME%
for %%N in (0 1 2 3 4) do >"%ST%\Status_U5a_%%N.txt" echo Status_U5a_%%N

rem ---------------------------------------------------------------- warten auf U4a
>>"%UE%" echo [%DATE% %TIME%] warte auf das Ende von Lauf U4a
:warte
findstr /C:"ENDE " /C:"ABBRUCH " "%ST%\Status_U4a_.txt" >nul 2>nul && goto :weiter
timeout /t 60 /nobreak >nul
goto :warte
:weiter
>>"%UE%" echo [%DATE% %TIME%] Lauf U4a ist fertig
timeout /t 40 /nobreak >nul

set "L=%ST%\Status_U5a_0.txt"
set "N=0a Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf
set "N=0b HalligHooge schliessen"
set "C=%PS% "%HH%\tools\app_schliessen.ps1""
call :lauf

call :stopp || goto :abbruch
set "L=%ST%\Status_U5a_1.txt"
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
set "L=%ST%\Status_U5a_2.txt"
set "N=2a Aufbereitung Sylt, Schritt gestalt"
set "C=java %U% -Xmx12g -cp "%SY%\lib\Renderer.jar" com.dan.aufbereitung.Aufbereitung "%SY%\gebiet\Sylt.rezept" --schritte gestalt"
call :lauf
if not "%E%"=="0" goto :abbruch
set "N=2b gestalt und Koerper nach Sylt\daten\gebiet"
set "C=robocopy "%DS%\gebiet\gestalt" "%SY%\daten\gebiet\gestalt" /MIR /NJH /NJS /NP"
call :lauf
copy /y "%DS%\gebiet\bau\koerper.*" "%SY%\daten\gebiet\bau\" >>"%L%" 2>&1
if errorlevel 1 (>>"%UE%" echo Koerper liessen sich nicht kopieren & goto :abbruch)
findstr /C:"Lahnungen" "%DS%\gebiet\gestalt\gestalt.txt" >>"%UE%" 2>nul

call :stopp || goto :abbruch
set "L=%ST%\Status_U5a_3.txt"
set "N=3 U4Lauf, Pruefung Sommerabend"
set "C=java %U% --enable-native-access=ALL-UNNAMED -Xmx8g -cp "tools\klassen;lib\Renderer.jar;lib\lwjgl\*" U4Lauf --gebiet daten\gebiet --art sommer --archiv daten\_u4\archiv_sommer --start 2026-07-18T12:00:00Z --ab 2026-07-20T12:00:00Z --ende 2026-07-21T00:00:00Z --nur-pruefung"
call :lauf
findstr /C:"  ok " /C:"FEHLT" /C:"FEHLER" /C:"fsteine" "%L%" >>"%UE%"

call :stopp || goto :abbruch
set "L=%ST%\Status_U5a_4.txt"
for %%S in (sommerabend oktober) do for %%A in (spuelsaum am_kliff kliffkante vogelauge) do call :bild %%S %%A

>>"%UE%" echo.
>>"%UE%" echo --- Bilder/s
for %%S in (sommerabend oktober) do for %%A in (spuelsaum am_kliff kliffkante vogelauge) do (
  >>"%UE%" echo [%%S %%A]
  findstr /C:"fstein 4" /C:"Fehler" "%ST%\Status_U5a_4_%%S_%%A.txt" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo Lauf U5a fertig. Zusammenfassung: %UE%
timeout /t 30 >nul
goto :eof

:bild
call :stopp || exit /b 1
set "N=4 App %1, %2"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario %1 -Ansicht %2 -Sekunden 60 -Aufnahme 40 -Bild "%ST%\U5a_%1_%2.png" -Log "%ST%\Status_U5a_4_%1_%2.txt""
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
