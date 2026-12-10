@echo off
rem Sylt 2, Lauf U2b1 (Sylt Werkbuch 2, Abschnitt 9, U2b): weitere Rauheitsklassen fuer Sylt (F26 A, F27 A), dazu F25 A.
rem 0 HalligHooge schliessen; das Renderer.jar von vorher sichern (Sylt\_transfer\Renderer_vor_U2b1.jar, nur beim ersten Mal);
rem 1 bauen.cmd von HalligHooge: Renderer, Steuerhaus, HalligHooge, Abbild (Renderer: Rauheit, Aufbereitung);
rem 2 Hooge unveraendert? Schritt rauheit mit Hooges Rezept in einen Probeordner, einmal mit dem alten, einmal mit dem
rem   neuen Jar, dann Datei fuer Datei verglichen (tools\vergleich.py). Hooges Gebiet selbst wird nur gelesen.
rem 3 OpenStreetMap neu aus dem Geofabrik-Auszug (F25 A; braucht ogr2ogr, kein Netz);
rem 4 Aufbereitung fuer Sylt: gelaende, bauwerke, rauheit, grob, schliessen, backen nach D:\Daten\Sylt\gebiet;
rem 5 U2Profile (Gelaende gegen v1.0, wie U2a); 6 U2Klassen (Klassen, Kliff, nasser Strand, zwei Bilder).
rem Ausgaben: Sylt\docs\status\Status_U2b1_*.txt, Status_U2b1_klassen.png, Status_U2b1_kliff.png, Status_U2b1_profil.png.
rem Der Probeordner D:\Daten\Sylt\_probe (rund 2 GB) wird am Ende entfernt, wenn der Vergleich stimmt.
rem Erwartete Dauer: rund 25 min, davon das Bauen den groessten Teil. Braucht kein Netz.
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0.."

set "P=C:\Users\Dan40810\Documents\NetBeansProjects"
set "SY=%P%\Sylt"
set "RE=%P%\Renderer"
set "HH=%P%\HalligHooge"
set "ST=%SY%\docs\status"
set "DS=D:\Daten\Sylt"
set "PR=%DS%\_probe\hooge"
set "ALT=%SY%\_transfer\Renderer_vor_U2b1.jar"
set "U=-Dstdout.encoding=UTF-8 -Dstderr.encoding=UTF-8"
set "PY=python"
where python >nul 2>nul || set "PY=py"

set "UE=%ST%\Status_U2b1_.txt"
set "E=0"
set "X2=-" & set "X3=-" & set "X4=-" & set "X5=-" & set "X6=-"
>"%UE%" echo Lauf U2b1 (Sylt 2: weitere Rauheitsklassen), gestartet %DATE% %TIME%
for %%N in (0 1 2 3 4 5 6) do >"%ST%\Status_U2b1_%%N.txt" echo Status_U2b1_%%N
if not exist "%DS%\vektor\osm_pbf\schleswig-holstein-latest.osm.pbf" (>>"%UE%" echo Der Geofabrik-Auszug fehlt unter %DS%\vektor\osm_pbf & goto :abbruch)
if not exist "D:\Daten\HalligHooge\gebiet\gelaende" (>>"%UE%" echo D:\Daten\HalligHooge\gebiet\gelaende fehlt & goto :abbruch)
if not exist "%SY%\_transfer" mkdir "%SY%\_transfer"

rem ---------------------------------------------------------------- 0 App schliessen, altes Jar sichern
set "L=%ST%\Status_U2b1_0.txt"
set "N=0 HalligHooge schliessen"
set "C=powershell -NoProfile -ExecutionPolicy Bypass -File "%HH%\tools\app_schliessen.ps1""
call :lauf
if not exist "%ALT%" copy /y "%RE%\dist\Renderer.jar" "%ALT%" >>"%L%" 2>&1
if not exist "%ALT%" (>>"%UE%" echo Das alte Renderer.jar liess sich nicht sichern & goto :abbruch)
for %%F in ("%ALT%") do >>"%UE%" echo Renderer.jar vorher: %%~zF Bytes  %%~tF

rem ---------------------------------------------------------------- 1 bauen
set "L=%ST%\Status_U2b1_1.txt"
set "N=1 bauen.cmd (Renderer, Steuerhaus, HalligHooge, Abbild)"
set "C=call "%HH%\tools\bauen.cmd" "%P%""
call :lauf
if not "%E%"=="0" goto :abbruch
for %%F in ("%RE%\dist\Renderer.jar") do >>"%UE%" echo Renderer.jar neu:     %%~zF Bytes  %%~tF

rem ---------------------------------------------------------------- 2 Hooge: altes gegen neues Jar
set "L=%ST%\Status_U2b1_2.txt"
if exist "%PR%" rmdir /s /q "%PR%"
mkdir "%PR%"
robocopy "D:\Daten\HalligHooge\gebiet\gelaende" "%PR%\gelaende" /E /NFL /NDL /NJH /NJS /NP >>"%L%" 2>&1
if errorlevel 8 (>>"%UE%" echo Hooges Gelaende liess sich nicht in den Probeordner kopieren & goto :abbruch)
pushd "%RE%"
set "N=2a Hooge, Schritt rauheit mit dem alten Jar"
set "C=java %U% -Xmx8g -cp "%ALT%" com.dan.aufbereitung.Aufbereitung "%HH%\gebiet\Hooge.rezept" --schritte rauheit --ziel %PR%"
call :lauf
if not "%E%"=="0" (popd & goto :abbruch)
move "%PR%\rauheit" "%PR%\rauheit_alt" >>"%L%" 2>&1
set "N=2b Hooge, Schritt rauheit mit dem neuen Jar"
set "C=java %U% -Xmx8g -cp dist\Renderer.jar com.dan.aufbereitung.Aufbereitung "%HH%\gebiet\Hooge.rezept" --schritte rauheit --ziel %PR%"
call :lauf
popd
if not "%E%"=="0" goto :abbruch
pushd "%SY%"
set "N=2c Vergleich alt gegen neu"
set "C=%PY% tools\vergleich.py %PR%\rauheit_alt %PR%\rauheit"
call :lauf
set "X2=%E%"
set "N=2d Vergleich neu gegen Hooges Gebiet (nur zur Kenntnis)"
set "C=%PY% tools\vergleich.py D:\Daten\HalligHooge\gebiet\rauheit %PR%\rauheit"
call :lauf
popd

rem ---------------------------------------------------------------- 3 OpenStreetMap aus dem Auszug
set "L=%ST%\Status_U2b1_3.txt"
set "N=3 OpenStreetMap neu aus dem Geofabrik-Auszug"
pushd "%SY%"
set "C=%PY% tools\kartenmaterial\kartenmaterial.py osm-pbf --gebiet sylt_szene --ziel %DS%"
call :lauf
set "X3=%E%"
popd
if not "%E%"=="0" goto :abbruch

rem ---------------------------------------------------------------- 4 Aufbereitung Sylt
set "L=%ST%\Status_U2b1_4.txt"
set "N=4 Aufbereitung Sylt: gelaende, bauwerke, rauheit, grob, schliessen, backen"
pushd "%RE%"
set "C=java %U% -Xmx8g -cp dist\Renderer.jar com.dan.aufbereitung.Aufbereitung "%SY%\gebiet\Sylt.rezept" --schritte gelaende,bauwerke,rauheit,grob,schliessen,backen"
call :lauf
set "X4=%E%"
popd
if not "%E%"=="0" goto :abbruch

rem ---------------------------------------------------------------- 5, 6 Pruefung
pushd "%SY%"
set "L=%ST%\Status_U2b1_5.txt"
set "N=5 U2Profile: Gelaende gegen v1.0"
set "C=java %U% -Djava.awt.headless=true -Xmx4g -cp "%RE%\dist\Renderer.jar;tools\klassen" U2Profile %DS%\gebiet daten\kliff\kante.csv docs\status\Status_U2b1_profil.png"
call :lauf
set "X5=%E%"
set "L=%ST%\Status_U2b1_6.txt"
set "N=6 U2Klassen: Klassen, Kliff, nasser Strand"
set "C=java %U% -Djava.awt.headless=true -Xmx4g -cp "%RE%\dist\Renderer.jar;tools\klassen" U2Klassen %DS%\gebiet daten\kliff\kante.csv docs\status\Status_U2b1"
call :lauf
set "X6=%E%"
popd

if "%X2%"=="0" rmdir /s /q "%DS%\_probe"
>>"%UE%" echo.
>>"%UE%" echo Exit: 2 Hooge alt gegen neu %X2%, 3 osm-pbf %X3%, 4 Aufbereitung %X4%, 5 U2Profile %X5%, 6 U2Klassen %X6%
>>"%UE%" echo --- 2 Hooge
findstr /C:"Dateien" /C:"je Klasse" /C:"verschieden:" /C:"nur in" "%ST%\Status_U2b1_2.txt" >>"%UE%"
>>"%UE%" echo --- 3 osm-pbf
findstr /C:"Ausschnitt" /C:"Fehler" /C:"Error" "%ST%\Status_U2b1_3.txt" >>"%UE%"
>>"%UE%" echo --- 4 Aufbereitung
findstr /C:"OSM:" /C:"Land:" /C:"Linien aus OSM" /C:"Kanten:" /C:"je Klasse" /C:"weitere Klassen" /C:"Karte " /C:"Band der" /C:"Sonde " /C:"Schritt " /C:"Fertig in" "%ST%\Status_U2b1_4.txt" >>"%UE%"
>>"%UE%" echo --- 5 U2Profile
findstr /C:"  ok " /C:"FEHLT" /C:"fsteine" "%ST%\Status_U2b1_5.txt" >>"%UE%"
>>"%UE%" echo --- 6 U2Klassen
findstr /C:"  ok " /C:"FEHLT" /C:"info" /C:"fsteine" "%ST%\Status_U2b1_6.txt" >>"%UE%"
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo.
echo Lauf U2b1 fertig. Zusammenfassung: %UE%
timeout /t 30 >nul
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
