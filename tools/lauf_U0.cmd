@echo off
rem Sylt 2, Lauf U0 (Sylt Werkbuch 2, Abschnitt 9): Bestand und Bau, ohne neue Funktion.
rem 1 Sylt klassisch (v1.0) gegen lib\Renderer.jar vom 07.12.2026 bauen (clean jar, mit check-packages);
rem 2 ant pruefung (ohne Grafikkarte und Datenbank; erwartet "ERGEBNIS: alles in Ordnung");
rem 3 CoreCheck und 4 GpuCheck aus Renderer\dist (ohne Attest: docs\status im Renderer bleibt unberuehrt);
rem 5 Vergleichsbilder aus v1.0: die neun Ansichten und die Sturmflut, Full HD, Stufe Mittel, ohne HUD (Tempo, ohne Fenster);
rem 6 Ausgangswerte HalligHooge: drei Starts zu 30 s (ruhig, seegang, xaver) mit eigener Einstellungsdatei.
rem Gebaut wird nur Sylt. Renderer, Steuerhaus und HalligHooge laufen aus ihrem dist, wie sie sind.
rem Ausgaben: Sylt\docs\status\Status_U0_*.txt, U0_v10_*.png, U0_einstellungen.properties.
rem Erwartete Dauer: rund 20 min. Das Fenster von HalligHooge oeffnet sich dreimal von selbst und schliesst sich wieder.
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0.."

set "P=C:\Users\Dan40810\Documents\NetBeansProjects"
set "SY=%P%\Sylt"
set "RE=%P%\Renderer"
set "HH=%P%\HalligHooge"
set "ST=%SY%\docs\status"
set "U=-Dstdout.encoding=UTF-8 -Dstderr.encoding=UTF-8"
set "ANT=ant"
where ant >nul 2>nul || set "ANT=C:\Program Files\Apache NetBeans\extide\ant\bin\ant.bat"

set "UE=%ST%\Status_U0_.txt"
set "E=0"
set "E2=-" & set "E3=-" & set "E4=-" & set "E5=0" & set "E6=0"
>"%UE%" echo Lauf U0 (Sylt 2: Bestand und Bau), gestartet %DATE% %TIME%
for %%N in (1 2 3 4 5 6) do >"%ST%\Status_U0_%%N.txt" echo Status_U0_%%N

if not exist "%SY%\lib\Renderer.jar" (>>"%UE%" echo lib\Renderer.jar fehlt & goto :abbruch)
if not exist "%SY%\lib\Steuerhaus.jar" (>>"%UE%" echo lib\Steuerhaus.jar fehlt & goto :abbruch)
for %%F in ("%SY%\lib\Renderer.jar" "%SY%\lib\Steuerhaus.jar") do >>"%UE%" echo %%~nxF  %%~zF Bytes  %%~tF

rem ---------------------------------------------------------------- 1 Sylt klassisch bauen
set "L=%ST%\Status_U0_1.txt"
set "N=1 Sylt klassisch bauen (clean jar)"
pushd "%SY%"
set "C=call "%ANT%" -q -f build.xml clean jar"
call :lauf
popd
if not "%E%"=="0" goto :abbruch

rem ---------------------------------------------------------------- 2 Pruefung
set "L=%ST%\Status_U0_2.txt"
set "N=2 ant pruefung"
pushd "%SY%"
set "C=call "%ANT%" -q -f build.xml pruefung"
call :lauf
set "E2=%E%"
popd

rem ---------------------------------------------------------------- 3 CoreCheck, 4 GpuCheck
pushd "%RE%"
set "L=%ST%\Status_U0_3.txt"
set "N=3 CoreCheck"
set "C=java %U% -cp dist\Renderer.jar com.dan.core.demo.CoreCheck --ohne-attest"
call :lauf
set "E3=%E%"
set "L=%ST%\Status_U0_4.txt"
set "N=4 GpuCheck"
set "C=java %U% --enable-native-access=ALL-UNNAMED -Xmx8g -cp dist\Renderer.jar com.dan.core.gpu.demo.GpuCheck --ohne-attest"
call :lauf
set "E4=%E%"
popd

rem ---------------------------------------------------------------- 5 Vergleichsbilder aus v1.0
set "L=%ST%\Status_U0_5.txt"
set "T=java %U% --enable-native-access=ALL-UNNAMED -Xmx6g -Dhud=aus"
pushd "%SY%"
for %%A in (AmKliff Treppe Kliffkante Spuelsaum Quermarkenfeuer KampenerLeuchtturm UweDuene Bohlenweg Vogelauge) do call :tempo %%A
set "N=5 v1.0 Sturmflut"
set "C=%T% -Dansicht=AmKliff -Dlage=Sturm -Dpegel=2.6 -cp dist\Sylt.jar com.dan.sylt.tools.Tempo 120 1920 1080 docs\status\U0_v10_Sturmflut.png MITTEL 13 2013-12-05"
call :lauf
if not "%E%"=="0" set "E5=1"
popd

rem ---------------------------------------------------------------- 6 Ausgangswerte HalligHooge
set "L=%ST%\Status_U0_6.txt"
if not exist "%HH%\dist\HalligHooge.jar" (
  >>"%L%" echo dist\HalligHooge.jar fehlt - Schritt 6 ausgelassen.
  set "E6=-"
  goto :summe
)
pushd "%HH%"
for %%S in (ruhig seegang xaver) do call :hooge %%S
popd

:summe
>>"%UE%" echo.
>>"%UE%" echo Exit: 1 Bau 0, 2 Pruefung %E2%, 3 CoreCheck %E3%, 4 GpuCheck %E4%, 5 Bilder %E5%, 6 HalligHooge %E6%
>>"%UE%" echo --- 2 Pruefung
findstr /C:"ERGEBNIS" "%ST%\Status_U0_2.txt" >>"%UE%"
>>"%UE%" echo --- 3 CoreCheck / 4 GpuCheck
findstr /C:"Alles in Ordnung" /C:"Verst" "%ST%\Status_U0_3.txt" "%ST%\Status_U0_4.txt" >>"%UE%"
>>"%UE%" echo --- 6 HalligHooge
findstr /C:"Bilder/s" "%ST%\Status_U0_6.txt" >>"%UE%"
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo.
echo Lauf U0 fertig. Zusammenfassung: %UE%
timeout /t 30 >nul
goto :eof

:tempo
set "N=5 v1.0 %1"
set "C=%T% -Dlage=Sommerabend -Dansicht=%1 -cp dist\Sylt.jar com.dan.sylt.tools.Tempo 120 1920 1080 docs\status\U0_v10_%1.png MITTEL 20.5 2026-07-20"
call :lauf
if not "%E%"=="0" set "E5=1"
goto :eof

:hooge
set "N=6 HalligHooge %1, 30 s"
set "C=java %U% --enable-native-access=ALL-UNNAMED -Xmx12g -jar dist\HalligHooge.jar --szenen src\szenen\Hooge.szenen --einstellungen "%ST%\U0_einstellungen.properties" --szenario %1 --sekunden 30"
call :lauf
if not "%E%"=="0" set "E6=1"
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
