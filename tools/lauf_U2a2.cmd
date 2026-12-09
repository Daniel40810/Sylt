@echo off
rem Sylt 2, Nachlauf U2a2 (Sylt Werkbuch 2, Abschnitt 9, U2; F25 A): OpenStreetMap neu aus dem Geofabrik-Auszug schneiden
rem (Loecher bleiben Loecher, echte Nummern, Datum des Auszugs), damit neu backen und pruefen. Braucht kein Netz.
rem 1 kartenmaterial.py osm-pbf: D:\Daten\Sylt\vektor\osm_szene\osm_szene.json wird ersetzt (braucht ogr2ogr im Pfad);
rem 2 Aufbereitung wie in U2a: gelaende, bauwerke, rauheit, grob, schliessen, backen nach D:\Daten\Sylt\gebiet;
rem 3 U2Profile aus tools\klassen (das java im Pfad hat keinen Uebersetzer), Bild docs\status\Status_U2a2.png.
rem Ausgaben: Sylt\docs\status\Status_U2a2_*.txt. Erwartete Dauer: rund 4 min.
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0.."

set "P=C:\Users\Dan40810\Documents\NetBeansProjects"
set "SY=%P%\Sylt"
set "RE=%P%\Renderer"
set "ST=%SY%\docs\status"
set "DS=D:\Daten\Sylt"
set "U=-Dstdout.encoding=UTF-8 -Dstderr.encoding=UTF-8"
set "PY=python"
where python >nul 2>nul || set "PY=py"

set "UE=%ST%\Status_U2a2_.txt"
set "E=0"
set "X1=-"
set "X2=-"
set "X3=-"
>"%UE%" echo Nachlauf U2a2 (Sylt 2: OpenStreetMap aus dem Auszug, neu backen), gestartet %DATE% %TIME%
for %%N in (1 2 3) do >"%ST%\Status_U2a2_%%N.txt" echo Status_U2a2_%%N
if not exist "%DS%\vektor\osm_pbf\schleswig-holstein-latest.osm.pbf" (>>"%UE%" echo Der Geofabrik-Auszug fehlt unter %DS%\vektor\osm_pbf & goto :abbruch)
where ogr2ogr >>"%UE%" 2>&1
ogr2ogr --version >>"%UE%" 2>&1
java -version >>"%UE%" 2>&1
where java >>"%UE%" 2>&1

rem ---------------------------------------------------------------- 1 OpenStreetMap aus dem Auszug
set "L=%ST%\Status_U2a2_1.txt"
set "N=1 OpenStreetMap neu aus dem Geofabrik-Auszug"
pushd "%SY%"
set "C=%PY% tools\kartenmaterial\kartenmaterial.py osm-pbf --gebiet sylt_szene --ziel %DS%"
call :lauf
set "X1=%E%"
popd
if not "%E%"=="0" goto :abbruch
for %%F in ("%DS%\vektor\osm_szene\osm_szene.json") do >>"%UE%" echo osm_szene.json  %%~zF Bytes  %%~tF

rem ---------------------------------------------------------------- 2 Aufbereitung
set "L=%ST%\Status_U2a2_2.txt"
set "N=2 Aufbereitung: gelaende, bauwerke, rauheit, grob, schliessen, backen"
pushd "%RE%"
set "C=java %U% -Xmx8g -cp dist\Renderer.jar com.dan.aufbereitung.Aufbereitung "%SY%\gebiet\Sylt.rezept" --schritte gelaende,bauwerke,rauheit,grob,schliessen,backen"
call :lauf
set "X2=%E%"
popd
if not "%E%"=="0" goto :abbruch

rem ---------------------------------------------------------------- 3 Pruefung gegen v1.0
set "L=%ST%\Status_U2a2_3.txt"
set "N=3 U2Profile: Stapel gegen kante.csv und die Querprofile von v1.0"
pushd "%SY%"
set "C=java %U% -Djava.awt.headless=true -Xmx4g -cp "%RE%\dist\Renderer.jar;tools\klassen" U2Profile %DS%\gebiet daten\kliff\kante.csv docs\status\Status_U2a2.png"
call :lauf
set "X3=%E%"
popd

>>"%UE%" echo.
>>"%UE%" echo Exit: 1 osm-pbf %X1%, 2 Aufbereitung %X2%, 3 U2Profile %X3%
>>"%UE%" echo --- 1 osm-pbf
findstr /C:"Ausschnitt" /C:"Fehler" /C:"Error" "%ST%\Status_U2a2_1.txt" >>"%UE%"
>>"%UE%" echo --- 2 Aufbereitung
findstr /C:"OSM:" /C:"Land:" /C:"Stapel:" /C:"Linien aus OSM" /C:"cken zwischen" /C:"Kanten:" /C:"je Klasse" /C:"Sonde " /C:"Schritt " /C:"Fertig in" "%ST%\Status_U2a2_2.txt" >>"%UE%"
>>"%UE%" echo --- 3 U2Profile
findstr /C:"  ok " /C:"FEHLT" /C:"info" /C:"fsteine" "%ST%\Status_U2a2_3.txt" >>"%UE%"
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo.
echo Nachlauf U2a2 fertig. Zusammenfassung: %UE%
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
