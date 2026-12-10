@echo off
rem Sylt 2, Lauf U2b2 (Sylt Werkbuch 2, Abschnitt 9, U2b): Luftbild, Haeuser, Gestalt, Gehoelz (F28 A bis F31 A).
rem 0 HalligHooge schliessen; das Renderer.jar von vorher sichern (Sylt\_transfer\Renderer_vor_U2b2.jar, nur beim ersten Mal);
rem 1 bauen.cmd von HalligHooge: Renderer (Luftbild, Gestaltkarte, Boden, Aufbereitung), Steuerhaus, HalligHooge, Abbild;
rem 2 Hooge unveraendert? Schritte luftbild und gestalt mit Hooges Rezept in einen Probeordner, einmal mit dem alten,
rem   einmal mit dem neuen Jar, dann Datei fuer Datei verglichen. Hooges Gebiet selbst wird nur gelesen.
rem 3 Aufbereitung fuer Sylt: luftbild, gebaeude, gestalt, gehoelz nach D:\Daten\Sylt\gebiet
rem   (DOP20 und bDOM aus D:\Daten\Sylt, Sentinel-2 aus D:\Daten\HalligHooge, LoD2 aus D:\Daten\LOD2);
rem 4 tools\u2b2_pruefung.py: Albedo je Klasse, Haeuser gegen v1.0, Gestalt, Gehoelz.
rem Ausgaben: Sylt\docs\status\Status_U2b2_*.txt. Der Probeordner D:\Daten\Sylt\_probe (rund 3 GB) wird am Ende entfernt,
rem wenn der Vergleich stimmt. Erwartete Dauer: rund 25 min (94 Kacheln DOP20 zu je 100 MB werden gelesen). Kein Netz.
setlocal EnableExtensions
chcp 65001 >nul
set "PYTHONIOENCODING=utf-8"
cd /d "%~dp0.."

set "P=C:\Users\Dan40810\Documents\NetBeansProjects"
set "SY=%P%\Sylt"
set "RE=%P%\Renderer"
set "HH=%P%\HalligHooge"
set "ST=%SY%\docs\status"
set "DS=D:\Daten\Sylt"
set "HG=D:\Daten\HalligHooge\gebiet"
set "PR=%DS%\_probe\hooge"
set "ALT=%SY%\_transfer\Renderer_vor_U2b2.jar"
set "U=-Dstdout.encoding=UTF-8 -Dstderr.encoding=UTF-8"
set "PY=python"
where python >nul 2>nul || set "PY=py"

set "UE=%ST%\Status_U2b2_.txt"
set "E=0"
set "X2=-" & set "X3=-" & set "X4=-"
>"%UE%" echo Lauf U2b2 (Sylt 2: Luftbild, Haeuser, Gestalt, Gehoelz), gestartet %DATE% %TIME%
for %%N in (0 1 2 3 4) do >"%ST%\Status_U2b2_%%N.txt" echo Status_U2b2_%%N
if not exist "D:\Daten\LOD2" (>>"%UE%" echo D:\Daten\LOD2 fehlt - dort liegen die Kacheln des LoD2 fuer Sylt & goto :abbruch)
if not exist "%DS%\gebiet\rauheit\klassen.txt" (>>"%UE%" echo %DS%\gebiet\rauheit fehlt - erst lauf_U2b1.cmd & goto :abbruch)
if not exist "%SY%\_transfer" mkdir "%SY%\_transfer"

rem ---------------------------------------------------------------- 0 App schliessen, altes Jar sichern
set "L=%ST%\Status_U2b2_0.txt"
set "N=0 HalligHooge schliessen"
set "C=powershell -NoProfile -ExecutionPolicy Bypass -File "%HH%\tools\app_schliessen.ps1""
call :lauf
if not exist "%ALT%" copy /y "%RE%\dist\Renderer.jar" "%ALT%" >>"%L%" 2>&1
if not exist "%ALT%" (>>"%UE%" echo Das alte Renderer.jar liess sich nicht sichern & goto :abbruch)
for %%F in ("%ALT%") do >>"%UE%" echo Renderer.jar vorher: %%~zF Bytes  %%~tF

rem ---------------------------------------------------------------- 1 bauen
set "L=%ST%\Status_U2b2_1.txt"
set "N=1 bauen.cmd (Renderer, Steuerhaus, HalligHooge, Abbild)"
set "C=call "%HH%\tools\bauen.cmd" "%P%""
call :lauf
if not "%E%"=="0" goto :abbruch
for %%F in ("%RE%\dist\Renderer.jar") do >>"%UE%" echo Renderer.jar neu:     %%~zF Bytes  %%~tF

rem ---------------------------------------------------------------- 2 Hooge: altes gegen neues Jar
set "L=%ST%\Status_U2b2_2.txt"
if exist "%PR%" rmdir /s /q "%PR%"
mkdir "%PR%"
robocopy "%HG%\gelaende" "%PR%\gelaende" /E /NFL /NDL /NJH /NJS /NP >>"%L%" 2>&1
if errorlevel 8 (>>"%UE%" echo Hooges Gelaende liess sich nicht in den Probeordner kopieren & goto :abbruch)
robocopy "%HG%\rauheit" "%PR%\rauheit" /E /NFL /NDL /NJH /NJS /NP >>"%L%" 2>&1
if errorlevel 8 (>>"%UE%" echo Hooges Rauheit liess sich nicht in den Probeordner kopieren & goto :abbruch)
pushd "%RE%"
set "N=2a Hooge, Schritte luftbild und gestalt mit dem alten Jar"
set "C=java %U% -Xmx12g -cp "%ALT%" com.dan.aufbereitung.Aufbereitung "%HH%\gebiet\Hooge.rezept" --schritte luftbild,gestalt --ziel %PR%"
call :lauf
if not "%E%"=="0" (popd & goto :abbruch)
for %%D in (luftbild gestalt bau) do move "%PR%\%%D" "%PR%\%%D_alt" >>"%L%" 2>&1
set "N=2b Hooge, Schritte luftbild und gestalt mit dem neuen Jar"
set "C=java %U% -Xmx12g -cp dist\Renderer.jar com.dan.aufbereitung.Aufbereitung "%HH%\gebiet\Hooge.rezept" --schritte luftbild,gestalt --ziel %PR%"
call :lauf
popd
if not "%E%"=="0" goto :abbruch
pushd "%SY%"
set "X2=0"
for %%D in (luftbild gestalt bau) do call :vergleich %%D
popd

rem ---------------------------------------------------------------- 3 Aufbereitung Sylt
set "L=%ST%\Status_U2b2_3.txt"
set "N=3 Aufbereitung Sylt: luftbild, gebaeude, gestalt, gehoelz"
pushd "%RE%"
set "C=java %U% -Xmx12g -cp dist\Renderer.jar com.dan.aufbereitung.Aufbereitung "%SY%\gebiet\Sylt.rezept" --schritte luftbild,gebaeude,gestalt,gehoelz"
call :lauf
set "X3=%E%"
popd
if not "%E%"=="0" goto :abbruch

rem ---------------------------------------------------------------- 4 Pruefung
set "L=%ST%\Status_U2b2_4.txt"
set "N=4 u2b2_pruefung.py"
pushd "%SY%"
set "C=%PY% tools\u2b2_pruefung.py %DS%\gebiet"
call :lauf
set "X4=%E%"
popd

if "%X2%"=="0" rmdir /s /q "%DS%\_probe"
>>"%UE%" echo.
>>"%UE%" echo Exit: 2 Hooge alt gegen neu %X2%, 3 Aufbereitung %X3%, 4 Pruefung %X4%
>>"%UE%" echo --- 2 Hooge
findstr /C:"Dateien" /C:"Paare" /C:"Kacheln zu" /C:"verschieden:" /C:"nur in" "%ST%\Status_U2b2_2.txt" >>"%UE%"
>>"%UE%" echo --- 3 Aufbereitung
findstr /C:"DOP20" /C:"Eichklassen" /C:"Paare" /C:"Albedo trocken" /C:"CityGML" /C:"aus " /C:"Kacheln zu" /C:"Kacheln, " /C:"Schritt " /C:"Fertig in" "%ST%\Status_U2b2_3.txt" >>"%UE%"
>>"%UE%" echo --- 4 Pruefung
findstr /C:"  ok " /C:"FEHLT" /C:"info" /C:"fsteine" "%ST%\Status_U2b2_4.txt" >>"%UE%"
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo.
echo Lauf U2b2 fertig. Zusammenfassung: %UE%
timeout /t 30 >nul
goto :eof

:vergleich
set "N=2c Vergleich %1 alt gegen neu"
set "C=%PY% tools\vergleich.py %PR%\%1_alt %PR%\%1"
call :lauf
if not "%E%"=="0" set "X2=%E%"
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
