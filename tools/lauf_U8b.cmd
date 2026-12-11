@echo off
rem Sylt 2, Lauf U8b: Xaver in der App (Archiv aus U8a), kurz vor dem Scheitel, Zeitraffer 1 (Sylt_echt.szenen).
rem Ohne Bau. Vier Bilder: Am Kliff, Kliffkante, Spuelsaum, See mit tiefem Auge. Ausgaben: docs\status\Status_U8b_*.txt, U8b_*.png. Rund 8 min.
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0.."
set "P=C:\Users\Dan40810\Documents\NetBeansProjects"
set "SY=%CD%"
set "HH=%P%\HalligHooge"
set "ST=%SY%\docs\status"
set "ANT=ant"
where ant >nul 2>nul || set "ANT=C:\Program Files\Apache NetBeans\extide\ant\bin\ant.bat"
set "PS=powershell -NoProfile -ExecutionPolicy Bypass -File"
set "UE=%ST%\Status_U8b_.txt"
set "E=0"
set "PROT=-Dlauf.bildprotokoll=70 -Dseegang.protokoll=an"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U8b (Sylt 2: Xaver in der App), gestartet %DATE% %TIME%

set "L=%ST%\Status_U8b_0.txt"
>"%L%" echo Status_U8b_0
set "N=0a Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf
set "N=0b HalligHooge schliessen"
set "C=%PS% "%HH%\tools\app_schliessen.ps1""
call :lauf

set "L=%ST%\Status_U8b_2.txt"
>"%L%" echo Status_U8b_2
call :bild am_kliff am_kliff Sylt_echt.szenen 120 110
call :bild kliffkante kliffkante Sylt_echt.szenen 90 82
call :bild spuelsaum spuelsaum Sylt_echt.szenen 90 82
call :bild see_tief_auge see_tief_auge Sylt_echt.szenen 90 82

>>"%UE%" echo --- Bilder/s
for %%F in ("%ST%\Status_U8b_bild_*.txt") do (
  >>"%UE%" echo [%%~nF]
  findstr /C:"fstein 4" /C:"Fehler" "%%F" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo Lauf U8b fertig. Zusammenfassung: %UE%
timeout /t 20 >nul
goto :eof

:bild
call :stopp || exit /b 1
set "N=2 App xaver, %1"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario xaver -Ansicht %2 -Sekunden %4 -Aufnahme %5 -Bild "%ST%\U8b_%1.png" -Log "%ST%\Status_U8b_bild_%1.txt" -Weitere "--szenen src\szenen\%3""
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
