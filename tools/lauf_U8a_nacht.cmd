@echo off
rem Sylt 2, Nachtlauf U8a: Xaver (03.12.2013 06 UTC bis 06.12. 18 UTC, abgelegt ab 05.12. 06 UTC) mit tools\klassen\U4Lauf,
rem danach der Nachlauf von Stroemung und Seegang (sonst keine Flaeche des Seegangs, vgl. U5c). Rund 5 bis 6 h.
rem Wartet, bis Lauf U9b fertig ist UND es 22 Uhr ist. Abbrechen: Fenster schliessen (vor 22 Uhr geschieht nichts).
rem Das abgebrochene Teilarchiv vom 10.12. (14:58) wird nach daten\_u4\archiv_xaver_abgebrochen umbenannt.
rem Ausgaben: docs\status\Status_U8a_*.txt.
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0.."
set "ST=%CD%\docs\status"
set "U=-Dstdout.encoding=UTF-8 -Dstderr.encoding=UTF-8"
set "CP=lib\Renderer.jar;lib\lwjgl\*"
set "UE=%ST%\Status_U8a_.txt"
>"%UE%" echo Nachtlauf U8a (Xaver mit Nachlauf), gestartet %DATE% %TIME%
>>"%UE%" echo [%DATE% %TIME%] warte auf das Ende von U9b und auf 22 Uhr
:warte
findstr /C:"ENDE " /C:"ABBRUCH " "%ST%\Status_U9b_.txt" >nul 2>nul || goto :schlafe
set "H=%TIME:~0,2%"
set /a "H=1%H: =0% - 100"
if %H% GEQ 22 goto :los
:schlafe
timeout /t 120 /nobreak >nul
goto :warte
:los
>>"%UE%" echo [%DATE% %TIME%] los
if exist "STOPP_NACHT.txt" (>>"%UE%" echo Angehalten: STOPP_NACHT.txt & goto :eof)
powershell -NoProfile -ExecutionPolicy Bypass -File "%CD%\tools\app_schliessen.ps1" >nul 2>&1
if exist "daten\_u4\archiv_xaver" if not exist "daten\_u4\archiv_xaver_abgebrochen" ren "daten\_u4\archiv_xaver" archiv_xaver_abgebrochen
>>"%UE%" echo [%DATE% %TIME%] Start Lauf Xaver
java %U% --enable-native-access=ALL-UNNAMED -Xmx16g -cp "tools\klassen;%CP%" U4Lauf --gebiet daten\gebiet --art xaver --archiv daten\_u4\archiv_xaver --start 2013-12-03T06:00:00Z --ab 2013-12-05T06:00:00Z --ende 2013-12-06T18:00:00Z >"%ST%\Status_U8a_lauf.txt" 2>&1
>>"%UE%" echo [%DATE% %TIME%] Ende Lauf Xaver - Exit %ERRORLEVEL%
>>"%UE%" echo [%DATE% %TIME%] Start Stroemung xaver
java %U% --enable-native-access=ALL-UNNAMED -Xmx16g -cp "%CP%" com.dan.lauf.demo.StroemungLauf --gebiet daten\gebiet --archive daten\_u4\archiv_xaver --attest U8a_Stroemung_xaver --probe >"%ST%\Status_U8a_stroemung.txt" 2>&1
>>"%UE%" echo [%DATE% %TIME%] Ende Stroemung xaver - Exit %ERRORLEVEL%
>>"%UE%" echo [%DATE% %TIME%] Start Seegang xaver
java %U% --enable-native-access=ALL-UNNAMED -Xmx16g -cp "%CP%" com.dan.lauf.demo.SeegangNachlaufLauf --gebiet daten\gebiet --archive daten\_u4\archiv_xaver --attest U8a_Seegang_xaver --probe >"%ST%\Status_U8a_seegang.txt" 2>&1
>>"%UE%" echo [%DATE% %TIME%] Ende Seegang xaver - Exit %ERRORLEVEL%
>>"%UE%" echo ENDE %DATE% %TIME%
