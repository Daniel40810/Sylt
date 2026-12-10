@echo off
rem Sylt 2, Lauf U2c0 (Sylt Werkbuch 2, Abschnitt 9, U2c; F34 A): ERA5 fuer Sylt nach D:\Daten\Sylt\wetter.
rem 1 Hooges GRIB fuer 10/2026 und 12/2013 kopieren (gleiches G0, also dieselben Dateien; Hooges Ordner wird nur gelesen);
rem 2 aus dem Climate Data Store laden: 07/2026 fuer Wind und Druck, Schub, Seegang, Luft, Boee; dazu Luft 12/2013 (Xaver).
rem Braucht das Netz und den Schluessel in %USERPROFILE%\.cdsapirc (wie bei HalligHooge). Der Dienst reiht Abrufe ein:
rem das kann Minuten oder Stunden dauern; ein neuer Start holt nur, was fehlt. Ersetzt tools\lauf_U2_era5.cmd.
rem Ausgabe: Sylt\docs\status\Status_U2c0.txt. Danach tools\lauf_U2c1.cmd.
setlocal EnableExtensions
chcp 65001 >nul
set "PYTHONIOENCODING=utf-8"
cd /d "%~dp0.."
set "ST=%CD%\docs\status"
set "HW=D:\Daten\HalligHooge\wetter"
set "SW=D:\Daten\Sylt\wetter"
set "PY=python"
where python >nul 2>nul || set "PY=py"
set "L=%ST%\Status_U2c0.txt"
>"%L%" echo Lauf U2c0 (ERA5 fuer Sylt), gestartet %DATE% %TIME%

rem ---------------------------------------------------------------- 1 kopieren
>>"%L%" echo.
>>"%L%" echo --- 1 Hooges GRIB kopieren
for %%Q in (era5_cds era5_cds_schub era5_cds_seegang era5_cds_luft era5_cds_boee) do (
  if not exist "%SW%\%%Q" mkdir "%SW%\%%Q"
  for %%M in (202610 201312) do (
    if exist "%HW%\%%Q\%%M.grib" (
      if not exist "%SW%\%%Q\%%M.grib" copy /y "%HW%\%%Q\%%M.grib" "%SW%\%%Q\%%M.grib" >nul
      >>"%L%" echo kopiert  %%Q\%%M.grib
    ) else (
      >>"%L%" echo bei Hooge nicht da: %%Q\%%M.grib
    )
  )
)

rem ---------------------------------------------------------------- 2 laden
>>"%L%" echo.
>>"%L%" echo --- 2 laden (Climate Data Store)
for %%Q in (era5_cds era5_cds_schub era5_cds_seegang era5_cds_luft era5_cds_boee) do call :hole %%Q 202607
call :hole era5_cds_luft 201312

rem ---------------------------------------------------------------- Bestand
>>"%L%" echo.
>>"%L%" echo --- Bestand in %SW% (Name, Bytes)
set "FEHLT=0"
for %%Q in (era5_cds era5_cds_schub era5_cds_seegang era5_cds_luft era5_cds_boee) do (
  for %%M in (202607 202610 201312) do (
    if exist "%SW%\%%Q\%%M.grib" (
      for %%F in ("%SW%\%%Q\%%M.grib") do >>"%L%" echo   da     %%Q\%%M.grib  %%~zF
    ) else (
      >>"%L%" echo   FEHLT  %%Q\%%M.grib
      set "FEHLT=1"
    )
  )
)
>>"%L%" echo.
if "%FEHLT%"=="0" (>>"%L%" echo Alle 15 Dateien da.) else (>>"%L%" echo Es fehlen Dateien - Lauf noch einmal starten; fertige werden nicht neu geladen.)
>>"%L%" echo ENDE %DATE% %TIME%
echo Lauf U2c0 fertig. Protokoll: %L%
timeout /t 30 >nul
goto :eof

:hole
if exist "%SW%\%1\%2.grib" (>>"%L%" echo schon da: %1\%2.grib & goto :eof)
echo [%DATE% %TIME%] Start  %1 %2
>>"%L%" echo.
>>"%L%" echo [%DATE% %TIME%] Start  %1 %2
%PY% tools\kartenmaterial\kartenmaterial.py laden --quellen %1 --monate %2 --ziel D:\Daten\Sylt >>"%L%" 2>&1
set "EE=%ERRORLEVEL%"
>>"%L%" echo [%DATE% %TIME%] Ende   %1 %2  - Exit %EE%
echo [%DATE% %TIME%] Ende   %1 %2  - Exit %EE%
goto :eof
