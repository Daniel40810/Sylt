@echo off
rem Sylt klassisch (v1.0, SyltApp) ohne NetBeans starten (bis zur Abnahme von v2.0; Sylt Werkbuch 2, U3, F2 A)
rem Sylt 2: Sylt.bat
cd /d "%~dp0"
if not exist dist\Sylt.jar (echo dist\Sylt.jar fehlt: bitte in NetBeans Clean and Build ausfuehren. & pause & exit /b 1)
start "" javaw -Xmx6g -Dsun.java2d.uiScale.enabled=true --enable-native-access=ALL-UNNAMED --add-opens java.desktop/sun.awt=ALL-UNNAMED --add-opens java.desktop/sun.awt.windows=ALL-UNNAMED --add-opens java.desktop/sun.java2d=ALL-UNNAMED %* -cp dist\Sylt.jar com.dan.sylt.app.SyltApp
