@echo off
rem Sylt 2, Lauf U4a (Sylt Werkbuch 2, Abschnitt 9, U4; F49 A bis F53 A): drei Laeufe mit Archiv, Pruefung, erste Bilder.
rem 0 Sylt schliessen; 1 ant jar (Szenen: sommerabend, oktober, xaver aus Archiven, live);
rem 2 drei Laeufe mit tools\klassen\U4Lauf (Kette G0 - G3, G3 als Fenster um Kampen, Tide, Stroemung, Seegang, ohne Sediment),
rem   je mit Pruefung an den Pegeln Kampen, List und Hoernum:
rem   a Sommerabend: 18.07.2026 12 UTC bis 21.07. 00 UTC, abgelegt ab 20.07. 12 UTC (gegen die Gezeitentafel von v1.0);
rem   b Oktober:     23.10.2026 00 UTC bis 26.10. 18 UTC, abgelegt ab 25.10. 06 UTC (gegen PEGELONLINE List und Hoernum);
rem   c Xaver:       03.12.2013 06 UTC bis 06.12. 18 UTC, abgelegt ab 05.12. 06 UTC (Scheitel gegen List 3,60 m, Hoernum 3,55 m);
rem   Archive nach Sylt\daten\_u4\archiv_sommer, _oktober, _xaver. Ein Archiv, das schon liegt, wird nur geprueft.
rem 3 die App aus den Archiven: Sommerabend 280 s (Aufnahme nach 250 s, rund 19 UTC), Oktober und Xaver je 120 s
rem   (Aufnahme nach 40 s, Tageslicht); Bilder/s im Mittel der zweiten Haelfte (F47 A: aus dem Archiv neu messen).
rem Waehrend Schritt 3 das Fenster der App nicht verdecken. Ausgaben: Sylt\docs\status\Status_U4a_*.txt, U4a_*.png.
rem Erwartete Dauer: rund 3 bis 4 h (die Laeufe), dazu 10 min. Kein Netz. Anhalten zwischen zwei Schritten: STOPP.txt neben dieses Skript.
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0.."
set "SY=%CD%"
set "ST=%SY%\docs\status"
set "U=-Dstdout.encoding=UTF-8 -Dstderr.encoding=UTF-8"
set "ANT=ant"
where ant >nul 2>nul || set "ANT=C:\Program Files\Apache NetBeans\extide\ant\bin\ant.bat"
set "PS=powershell -NoProfile -ExecutionPolicy Bypass -File"
set "R=java %U% --enable-native-access=ALL-UNNAMED -Xmx16g -cp "tools\klassen;lib\Renderer.jar;lib\lwjgl\*" U4Lauf --gebiet daten\gebiet"
set "UE=%ST%\Status_U4a_.txt"
set "E=0"
set "XA=-" & set "XB=-" & set "XC=-"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U4a (Sylt 2: drei Laeufe mit Archiv), gestartet %DATE% %TIME%
for %%N in (0 1 2a 2b 2c 3) do >"%ST%\Status_U4a_%%N.txt" echo Status_U4a_%%N
if not exist "%SY%\daten\gebiet\gebiet.txt" (>>"%UE%" echo Sylt\daten\gebiet fehlt & goto :abbruch)
if not exist "%SY%\tools\klassen\U4Lauf.class" (>>"%UE%" echo tools\klassen\U4Lauf.class fehlt & goto :abbruch)
if not exist "%SY%\daten\_u4" mkdir "%SY%\daten\_u4"

set "L=%ST%\Status_U4a_0.txt"
set "N=0 Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf

set "L=%ST%\Status_U4a_1.txt"
set "N=1 ant jar"
set "C=call "%ANT%" -f build.xml jar"
call :lauf
if not "%E%"=="0" goto :abbruch

call :stopp || goto :abbruch
set "L=%ST%\Status_U4a_2a.txt"
set "N=2a Lauf Sommerabend"
set "C=%R% --art sommer --archiv daten\_u4\archiv_sommer --start 2026-07-18T12:00:00Z --ab 2026-07-20T12:00:00Z --ende 2026-07-21T00:00:00Z"
call :lauf
set "XA=%E%"

call :stopp || goto :abbruch
set "L=%ST%\Status_U4a_2b.txt"
set "N=2b Lauf Oktober"
set "C=%R% --art oktober --archiv daten\_u4\archiv_oktober --start 2026-10-23T00:00:00Z --ab 2026-10-25T06:00:00Z --ende 2026-10-26T18:00:00Z"
call :lauf
set "XB=%E%"

call :stopp || goto :abbruch
set "L=%ST%\Status_U4a_2c.txt"
set "N=2c Lauf Xaver"
set "C=%R% --art xaver --archiv daten\_u4\archiv_xaver --start 2013-12-03T06:00:00Z --ab 2013-12-05T06:00:00Z --ende 2013-12-06T18:00:00Z"
call :lauf
set "XC=%E%"

call :stopp || goto :abbruch
set "L=%ST%\Status_U4a_3.txt"
if exist "%SY%\daten\_u4\archiv_sommer\G3\lauf.txt" call :app sommerabend 280 250
if exist "%SY%\daten\_u4\archiv_oktober\G3\lauf.txt" call :app oktober 120 40
if exist "%SY%\daten\_u4\archiv_xaver\G3\lauf.txt" call :app xaver 120 40

>>"%UE%" echo.
>>"%UE%" echo Exit: 2a Sommerabend %XA%, 2b Oktober %XB%, 2c Xaver %XC% (0 alles in Ordnung, 1 Verstoesse, 2 Fehler)
for %%N in (2a 2b 2c) do (
  >>"%UE%" echo --- %%N
  findstr /C:"  ok " /C:"FEHLT" /C:"FEHLER" /C:"  info " /C:"fsteine" "%ST%\Status_U4a_%%N.txt" >>"%UE%"
)
>>"%UE%" echo --- 3 App
for %%A in (sommerabend oktober xaver) do (
  >>"%UE%" echo [%%A]
  findstr /C:"fstein 4" /C:"Fehler" "%ST%\Status_U4a_3_%%A.txt" >>"%UE%" 2>nul
  findstr /C:"Aufnahme" /C:"Exit der App" "%ST%\Status_U4a_3_%%A.txt.ps.txt" >>"%UE%" 2>nul
)
for /d %%D in ("%SY%\daten\_u4\archiv_*") do for /f "tokens=3" %%S in ('dir /s /-c "%%D" ^| findstr /C:"Datei(en)" /C:"File(s)"') do >>"%UE%" echo Groesse %%~nxD: %%S Bytes
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo.
echo Lauf U4a fertig. Zusammenfassung: %UE%
timeout /t 30 >nul
goto :eof

:app
set "N=3 App %1, %2 s"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario %1 -Ansicht am_kliff -Sekunden %2 -Aufnahme %3 -Bild "%ST%\U4a_%1.png" -Log "%ST%\Status_U4a_3_%1.txt""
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
