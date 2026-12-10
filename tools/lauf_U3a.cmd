@echo off
rem Sylt 2, Lauf U3a (Sylt Werkbuch 2, Abschnitt 9, U3; F39 A bis F44 A): Geruest, Umzug der Daten, erste Bilder.
rem 0 Sylt und HalligHooge schliessen;
rem 1 ant jars (Renderer.jar und Steuerhaus.jar aus dist nach lib) und ant clean jar (Hauptklasse jetzt com.dan.sylt.Sylt);
rem 2 Ortsnamen: tools\orte\orte.py aus dem vorhandenen Auszug von OpenStreetMap nach D:\Daten\Sylt\gebiet\orte.txt (ohne Netz);
rem 3 Umzug der Daten (F39 A): lauf.demo.DatenUmzug kopiert das Gebiet ohne quellen\topography_2021_ger.tif und geschlossen
rem   nach Sylt\daten\gebiet (rund 2,6 GB), prueft jede Datei und stellt "daten =" in Sylt.szenen um;
rem 4 Probe ohne D:\Daten: D:\Daten wird voruebergehend in D:\Daten_U3a umbenannt, Sylt 2 startet 60 s im Sommerabend
rem   (Menueprobe, erwartet: Menueleiste offen, HUD aus), danach heisst der Ordner wieder D:\Daten;
rem 5 die neun Ansichten: je 60 s Probe (Bilder/s), Aufnahme des Fensters nach 50 s (docs\status\U3a_<Ansicht>.png).
rem Waehrend des Laufs das Fenster der App nicht verdecken (die Aufnahme nimmt den Bildschirm). Kein Explorer-Fenster in
rem D:\Daten offen lassen (sonst laesst sich der Ordner in Schritt 4 nicht umbenennen; dann entfaellt nur die Probe).
rem Wird der Lauf in Schritt 4 abgebrochen: D:\Daten_U3a von Hand wieder in D:\Daten umbenennen.
rem Ausgaben: Sylt\docs\status\Status_U3a_*.txt, U3a_*.png. Erwartete Dauer: rund 20 min. Kein Netz.
setlocal EnableExtensions
chcp 65001 >nul
set "PYTHONIOENCODING=utf-8"
cd /d "%~dp0.."

set "P=C:\Users\Dan40810\Documents\NetBeansProjects"
set "SY=%P%\Sylt"
set "HH=%P%\HalligHooge"
set "ST=%SY%\docs\status"
set "U=-Dstdout.encoding=UTF-8 -Dstderr.encoding=UTF-8"
set "ANT=ant"
where ant >nul 2>nul || set "ANT=C:\Program Files\Apache NetBeans\extide\ant\bin\ant.bat"
set "PY=python"
where python >nul 2>nul || set "PY=py"
set "PS=powershell -NoProfile -ExecutionPolicy Bypass -File"

set "UE=%ST%\Status_U3a_.txt"
set "E=0"
set "X1=-" & set "X2=-" & set "X3=-" & set "X4=-"
>"%UE%" echo Lauf U3a (Sylt 2: Geruest, Umzug der Daten, erste Bilder), gestartet %DATE% %TIME%
for %%N in (0 1 2 3 4 5) do >"%ST%\Status_U3a_%%N.txt" echo Status_U3a_%%N
if exist "D:\Daten_U3a" (>>"%UE%" echo D:\Daten_U3a gibt es schon - erst von Hand klaeren & goto :abbruch)
if not exist "D:\Daten\Sylt\gebiet\gebiet.txt" (>>"%UE%" echo D:\Daten\Sylt\gebiet fehlt & goto :abbruch)

rem ---------------------------------------------------------------- 0 Apps schliessen
set "L=%ST%\Status_U3a_0.txt"
set "N=0a Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf
set "N=0b HalligHooge schliessen"
set "C=%PS% "%HH%\tools\app_schliessen.ps1""
call :lauf

rem ---------------------------------------------------------------- 1 bauen
set "L=%ST%\Status_U3a_1.txt"
set "N=1a ant jars"
set "C=call "%ANT%" -f build.xml jars"
call :lauf
if not "%E%"=="0" goto :abbruch
set "N=1b ant clean jar"
set "C=call "%ANT%" -f build.xml clean jar"
call :lauf
set "X1=%E%"
if not "%E%"=="0" goto :abbruch
for %%F in ("%SY%\dist\Sylt.jar") do >>"%UE%" echo dist\Sylt.jar: %%~zF Bytes  %%~tF
for %%F in ("%SY%\lib\Renderer.jar") do >>"%UE%" echo lib\Renderer.jar: %%~zF Bytes  %%~tF

rem ---------------------------------------------------------------- 2 Ortsnamen
set "L=%ST%\Status_U3a_2.txt"
set "N=2 orte.py (sylt_szene, aus osm_szene.json)"
set "C=%PY% tools\orte\orte.py --gebiet D:\Daten\Sylt\gebiet --osm D:\Daten\Sylt\vektor\osm_szene\osm_szene.json --gebietsname sylt_szene"
call :lauf
set "X2=%E%"
if not "%E%"=="0" goto :abbruch

rem ---------------------------------------------------------------- 3 Umzug der Daten
set "L=%ST%\Status_U3a_3.txt"
set "EIN="
if exist "%USERPROFILE%\.steuerhaus\Sylt\einstellungen.properties" set "EIN=--einstellungen "%USERPROFILE%\.steuerhaus\Sylt\einstellungen.properties""
set "N=3 DatenUmzug nach Sylt\daten"
set "C=java %U% -Xmx4g -cp lib\Renderer.jar com.dan.lauf.demo.DatenUmzug --szenen src\szenen\Sylt.szenen --nach daten --ohne "gebiet\quellen\topography_2021_ger.tif;gebiet\geschlossen" --umstellen "src\szenen\Sylt.szenen;build\classes\szenen\Sylt.szenen" %EIN% --sicherung _to_delete\vorU3a"
call :lauf
set "X3=%E%"
>>"%L%" echo.
>>"%L%" echo Zeile daten in Sylt.szenen danach:
findstr /B /C:"daten " src\szenen\Sylt.szenen >>"%L%"
if not "%E%"=="0" goto :abbruch
if not exist "%SY%\daten\gebiet\gebiet.txt" (>>"%UE%" echo Sylt\daten\gebiet fehlt nach dem Umzug & goto :abbruch)

rem ---------------------------------------------------------------- 4 Probe ohne D:\Daten
set "L=%ST%\Status_U3a_4.txt"
ren "D:\Daten" "Daten_U3a" >>"%L%" 2>&1
if exist "D:\Daten" (
  >>"%UE%" echo D:\Daten liess sich nicht umbenennen ^(Ordner in Gebrauch^) - Probe 4 mit D:\Daten
  set "OHNE=nein"
) else (
  >>"%UE%" echo D:\Daten heisst waehrend Probe 4 D:\Daten_U3a
  set "OHNE=ja"
)
set "N=4 Probe am_kliff ohne D:\Daten, Menueprobe, erwartet Menueleiste offen und HUD aus"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Ansicht am_kliff -Bild "%ST%\U3a_4_am_kliff.png" -Log "%ST%\Status_U3a_4_app.txt" -Weitere "--menueprobe --erwarte menue=true,einblendung.alle=false,kacheln=0""
call :lauf
set "X4=%E%"
call :zurueck
>>"%UE%" echo   ohne D:\Daten: %OHNE%

rem ---------------------------------------------------------------- 5 die neun Ansichten
set "L=%ST%\Status_U3a_5.txt"
for %%A in (am_kliff treppe kliffkante spuelsaum quermarkenfeuer leuchtturm uwe_duene bohlenweg vogelauge) do call :ansicht %%A

>>"%UE%" echo.
>>"%UE%" echo Exit: 1 Bau %X1%, 2 Orte %X2%, 3 Umzug %X3%, 4 Probe ohne D:\Daten %X4%
>>"%UE%" echo --- 2 Orte
findstr /C:"Orte ->" "%ST%\Status_U3a_2.txt" >>"%UE%"
>>"%UE%" echo --- 3 Umzug
findstr /C:"Teile" /C:"zusammen" /C:"gepr" /C:"Fehler" /C:"daten " "%ST%\Status_U3a_3.txt" >>"%UE%"
>>"%UE%" echo --- 4 Probe ohne D:\Daten
findstr /C:"offen nach" /C:"fstein" /C:"U1-3" /C:"Einblendungen" /C:"Fehler" "%ST%\Status_U3a_4_app.txt" >>"%UE%" 2>nul
type "%ST%\Status_U3a_4_app.txt.ps.txt" >>"%UE%" 2>nul
>>"%UE%" echo --- 5 Ansichten
for %%A in (am_kliff treppe kliffkante spuelsaum quermarkenfeuer leuchtturm uwe_duene bohlenweg vogelauge) do (
  >>"%UE%" echo [%%A]
  findstr /C:"offen nach" /C:"fstein 4" /C:"Fehler" "%ST%\Status_U3a_5_%%A.txt" >>"%UE%" 2>nul
  findstr /C:"Aufnahme" /C:"Exit der App" "%ST%\Status_U3a_5_%%A.txt.ps.txt" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo.
echo Lauf U3a fertig. Zusammenfassung: %UE%
timeout /t 30 >nul
goto :eof

:ansicht
set "N=5 Ansicht %1, 60 s"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Ansicht %1 -Bild "%ST%\U3a_%1.png" -Log "%ST%\Status_U3a_5_%1.txt""
call :lauf
goto :eof

:zurueck
if exist "D:\Daten_U3a" if not exist "D:\Daten" ren "D:\Daten_U3a" "Daten" >>"%L%" 2>&1
if exist "D:\Daten_U3a" (>>"%UE%" echo ACHTUNG: D:\Daten_U3a liess sich nicht zurueckbenennen - bitte von Hand in D:\Daten umbenennen)
goto :eof

:abbruch
call :zurueck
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
