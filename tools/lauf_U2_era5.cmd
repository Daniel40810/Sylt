@echo off
rem Sylt 2, Abruf von ERA5 fuer den Sommerabend (Sylt Werkbuch 2, U2, F22 A): Juli 2026 aus dem Climate Data Store.
rem Vier Abrufe (Wind und Druck, Schubspannung, Seegang, Luft) nach D:\Daten\Sylt\wetter\era5_cds*\202607.grib.
rem Braucht das Netz und den Schluessel in %USERPROFILE%\.cdsapirc (wie bei HalligHooge). Der Dienst reiht Abrufe ein:
rem das kann Minuten oder Stunden dauern. Kann jederzeit laufen, auch neben anderem; abgebrochene Dateien werden fortgesetzt.
rem Gebraucht werden die Dateien erst fuer U2c und U4. Ausgabe: Sylt\docs\status\Status_U2_era5.txt.
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0.."
set "ST=%CD%\docs\status"
set "PY=python"
where python >nul 2>nul || set "PY=py"
set "L=%ST%\Status_U2_era5.txt"
>"%L%" echo Abruf ERA5 202607 fuer Sylt, gestartet %DATE% %TIME%
for %%Q in (era5_cds era5_cds_schub era5_cds_seegang era5_cds_luft) do call :hole %%Q
>>"%L%" echo.
>>"%L%" echo ENDE %DATE% %TIME%
dir /s /b "D:\Daten\Sylt\wetter\*.grib" >>"%L%" 2>&1
echo Abruf fertig. Protokoll: %L%
timeout /t 30 >nul
goto :eof

:hole
echo [%DATE% %TIME%] Start  %1
>>"%L%" echo.
>>"%L%" echo [%DATE% %TIME%] Start  %1
%PY% tools\kartenmaterial\kartenmaterial.py laden --quellen %1 --monate 202607 --ziel D:\Daten\Sylt >>"%L%" 2>&1
set "EE=%ERRORLEVEL%"
>>"%L%" echo [%DATE% %TIME%] Ende   %1  - Exit %EE%
echo [%DATE% %TIME%] Ende   %1  - Exit %EE%
goto :eof
