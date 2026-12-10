@echo off
rem Sylt 2 mit Konsole starten: alle Meldungen bleiben stehen (zur Fehlersuche; Sylt Werkbuch 2, U3)
rem Optionen des Steuerhauses gehen durch, etwa: Sylt_Konsole.bat --szenario sommerabend --sekunden 60
cd /d "%~dp0"
if not exist dist\Sylt.jar (echo dist\Sylt.jar fehlt: bitte in NetBeans Clean and Build ausfuehren. & pause & exit /b 1)
java -Xmx12g --enable-native-access=ALL-UNNAMED -Dorg.lwjgl.system.stackSize=256 -jar dist\Sylt.jar %*
echo.
echo Sylt beendet (Rueckgabewert %errorlevel%).
pause
