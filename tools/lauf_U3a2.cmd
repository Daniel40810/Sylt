@echo off
rem Sylt 2, Nachlauf U3a2 (Sylt Werkbuch 2, Abschnitt 9, U3; F45 A bis F47 A): Sommerabend mit eigenem Wetter und Start 12 UTC.
rem 0 Sylt schliessen; 1 ant jar (das Wetter wetter\sommerabend.wetter liegt unter src\szenen);
rem 2 die neun Ansichten je 280 s: mit Zeitraffer 100 ist es nach 250 s rund 19 UTC (21 Uhr MESZ, eine Stunde vor Sonnenuntergang),
rem   dann die Aufnahme des Fensters (docs\status\U3a2_<Ansicht>.png); Bilder/s im Mittel der zweiten Haelfte (Messlatte >= 20, F47 A).
rem Waehrend des Laufs das Fenster der App nicht verdecken. Ausgaben: Sylt\docs\status\Status_U3a2_*.txt. Dauer rund 45 min. Kein Netz.
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0.."
set "SY=%CD%"
set "ST=%SY%\docs\status"
set "ANT=ant"
where ant >nul 2>nul || set "ANT=C:\Program Files\Apache NetBeans\extide\ant\bin\ant.bat"
set "PS=powershell -NoProfile -ExecutionPolicy Bypass -File"
set "UE=%ST%\Status_U3a2_.txt"
set "E=0"
>"%UE%" echo Nachlauf U3a2 (Sylt 2: Sommerabend mit Wetter, Start 12 UTC), gestartet %DATE% %TIME%
for %%N in (0 1 2) do >"%ST%\Status_U3a2_%%N.txt" echo Status_U3a2_%%N

set "L=%ST%\Status_U3a2_0.txt"
set "N=0 Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf

set "L=%ST%\Status_U3a2_1.txt"
set "N=1 ant jar"
set "C=call "%ANT%" -f build.xml jar"
call :lauf
if not "%E%"=="0" goto :abbruch

set "L=%ST%\Status_U3a2_2.txt"
for %%A in (am_kliff treppe kliffkante spuelsaum quermarkenfeuer leuchtturm uwe_duene bohlenweg vogelauge) do call :ansicht %%A

>>"%UE%" echo.
>>"%UE%" echo --- Ansichten
for %%A in (am_kliff treppe kliffkante spuelsaum quermarkenfeuer leuchtturm uwe_duene bohlenweg vogelauge) do (
  >>"%UE%" echo [%%A]
  findstr /C:"fstein 4" /C:"Fehler" "%ST%\Status_U3a2_2_%%A.txt" >>"%UE%" 2>nul
  findstr /C:"Aufnahme" /C:"Exit der App" "%ST%\Status_U3a2_2_%%A.txt.ps.txt" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo.
echo Nachlauf U3a2 fertig. Zusammenfassung: %UE%
timeout /t 30 >nul
goto :eof

:ansicht
set "N=2 Ansicht %1, 280 s"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Ansicht %1 -Sekunden 280 -Aufnahme 250 -Bild "%ST%\U3a2_%1.png" -Log "%ST%\Status_U3a2_2_%1.txt""
call :lauf
goto :eof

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
