@echo off
rem Sylt 2 ohne NetBeans starten (Sylt Werkbuch 2, U3; nach Clean and Build). Sylt klassisch (v1.0): Sylt_klassisch.bat
cd /d "%~dp0"
if not exist dist\Sylt.jar (echo dist\Sylt.jar fehlt: bitte in NetBeans Clean and Build ausfuehren. & pause & exit /b 1)
start "" javaw -Xmx12g --enable-native-access=ALL-UNNAMED -Dorg.lwjgl.system.stackSize=256 %* -jar dist\Sylt.jar
