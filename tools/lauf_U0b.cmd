@echo off
rem Sylt 2, Lauf U0b (Sylt Werkbuch 2, Abschnitt 9, U0): Nachlauf zu U0.
rem 1 Sylt klassisch bauen (jar); 2 ant startdaten: db\sql\04_startdaten.sql neu (das Jar vom 07.12. hat 41 Presetwerte mehr;
rem   die alte Datei liegt danach in _transfer\04_startdaten_v1.0.sql); 3 ant pruefung mit voller Ausgabe;
rem 4 v1.0 mit dem Jar vom 28.10. (alt) gegen das vom 07.12. (neu), sonst alles gleich: Sturmflut wie das Vorschaubild
rem   (Stufe Hoch, 2 Bilder), dazu Tempo auf Mittel (120 Bilder) fuer AmKliff, Kliffkante und die Sturmflut.
rem Ausgaben: Sylt\docs\status\Status_U0b_*.txt, U0b_*.png. Erwartete Dauer: rund 12 min. Kein Fenster.
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0.."

set "P=C:\Users\Dan40810\Documents\NetBeansProjects"
set "SY=%P%\Sylt"
set "ST=%SY%\docs\status"
set "U=-Dstdout.encoding=UTF-8 -Dstderr.encoding=UTF-8"
set "ANT=ant"
where ant >nul 2>nul || set "ANT=C:\Program Files\Apache NetBeans\extide\ant\bin\ant.bat"
set "ALTJAR=_transfer\Renderer_v1.0_2026-10-28.jar"
set "REST=lib\FStyle.jar;lib\gluegen-rt-natives-windows-amd64.jar;lib\gluegen-rt.jar;lib\jogl-all-natives-windows-amd64.jar;lib\jogl-all.jar;lib\ojdbc11.jar;lib\sdoapi.jar;lib\sdogr.jar;lib\sdoutl.jar"
set "T=java %U% --enable-native-access=ALL-UNNAMED -Xmx6g -Dhud=aus"

set "UE=%ST%\Status_U0b_.txt"
set "E=0"
set "E2=-" & set "E3=-" & set "E4=0"
>"%UE%" echo Lauf U0b (Sylt 2: Nachlauf zu U0), gestartet %DATE% %TIME%
for %%N in (1 2 3 4) do >"%ST%\Status_U0b_%%N.txt" echo Status_U0b_%%N
pushd "%SY%"
if not exist "%ALTJAR%" (>>"%UE%" echo %ALTJAR% fehlt & goto :abbruch)

rem ---------------------------------------------------------------- 1 bauen
set "L=%ST%\Status_U0b_1.txt"
set "N=1 Sylt klassisch bauen (jar)"
set "C=call "%ANT%" -q -f build.xml jar"
call :lauf
if not "%E%"=="0" goto :abbruch

rem ---------------------------------------------------------------- 2 Startdaten
set "L=%ST%\Status_U0b_2.txt"
if not exist "_transfer\04_startdaten_v1.0.sql" copy /y "db\sql\04_startdaten.sql" "_transfer\04_startdaten_v1.0.sql" >nul
set "N=2 ant startdaten"
set "C=call "%ANT%" -f build.xml startdaten"
call :lauf
set "E2=%E%"

rem ---------------------------------------------------------------- 3 Pruefung mit voller Ausgabe
set "L=%ST%\Status_U0b_3.txt"
set "N=3 ant pruefung"
set "C=call "%ANT%" -f build.xml pruefung"
call :lauf
set "E3=%E%"

rem ---------------------------------------------------------------- 4 altes gegen neues Jar
set "L=%ST%\Status_U0b_4.txt"
for %%J in (alt neu) do call :paar %%J

>>"%UE%" echo.
>>"%UE%" echo Exit: 1 Bau 0, 2 Startdaten %E2%, 3 Pruefung %E3%, 4 Vergleich %E4%
>>"%UE%" echo --- 3 Pruefung
findstr /C:"ERGEBNIS" /C:"FEHLER" /C:"fungen in" "%ST%\Status_U0b_3.txt" >>"%UE%"
>>"%UE%" echo --- 4 Vergleich (Reihenfolge: alt Sturmflut Hoch, AmKliff, Kliffkante, Sturmflut Mittel; dann neu)
findstr /C:"1920" "%ST%\Status_U0b_4.txt" | findstr /V /C:"java " >>"%UE%"
>>"%UE%" echo.
>>"%UE%" echo ENDE %DATE% %TIME%
popd
echo.
echo Lauf U0b fertig. Zusammenfassung: %UE%
timeout /t 30 >nul
goto :eof

:paar
set "J=lib\Renderer.jar"
if "%1"=="alt" set "J=%ALTJAR%"
set "CP=build\classes;%J%;%REST%"
set "N=4 %1: Sturmflut wie das Vorschaubild (Hoch, 2 Bilder)"
set "C=%T% -Dansicht=AmKliff -Dlage=Sturm -Dpegel=2.6 -cp "%CP%" com.dan.sylt.tools.Tempo 2 1920 1080 docs\status\U0b_Sturmflut_Hoch_%1.png HOCH 13 2013-12-05"
call :lauf
if not "%E%"=="0" set "E4=1"
set "N=4 %1: AmKliff, Sommerabend, Mittel"
set "C=%T% -Dansicht=AmKliff -Dlage=Sommerabend -cp "%CP%" com.dan.sylt.tools.Tempo 120 1920 1080 docs\status\U0b_AmKliff_%1.png MITTEL 20.5 2026-07-20"
call :lauf
if not "%E%"=="0" set "E4=1"
set "N=4 %1: Kliffkante, Sommerabend, Mittel"
set "C=%T% -Dansicht=Kliffkante -Dlage=Sommerabend -cp "%CP%" com.dan.sylt.tools.Tempo 120 1920 1080 docs\status\U0b_Kliffkante_%1.png MITTEL 20.5 2026-07-20"
call :lauf
if not "%E%"=="0" set "E4=1"
set "N=4 %1: Sturmflut, Mittel"
set "C=%T% -Dansicht=AmKliff -Dlage=Sturm -Dpegel=2.6 -cp "%CP%" com.dan.sylt.tools.Tempo 120 1920 1080 docs\status\U0b_Sturmflut_Mittel_%1.png MITTEL 13 2013-12-05"
call :lauf
if not "%E%"=="0" set "E4=1"
goto :eof

:abbruch
>>"%UE%" echo.
>>"%UE%" echo ABBRUCH %DATE% %TIME% (Exit %E%)
popd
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
