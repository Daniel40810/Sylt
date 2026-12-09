@echo off
rem Sylt 2, Lauf U2a (Sylt Werkbuch 2, Abschnitt 9, U2): Gebiet, erster Teil - Quellen, Gitterkette, Grund und Land.
rem 1 OpenStreetMap fuer die Szene laden (Overpass, braucht das Netz): D:\Daten\Sylt\vektor\osm_szene\osm_szene.json;
rem 2 Aufbereitung im Renderer mit gebiet\Sylt.rezept: gelaende, bauwerke, rauheit, grob, schliessen, backen
rem   nach D:\Daten\Sylt\gebiet (entpackt dazu einmal TrilaWatt, 1,8 GB, nach gebiet\quellen);
rem 3 U2Profile: der Stapel gegen kante.csv und die Querprofile von v1.0, Bild docs\status\Status_U2a.png.
rem   Laeuft aus tools\klassen\U2Profile.class (uebersetzt mit javac 21 aus tools\U2Profile.java): das java im Pfad
rem   hat keinen Uebersetzer (Lauf vom 09.12.2026 17:49, "Module jdk.compiler not in boot Layer").
rem Gebaut wird nichts; Renderer\dist\Renderer.jar laeuft, wie es ist. HalligHooge und seine Daten werden nur gelesen.
rem Ausgaben: Sylt\docs\status\Status_U2a_*.txt, Status_U2a.png; D:\Daten\Sylt\gebiet, D:\Daten\Sylt\vektor.
rem Erwartete Dauer: rund 10 min (bei Hooge brauchte die Aufbereitung 3 min; dazu Overpass und das Entpacken).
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

set "UE=%ST%\Status_U2a_.txt"
set "E=0"
set "X3=-"
>"%UE%" echo Lauf U2a (Sylt 2: Gebiet, Gelaende und Gitterkette), gestartet %DATE% %TIME%
for %%N in (1 2 3) do >"%ST%\Status_U2a_%%N.txt" echo Status_U2a_%%N
if not exist "D:\Daten\HalligHooge\bathymetrie\trilawatt_topographie\2021\topography_2021_ger.zip" (>>"%UE%" echo TrilaWatt fehlt unter D:\Daten\HalligHooge & goto :abbruch)
if not exist "%DS%\DGM1" (>>"%UE%" echo %DS%\DGM1 fehlt & goto :abbruch)

rem ---------------------------------------------------------------- 1 OpenStreetMap
set "L=%ST%\Status_U2a_1.txt"
set "N=1 OpenStreetMap der Szene laden"
pushd "%SY%"
set "C=%PY% tools\kartenmaterial\kartenmaterial.py laden --quellen osm_szene --gebiet sylt_szene --ziel %DS%"
call :lauf
popd
if not exist "%DS%\vektor\osm_szene\osm_szene.json" (>>"%UE%" echo osm_szene.json fehlt nach dem Laden - siehe Status_U2a_1.txt & goto :abbruch)
for %%F in ("%DS%\vektor\osm_szene\osm_szene.json") do >>"%UE%" echo osm_szene.json  %%~zF Bytes  %%~tF

rem ---------------------------------------------------------------- 2 Aufbereitung
set "L=%ST%\Status_U2a_2.txt"
set "N=2 Aufbereitung: gelaende, bauwerke, rauheit, grob, schliessen, backen"
pushd "%RE%"
set "C=java %U% -Xmx8g -cp dist\Renderer.jar com.dan.aufbereitung.Aufbereitung "%SY%\gebiet\Sylt.rezept" --schritte gelaende,bauwerke,rauheit,grob,schliessen,backen"
call :lauf
popd
if not "%E%"=="0" goto :abbruch

rem ---------------------------------------------------------------- 3 Pruefung gegen v1.0
set "L=%ST%\Status_U2a_3.txt"
set "N=3 U2Profile: Stapel gegen kante.csv und die Querprofile von v1.0"
pushd "%SY%"
set "C=java %U% -Djava.awt.headless=true -Xmx4g -cp "%RE%\dist\Renderer.jar;tools\klassen" U2Profile %DS%\gebiet daten\kliff\kante.csv docs\status\Status_U2a.png"
call :lauf
set "X3=%E%"
popd

>>"%UE%" echo.
>>"%UE%" echo Exit: 1 OpenStreetMap (Datei da), 2 Aufbereitung 0, 3 U2Profile %X3%
>>"%UE%" echo --- 2 Aufbereitung
findstr /C:"Kette:" /C:"Land:" /C:"Stapel:" /C:"Linien aus OSM" /C:"cken zwischen" /C:"Kanten:" /C:"je Klasse" /C:"Sonde " /C:"geschlossen (Anteil" /C:"Schritt " /C:"Fertig in" "%ST%\Status_U2a_2.txt" >>"%UE%"
>>"%UE%" echo --- 3 U2Profile
findstr /C:"  ok " /C:"FEHLT" /C:"info" /C:"fsteine" "%ST%\Status_U2a_3.txt" >>"%UE%"
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo.
echo Lauf U2a fertig. Zusammenfassung: %UE%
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
