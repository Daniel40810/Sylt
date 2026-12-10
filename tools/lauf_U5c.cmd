@echo off
rem Sylt 2, Lauf U5c: der Nachlauf von Stroemung und Seegang zu den Archiven Sommerabend und Oktober (fehlte seit U4 -
rem ohne ihn baut die App keine Flaeche des Seegangs: keine Wellen, keine Brecher, kein Schaum). Danach drei Bilder.
rem Ausgaben: docs\status\Status_U5c_*.txt, U5c_*.png, Atteste U5c_*.md. Rund 20 bis 40 min, ohne Netz.
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0.."
set "ST=%CD%\docs\status"
set "U=-Dstdout.encoding=UTF-8 -Dstderr.encoding=UTF-8"
set "CP=lib\Renderer.jar;lib\lwjgl\*"
set "PS=powershell -NoProfile -ExecutionPolicy Bypass -File"
set "UE=%ST%\Status_U5c_.txt"
>"%UE%" echo Lauf U5c (Nachlauf Stroemung und Seegang), gestartet %DATE% %TIME%
%PS% "%CD%\tools\app_schliessen.ps1" >nul 2>&1
for %%A in (sommer oktober) do (
  >>"%UE%" echo [%DATE% %TIME%] Start Stroemung %%A
  java %U% --enable-native-access=ALL-UNNAMED -Xmx16g -cp "%CP%" com.dan.lauf.demo.StroemungLauf --gebiet daten\gebiet --archive daten\_u4\archiv_%%A --attest U5c_Stroemung_%%A --probe >"%ST%\Status_U5c_stroemung_%%A.txt" 2>&1
  >>"%UE%" echo [%DATE% %TIME%] Ende Stroemung %%A - Exit %ERRORLEVEL%
  >>"%UE%" echo [%DATE% %TIME%] Start Seegang %%A
  java %U% --enable-native-access=ALL-UNNAMED -Xmx16g -cp "%CP%" com.dan.lauf.demo.SeegangNachlaufLauf --gebiet daten\gebiet --archive daten\_u4\archiv_%%A --attest U5c_Seegang_%%A --probe >"%ST%\Status_U5c_seegang_%%A.txt" 2>&1
  >>"%UE%" echo [%DATE% %TIME%] Ende Seegang %%A - Exit %ERRORLEVEL%
)
for %%A in (spuelsaum am_kliff) do (
  >>"%UE%" echo [%DATE% %TIME%] Bild oktober %%A
  %PS% "%CD%\tools\u3_probe.ps1" -Szenario oktober -Ansicht %%A -Sekunden 150 -Aufnahme 140 -Bild "%ST%\U5c_oktober_%%A.png" -Log "%ST%\Status_U5c_bild_oktober_%%A.txt" -Weitere "--szenen src\szenen\Sylt_probe.szenen" >>"%UE%" 2>&1
  findstr /C:"fstein 4" "%ST%\Status_U5c_bild_oktober_%%A.txt" >>"%UE%" 2>nul
)
>>"%UE%" echo [%DATE% %TIME%] Bild sommerabend spuelsaum
%PS% "%CD%\tools\u3_probe.ps1" -Szenario sommerabend -Ansicht spuelsaum -Sekunden 90 -Aufnahme 80 -Bild "%ST%\U5c_sommerabend_spuelsaum.png" -Log "%ST%\Status_U5c_bild_sommerabend_spuelsaum.txt" >>"%UE%" 2>&1
findstr /C:"fstein 4" "%ST%\Status_U5c_bild_sommerabend_spuelsaum.txt" >>"%UE%" 2>nul
>>"%UE%" echo ENDE %DATE% %TIME%
