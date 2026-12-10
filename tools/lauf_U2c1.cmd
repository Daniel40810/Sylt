@echo off
rem Sylt 2, Lauf U2c1 (Sylt Werkbuch 2, Abschnitt 9, U2c; F34 A bis F38 A): Tide, Pegel, Antrieb, Wind, Seegang, Luft, Boee, Sediment.
rem Vorher: tools\lauf_U2c0.cmd (ERA5 in D:\Daten\Sylt\wetter).
rem 0 HalligHooge schliessen; das Renderer.jar von vorher sichern (Sylt\_transfer\Renderer_vor_U2c.jar, nur beim ersten Mal);
rem 1 bauen.cmd von HalligHooge: Renderer (Korn: feste Klassen aus sediment.fest), Steuerhaus, HalligHooge, Abbild;
rem 2 Hooge unveraendert? Schritt sediment mit Hooges Rezept in einen Probeordner, einmal mit dem alten, einmal mit dem
rem   neuen Jar, Datei fuer Datei verglichen, dazu neu gegen Hooges Gebiet. Hooges Gebiet selbst wird nur gelesen.
rem 3 Aufbereitung fuer Sylt: vorgabe, eot20, pegel, antrieb, wind, seegang, luft, boee, sediment (Monat 202607);
rem 4 Zeitraeume 202610 und 201312: antrieb, seegang, luft, boee nach antrieb\<Zeitraum>;
rem 5 tools\u2c_pruefung.py: Sylt gegen Hooge (gleiche Gitter G0-G2), Pegel Kampen, Sediment.
rem Ausgaben: Sylt\docs\status\Status_U2c1_*.txt. Der Probeordner D:\Daten\Sylt\_probe (rund 0,7 GB) wird am Ende entfernt,
rem wenn der Vergleich stimmt. Erwartete Dauer: rund 15 min (EOT20 2,3 GB und EasyGSH 4,8 GB werden gelesen). Kein Netz.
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
set "ALT=%SY%\_transfer\Renderer_vor_U2c.jar"
set "U=-Dstdout.encoding=UTF-8 -Dstderr.encoding=UTF-8"
set "AB=com.dan.aufbereitung.Aufbereitung"
set "PY=python"
where python >nul 2>nul || set "PY=py"

set "UE=%ST%\Status_U2c1_.txt"
set "E=0"
set "X2=-" & set "X3=-" & set "X4a=-" & set "X4b=-" & set "X5=-"
>"%UE%" echo Lauf U2c1 (Sylt 2: Tide, Pegel, Antrieb, Wind, Seegang, Luft, Boee, Sediment), gestartet %DATE% %TIME%
for %%N in (0 1 2 3 4 5) do >"%ST%\Status_U2c1_%%N.txt" echo Status_U2c1_%%N
for %%Q in (era5_cds era5_cds_schub era5_cds_seegang era5_cds_luft era5_cds_boee) do (
  if not exist "%DS%\wetter\%%Q\202607.grib" (>>"%UE%" echo %DS%\wetter\%%Q\202607.grib fehlt - erst tools\lauf_U2c0.cmd & goto :abbruch)
)
if not exist "%DS%\gebiet\rauheit\klassen.txt" (>>"%UE%" echo %DS%\gebiet\rauheit fehlt & goto :abbruch)
if not exist "%SY%\_transfer" mkdir "%SY%\_transfer"

rem ---------------------------------------------------------------- 0 App schliessen, altes Jar sichern
set "L=%ST%\Status_U2c1_0.txt"
set "N=0 HalligHooge schliessen"
set "C=powershell -NoProfile -ExecutionPolicy Bypass -File "%HH%\tools\app_schliessen.ps1""
call :lauf
if not exist "%ALT%" copy /y "%RE%\dist\Renderer.jar" "%ALT%" >>"%L%" 2>&1
if not exist "%ALT%" (>>"%UE%" echo Das alte Renderer.jar liess sich nicht sichern & goto :abbruch)
for %%F in ("%ALT%") do >>"%UE%" echo Renderer.jar vorher: %%~zF Bytes  %%~tF

rem ---------------------------------------------------------------- 1 bauen
set "L=%ST%\Status_U2c1_1.txt"
set "N=1 bauen.cmd (Renderer, Steuerhaus, HalligHooge, Abbild)"
set "C=call "%HH%\tools\bauen.cmd" "%P%""
call :lauf
if not "%E%"=="0" goto :abbruch
for %%F in ("%RE%\dist\Renderer.jar") do >>"%UE%" echo Renderer.jar neu:     %%~zF Bytes  %%~tF

rem ---------------------------------------------------------------- 2 Hooge: sediment alt gegen neu
set "L=%ST%\Status_U2c1_2.txt"
if exist "%PR%" rmdir /s /q "%PR%"
mkdir "%PR%"
robocopy "%HG%\rauheit" "%PR%\rauheit" /E /NFL /NDL /NJH /NJS /NP >>"%L%" 2>&1
if errorlevel 8 (>>"%UE%" echo Hooges Rauheit liess sich nicht in den Probeordner kopieren & goto :abbruch)
pushd "%RE%"
set "N=2a Hooge, Schritt sediment mit dem alten Jar"
set "C=java %U% -Xmx12g -cp "%ALT%" %AB% "%HH%\gebiet\Hooge.rezept" --schritte sediment --ziel %PR%"
call :lauf
if not "%E%"=="0" (popd & goto :abbruch)
move "%PR%\sediment" "%PR%\sediment_alt" >>"%L%" 2>&1
set "N=2b Hooge, Schritt sediment mit dem neuen Jar"
set "C=java %U% -Xmx12g -cp dist\Renderer.jar %AB% "%HH%\gebiet\Hooge.rezept" --schritte sediment --ziel %PR%"
call :lauf
popd
if not "%E%"=="0" goto :abbruch
pushd "%SY%"
set "X2=0"
call :vergleich "%PR%\sediment_alt" "%PR%\sediment" "alt gegen neu"
call :vergleich "%HG%\sediment" "%PR%\sediment" "Hooges Gebiet gegen neu"
popd

rem ---------------------------------------------------------------- 3 Aufbereitung Sylt (Monat 202607)
set "L=%ST%\Status_U2c1_3.txt"
set "N=3 Aufbereitung Sylt: vorgabe, eot20, pegel, antrieb, wind, seegang, luft, boee, sediment"
pushd "%RE%"
set "C=java %U% -Xmx12g -cp dist\Renderer.jar %AB% "%SY%\gebiet\Sylt.rezept" --schritte vorgabe,eot20,pegel,antrieb,wind,seegang,luft,boee,sediment"
call :lauf
set "X3=%E%"
popd
if not "%E%"=="0" goto :abbruch

rem ---------------------------------------------------------------- 4 Zeitraeume
set "L=%ST%\Status_U2c1_4.txt"
pushd "%RE%"
set "N=4a Zeitraum 202610: antrieb, seegang, luft, boee"
set "C=java %U% -Xmx12g -cp dist\Renderer.jar %AB% "%SY%\gebiet\Sylt.rezept" --schritte antrieb,seegang,luft,boee --antrieb.zeitraum 202610"
call :lauf
set "X4a=%E%"
set "N=4b Zeitraum 201312: antrieb, seegang, luft, boee"
set "C=java %U% -Xmx12g -cp dist\Renderer.jar %AB% "%SY%\gebiet\Sylt.rezept" --schritte antrieb,seegang,luft,boee --antrieb.zeitraum 201312"
call :lauf
set "X4b=%E%"
popd

rem ---------------------------------------------------------------- 5 Pruefung
set "L=%ST%\Status_U2c1_5.txt"
set "N=5 u2c_pruefung.py"
pushd "%SY%"
set "C=%PY% tools\u2c_pruefung.py %DS%\gebiet %HG%"
call :lauf
set "X5=%E%"
popd

if "%X2%"=="0" rmdir /s /q "%DS%\_probe"
>>"%UE%" echo.
>>"%UE%" echo Exit: 2 Hooge alt gegen neu %X2%, 3 Aufbereitung %X3%, 4 Zeitraeume %X4a% / %X4b%, 5 Pruefung %X5%
>>"%UE%" echo --- 2 Hooge
findstr /C:"Dateien" /C:"verschieden:" /C:"fest:" "%ST%\Status_U2c1_2.txt" >>"%UE%"
>>"%UE%" echo --- 3 Aufbereitung
findstr /C:"Schritt " /C:"pegel " /C:"Pegel" /C:"fest:" /C:"d50:" /C:"geschrieben" /C:"Fertig in" "%ST%\Status_U2c1_3.txt" >>"%UE%"
>>"%UE%" echo --- 4 Zeitraeume
findstr /C:"geschrieben" /C:"Fertig in" "%ST%\Status_U2c1_4.txt" >>"%UE%"
>>"%UE%" echo --- 5 Pruefung
findstr /C:"  ok " /C:"FEHLT" /C:"info" /C:"fsteine" "%ST%\Status_U2c1_5.txt" >>"%UE%"
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo.
echo Lauf U2c1 fertig. Zusammenfassung: %UE%
timeout /t 30 >nul
goto :eof

:vergleich
set "N=2c Vergleich %~3"
set "C=%PY% tools\vergleich.py %1 %2"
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
