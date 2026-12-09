@echo off
rem Sylt 2, Lauf U1b (Sylt Werkbuch 2, Abschnitt 9, U1): Nachlauf zu U1. Im Lauf U1 waren die Proben mit 20 s zu kurz:
rem das Szenario braucht rund 28 s bis zum ersten Bild, gemessen wurde ohne Bild. Hier dieselben drei Starts mit 60 s:
rem 4 HalligHooge wie bisher mit Menueprobe im laufenden Bild; 5 Probe-Manifest, erster Start (Menueleiste zu, HUD aus,
rem keine Kachel im Bild); 6 zweiter Start nach "HUD an, Uhr und Kompass" mit Menueprobe. Gebaut wird nichts.
rem Ausgaben: Sylt\docs\status\Status_U1b_*.txt, U1b_*.properties. Erwartete Dauer: rund 4 min.
rem Das Fenster von HalligHooge oeffnet sich dreimal von selbst und schliesst sich wieder. Bitte solange nichts am PC tun.
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0.."

set "P=C:\Users\Dan40810\Documents\NetBeansProjects"
set "SY=%P%\Sylt"
set "RE=%P%\Renderer"
set "SH=%P%\Steuerhaus"
set "HH=%P%\HalligHooge"
set "ST=%SY%\docs\status"
set "U=-Dstdout.encoding=UTF-8 -Dstderr.encoding=UTF-8"
set "ANT=ant"
where ant >nul 2>nul || set "ANT=C:\Program Files\Apache NetBeans\extide\ant\bin\ant.bat"
set "J=java %U% --enable-native-access=ALL-UNNAMED -Xmx12g -cp dist\HalligHooge.jar"
set "APP=java %U% --enable-native-access=ALL-UNNAMED -Xmx12g -jar dist\HalligHooge.jar --szenen src\szenen\Hooge.szenen"
set "PM=src\szenen\U1_Probe.steuerhaus"
set "E1=%ST%\U1b_hooge.properties"
set "E2=%ST%\U1b_probe.properties"

set "UE=%ST%\Status_U1b_.txt"
set "E=0"
set "X4=-" & set "X5=-" & set "X6=-"
>"%UE%" echo Lauf U1b (Sylt 2: Nachlauf zu U1, Proben mit 60 s), gestartet %DATE% %TIME%
for %%N in (4 5 6) do >"%ST%\Status_U1b_%%N.txt" echo Status_U1b_%%N
if exist "%E1%" del "%E1%"
if exist "%E2%" del "%E2%"

pushd "%HH%"

rem ---------------------------------------------------------------- 4 HalligHooge ohne die neuen Schluessel
set "L=%ST%\Status_U1b_4.txt"
set "N=4 HalligHooge wie bisher, 60 s, Menueprobe"
set "C=%APP% --einstellungen "%E1%" --szenario ruhig --sekunden 60 --menueprobe --erwarte menue=true,einblendung.alle=true,einblendung.wirksam=uhr+kompass+massstab+minikarte+orte+legende"
call :lauf
set "X4=%E%"

rem ---------------------------------------------------------------- 5 Probe-Manifest, erster Start
set "L=%ST%\Status_U1b_5.txt"
copy /y "src\szenen\Hooge.steuerhaus" "%PM%" >nul
>>"%PM%" echo.
>>"%PM%" echo # U1-Probe (Sylt Werkbuch 2): nur fuer den Lauf U1, wird danach geloescht
>>"%PM%" echo einblendung.start = aus
>>"%PM%" echo einblendung.umfang = alles
>>"%PM%" echo menue.start = zu
set "N=5 Probe-Manifest, erster Start: Menueleiste zu, HUD aus"
set "C=%APP% --manifest %PM% --einstellungen "%E2%" --szenario ruhig --sekunden 60 --erwarte menue=false,einblendung.alle=false,kacheln=0,einblendung.wirksam="
call :lauf
set "X5=%E%"

rem ---------------------------------------------------------------- 6 zweiter Start nach "HUD an, Uhr und Kompass"
set "L=%ST%\Status_U1b_6.txt"
powershell -NoProfile -Command "$f='%E2%'; $z=@([IO.File]::ReadAllLines($f) | Where-Object { $_ -notmatch '^einblendung\.(alle|steuern)=' }); $z += 'einblendung.alle=true'; $z += 'einblendung.steuern=uhr,kompass'; [IO.File]::WriteAllLines($f, $z); 'Einstellungen vor dem zweiten Start:'; $z | Where-Object { $_ -match '^(einblendung|menue|arbeitsbereich)' }" >>"%L%" 2>&1
set "N=6 Probe-Manifest, zweiter Start: HUD wieder aus, Auswahl bleibt; Menueprobe"
set "C=%APP% --manifest %PM% --einstellungen "%E2%" --szenario ruhig --sekunden 60 --menueprobe --erwarte menue=false,einblendung.alle=false,kacheln=0,einblendung.wirksam=,einblendung.teile=uhr+kompass"
call :lauf
set "X6=%E%"
del "%PM%"
popd

>>"%UE%" echo.
>>"%UE%" echo Exit: 4 Hooge wie bisher %X4%, 5 erster Start %X5%, 6 zweiter Start %X6%
findstr /C:"U1-3" /C:"fstein 6" /C:"fstein 4" /C:"Einblendungen:" "%ST%\Status_U1b_4.txt" "%ST%\Status_U1b_5.txt" "%ST%\Status_U1b_6.txt" >>"%UE%"
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo.
echo Lauf U1b fertig. Zusammenfassung: %UE%
timeout /t 30 >nul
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
