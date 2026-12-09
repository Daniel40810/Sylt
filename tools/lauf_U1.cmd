@echo off
rem Sylt 2, Lauf U1 (Sylt Werkbuch 2, Abschnitt 5 und 9): Menueleiste wegklappbar, HUD beim Start aus - im Steuerhaus.
rem 0 HalligHooge schliessen; 1 bauen.cmd von HalligHooge: Renderer, Steuerhaus, HalligHooge (clean jar), Abbild;
rem 2 SoundscapeCheck aus dem neuen Renderer.jar (berichtigt: die Kueste zaehlt 9);
rem 3 SteuerhausCheck (darin Teil 6a2: U1-1, U1-2, Befehl auf F10; Teil 5: Importregel);
rem 4 HalligHooge ohne die neuen Schluessel, 20 s, mit --menueprobe (U1-1 und U1-3 in der App);
rem 5 Probe-Manifest (Hooge + einblendung.start = aus, einblendung.umfang = alles, menue.start = zu): erster Start;
rem 6 dieselben Einstellungen, als haette der Benutzer das HUD eingeschaltet und Uhr und Kompass gewaehlt: zweiter Start (U1-2);
rem 7 Sylt: ant jars, jar, pruefung (erwartet: 1 Fehler, die bekannte Abweichung Uwe-Duene).
rem Ausgaben: Sylt\docs\status\Status_U1_*.txt, U1_*.properties, U1_steuerhaus\ (Bilder des SteuerhausCheck).
rem Erwartete Dauer: rund 25 min. Das Fenster von HalligHooge oeffnet sich dreimal von selbst und schliesst sich wieder;
rem in den Laeufen 4 und 6 klappt am Ende die Menueleiste ein paarmal. Bitte solange nichts am PC tun.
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
set "E1=%ST%\U1_hooge.properties"
set "E2=%ST%\U1_probe.properties"

set "UE=%ST%\Status_U1_.txt"
set "E=0"
set "X2=-" & set "X3=-" & set "X4=-" & set "X5=-" & set "X6=-" & set "X7=-"
>"%UE%" echo Lauf U1 (Sylt 2: Menueleiste und HUD im Steuerhaus), gestartet %DATE% %TIME%
for %%N in (0 1 2 3 4 5 6 7) do >"%ST%\Status_U1_%%N.txt" echo Status_U1_%%N
if not exist "%ST%\U1_steuerhaus" mkdir "%ST%\U1_steuerhaus"
if exist "%E1%" del "%E1%"
if exist "%E2%" del "%E2%"

rem ---------------------------------------------------------------- 0 App schliessen
set "L=%ST%\Status_U1_0.txt"
set "N=0 HalligHooge schliessen"
set "C=powershell -NoProfile -ExecutionPolicy Bypass -File "%HH%\tools\app_schliessen.ps1""
call :lauf

rem ---------------------------------------------------------------- 1 bauen
set "L=%ST%\Status_U1_1.txt"
set "N=1 bauen.cmd (Renderer, Steuerhaus, HalligHooge, Abbild)"
set "C=call "%HH%\tools\bauen.cmd" "%P%""
call :lauf
if not "%E%"=="0" goto :abbruch

rem ---------------------------------------------------------------- 2 SoundscapeCheck
set "L=%ST%\Status_U1_2.txt"
set "N=2 SoundscapeCheck"
pushd "%RE%"
set "C=java %U% -Djava.awt.headless=true -Xmx3g -cp dist\Renderer.jar com.dan.soundscape.demo.SoundscapeCheck"
call :lauf
set "X2=%E%"
popd

rem ---------------------------------------------------------------- 3 SteuerhausCheck
set "L=%ST%\Status_U1_3.txt"
set "N=3 SteuerhausCheck"
pushd "%HH%"
set "C=%J% com.dan.steuerhaus.demo.SteuerhausCheck --manifest src\szenen\Hooge.steuerhaus --quellen ..\Steuerhaus\src --bilder "%ST%\U1_steuerhaus""
call :lauf
set "X3=%E%"

rem ---------------------------------------------------------------- 4 HalligHooge ohne die neuen Schluessel
set "L=%ST%\Status_U1_4.txt"
set "N=4 HalligHooge wie bisher, 20 s, Menueprobe"
set "C=%APP% --einstellungen "%E1%" --szenario ruhig --sekunden 20 --menueprobe --erwarte menue=true,einblendung.alle=true,einblendung.wirksam=uhr+kompass+massstab+minikarte+orte+legende"
call :lauf
set "X4=%E%"

rem ---------------------------------------------------------------- 5 Probe-Manifest, erster Start
set "L=%ST%\Status_U1_5.txt"
copy /y "src\szenen\Hooge.steuerhaus" "%PM%" >nul
>>"%PM%" echo.
>>"%PM%" echo # U1-Probe (Sylt Werkbuch 2): nur fuer den Lauf U1, wird danach geloescht
>>"%PM%" echo einblendung.start = aus
>>"%PM%" echo einblendung.umfang = alles
>>"%PM%" echo menue.start = zu
set "N=5 Probe-Manifest, erster Start: Menueleiste zu, HUD aus"
set "C=%APP% --manifest %PM% --einstellungen "%E2%" --szenario ruhig --sekunden 20 --erwarte menue=false,einblendung.alle=false,einblendung.wirksam="
call :lauf
set "X5=%E%"

rem ---------------------------------------------------------------- 6 zweiter Start nach "HUD an, Uhr und Kompass"
set "L=%ST%\Status_U1_6.txt"
powershell -NoProfile -Command "$f='%E2%'; $z=@([IO.File]::ReadAllLines($f) | Where-Object { $_ -notmatch '^einblendung\.(alle|steuern)=' }); $z += 'einblendung.alle=true'; $z += 'einblendung.steuern=uhr,kompass'; [IO.File]::WriteAllLines($f, $z); 'Einstellungen vor dem zweiten Start:'; $z | Where-Object { $_ -match '^(einblendung|menue|arbeitsbereich)' }" >>"%L%" 2>&1
set "N=6 Probe-Manifest, zweiter Start: HUD wieder aus, Auswahl bleibt; Menueprobe"
set "C=%APP% --manifest %PM% --einstellungen "%E2%" --szenario ruhig --sekunden 20 --menueprobe --erwarte menue=false,einblendung.alle=false,einblendung.wirksam=,einblendung.teile=uhr+kompass"
call :lauf
set "X6=%E%"
del "%PM%"
popd

rem ---------------------------------------------------------------- 7 Sylt mit den neuen Jars
set "L=%ST%\Status_U1_7.txt"
pushd "%SY%"
set "N=7 Sylt: ant jars, jar"
set "C=call "%ANT%" -q -f build.xml jars jar"
call :lauf
set "X7=%E%"
set "N=7 Sylt: ant pruefung"
set "C=call "%ANT%" -f build.xml pruefung"
call :lauf
set "X7=%X7%/%E%"
popd

>>"%UE%" echo.
>>"%UE%" echo Exit: 1 Bau 0, 2 SoundscapeCheck %X2%, 3 SteuerhausCheck %X3%, 4 Hooge wie bisher %X4%, 5 erster Start %X5%, 6 zweiter Start %X6%, 7 Sylt Bau/Pruefung %X7%
>>"%UE%" echo --- 2 SoundscapeCheck
findstr /C:"Alles in Ordnung" /C:"FEHLER" "%ST%\Status_U1_2.txt" >>"%UE%"
>>"%UE%" echo --- 3 SteuerhausCheck
findstr /C:"U1-" /C:"Importregel" /C:"FEHLT" /C:"Alles in Ordnung" /C:"Verst" "%ST%\Status_U1_3.txt" >>"%UE%"
>>"%UE%" echo --- 4 bis 6 HalligHooge
findstr /C:"U1-3" /C:"fstein 6" /C:"fstein 4" /C:"Einblendungen:" "%ST%\Status_U1_4.txt" "%ST%\Status_U1_5.txt" "%ST%\Status_U1_6.txt" >>"%UE%"
>>"%UE%" echo --- 7 Sylt
findstr /C:"ERGEBNIS" /C:"FEHLER" "%ST%\Status_U1_7.txt" >>"%UE%"
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
echo.
echo Lauf U1 fertig. Zusammenfassung: %UE%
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
