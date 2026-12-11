@echo off
rem Sylt 2 - die App als Abbild mit eigener Java-Laufzeit (Sylt.exe) und eine Verknuepfung "Sylt 2" auf dem Desktop
rem (Sylt Werkbuch 2, U12; nach HalligHooge tools\abbild.cmd). Sylt klassisch und seine Startdateien bleiben, wie sie sind.
rem Aufruf:  tools\abbild.cmd [Version] [still]     Doppelklick: Version VER_VORGABE (unten), am Ende kurz warten.
rem   1 Abbild aus dist\Sylt.jar, dist\lib und src\szenen mit ..\Steuerhaus\tools\abbild.cmd (jpackage, JDK 21)
rem     nach dist\abbild\Sylt (die exe, app\ mit den Jars und szenen, runtime\);
rem   2 Verknuepfung "Sylt 2" auf dem Desktop auf die exe; eine vorhandene Verknuepfung gleichen Namens wird ersetzt.
rem Vorher bauen (ant jars jar). Die App muss geschlossen sein. Protokoll: docs\status\Status_Abbild.txt.
rem Findet abbild.cmd kein JDK fuer jpackage, vorher setzen:  set "JDK=C:\Program Files\Java\jdk-21"
setlocal EnableExtensions
set "VER_VORGABE=2.0.0"
set "VER=%~1"
if "%VER%"=="" set "VER=%VER_VORGABE%"
set "STILL="
if /i "%~2"=="still" set "STILL=1"
for %%a in ("%~dp0..") do set "HH=%%~fa"
for %%a in ("%HH%\..") do set "P=%%~fa"
set "SH=%P%\Steuerhaus"
set "AB=%HH%\dist\abbild\Sylt"
set "EXE=%AB%\Sylt.exe"
if not defined JDK if defined JDK21 set "JDK=%JDK21%"
if not defined JDK if exist "C:\Program Files\Java\jdk-21\bin\jpackage.exe" set "JDK=C:\Program Files\Java\jdk-21"
if not exist "%HH%\docs\status" mkdir "%HH%\docs\status"
set "L=%HH%\docs\status\Status_Abbild.txt"
>"%L%" echo Abbild Sylt %VER% mit Verknuepfung auf dem Desktop, gestartet %DATE% %TIME%

if not exist "%SH%\tools\abbild.cmd" (
  call :meldung "%SH%\tools\abbild.cmd fehlt - Steuerhaus gehoert neben Sylt."
  goto :abbruch
)
if not exist "%HH%\dist\Sylt.jar" (
  call :meldung "dist\Sylt.jar fehlt - bitte erst bauen: tools\bauen.cmd"
  goto :abbruch
)
tasklist /fi "imagename eq Sylt.exe" 2>nul | find /i "Sylt.exe" >nul
if not errorlevel 1 (
  call :meldung "Die App Sylt.exe laeuft noch - bitte schliessen und noch einmal starten."
  goto :abbruch
)

echo [%TIME%] 1 Abbild %VER% ...
>>"%L%" echo [%DATE% %TIME%] Start 1 Abbild %VER%
call "%SH%\tools\abbild.cmd" "%HH%" Sylt %VER% >>"%L%" 2>&1
set "E=%ERRORLEVEL%"
>>"%L%" echo [%DATE% %TIME%] Ende 1 Abbild - Exit %E%
if not "%E%"=="0" (
  call :meldung "Abbild fehlgeschlagen - Exit %E%"
  goto :abbruch
)
if not exist "%EXE%" (
  call :meldung "Sylt.exe fehlt nach dem Abbild"
  goto :abbruch
)

echo [%TIME%] 2 Verknuepfung auf dem Desktop ...
>>"%L%" echo [%DATE% %TIME%] Start 2 Verknuepfung
powershell -NoProfile -ExecutionPolicy Bypass -Command "$d=[Environment]::GetFolderPath('Desktop'); $f=Join-Path $d 'Sylt 2.lnk'; $s=(New-Object -ComObject WScript.Shell).CreateShortcut($f); $s.TargetPath='%EXE%'; $s.WorkingDirectory='%AB%'; $s.IconLocation='%EXE%,0'; $s.Description='Sylt %VER%'; $s.WindowStyle=1; $s.Save(); if (-not (Test-Path $f)) { exit 2 }; 'Verknuepfung: ' + $f" >>"%L%" 2>&1
set "E=%ERRORLEVEL%"
>>"%L%" echo [%DATE% %TIME%] Ende 2 Verknuepfung - Exit %E%
if not "%E%"=="0" (
  call :meldung "Verknuepfung fehlgeschlagen - Exit %E%"
  goto :abbruch
)
>>"%L%" echo FERTIG %DATE% %TIME%
echo [%TIME%] Fertig: %EXE%
echo            Verknuepfung "Sylt 2" auf dem Desktop.
if not defined STILL timeout /t 5 >nul
exit /b 0

:meldung
echo %~1
>>"%L%" echo %~1
goto :eof

:abbruch
>>"%L%" echo ABBRUCH %DATE% %TIME%
echo Abbruch - siehe %L%
if not defined STILL pause
exit /b 1
