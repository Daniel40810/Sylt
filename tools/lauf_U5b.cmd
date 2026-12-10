@echo off
rem Sylt 2, Probe U5b: Oktober mit Zeitraffer 30 (src\szenen\Sylt_probe.szenen), 150 s, Aufnahme nach 140 s (Tageslicht):
rem steht die Flaeche des Seegangs im Sturm, und wie sieht die See dann aus? Ausgaben: docs\status\U5b_*.png, Status_U5b_*.txt.
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0.."
set "ST=%CD%\docs\status"
set "PS=powershell -NoProfile -ExecutionPolicy Bypass -File"
set "UE=%ST%\Status_U5b_.txt"
>"%UE%" echo Probe U5b, gestartet %DATE% %TIME%
for %%A in (spuelsaum am_kliff) do (
  >>"%UE%" echo [%DATE% %TIME%] Start %%A
  %PS% "%CD%\tools\u3_probe.ps1" -Szenario oktober -Ansicht %%A -Sekunden 150 -Aufnahme 140 -Bild "%ST%\U5b_oktober_%%A.png" -Log "%ST%\Status_U5b_%%A.txt" -Weitere "--szenen src\szenen\Sylt_probe.szenen" >>"%UE%" 2>&1
  findstr /C:"fstein 4" "%ST%\Status_U5b_%%A.txt" >>"%UE%" 2>nul
)
>>"%UE%" echo ENDE %DATE% %TIME%
