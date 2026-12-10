@echo off
rem Sylt 2, Lauf U5h (U5b-2): traegt das Netz die Wellen der Seegangsflaeche in der App? Kein Bau. Zwei Proben im
rem Oktober-Archiv in Echtzeit mit dem Auge ueber der See, 300 m vor der Wasserlinie: flach ueber dem Wasser schraeg
rem gegen die See (see_profil) und von 40 m Hoehe (see_oben). Ausgaben: docs\status\Status_U5h_*.txt, U5h_*.png. Rund 5 min.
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
set "UE=%ST%\Status_U5h_.txt"
set "E=0"
set "PROT=-Dlauf.bildprotokoll=70 -Dseegang.protokoll=an"
if exist "%~dp0STOPP.txt" del "%~dp0STOPP.txt"
>"%UE%" echo Lauf U5h (Sylt 2: Wellen im Netz, Auge ueber der See), gestartet %DATE% %TIME%

set "L=%ST%\Status_U5h_0.txt"
>"%L%" echo Status_U5h_0
set "N=0a Sylt schliessen"
set "C=%PS% "%SY%\tools\app_schliessen.ps1""
call :lauf
set "N=0b HalligHooge schliessen"
set "C=%PS% "%HH%\tools\app_schliessen.ps1""
call :lauf

set "L=%ST%\Status_U5h_2.txt"
>"%L%" echo Status_U5h_2
set "JAVA_TOOL_OPTIONS=%PROT%"
call :bild see_profil see_profil Sylt_echt.szenen 110 100
call :bild see_oben see_oben Sylt_echt.szenen 110 100
set "JAVA_TOOL_OPTIONS="

>>"%UE%" echo --- Bilder/s
for %%F in ("%ST%\Status_U5h_bild_*.txt") do (
  >>"%UE%" echo [%%~nF]
  findstr /C:"fstein 4" /C:"Fehler" "%%F" >>"%UE%" 2>nul
)
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo Lauf U5h fertig. Zusammenfassung: %UE%
timeout /t 20 >nul
goto :eof

:bild
call :stopp || exit /b 1
set "N=2 App oktober, %1"
set "C=%PS% "%SY%\tools\u3_probe.ps1" -Szenario oktober -Ansicht %2 -Sekunden %4 -Aufnahme %5 -Bild "%ST%\U5h_%1.png" -Log "%ST%\Status_U5h_bild_%1.txt" -Weitere "--szenen src\szenen\%3""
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
