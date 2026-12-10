# app_schliessen.ps1 - Sylt (2 und klassisch) vor einem Bau schliessen (Sylt Werkbuch 2, U3; nach HalligHooge).
# Sucht java/javaw mit Sylt.jar oder SyltApp in der Befehlszeile. Erst das Fenster schliessen, nach 20 s hart beenden.
$ziel = @(Get-CimInstance Win32_Process | Where-Object {
    ($_.Name -eq 'java.exe' -or $_.Name -eq 'javaw.exe') -and ($_.CommandLine -like '*Sylt.jar*' -or $_.CommandLine -like '*SyltApp*') })
'App offen: ' + $ziel.Count
foreach ($p in $ziel) {
    $pr = Get-Process -Id $p.ProcessId -ErrorAction SilentlyContinue
    if ($pr) { [void]$pr.CloseMainWindow(); 'Fenster schliessen: ' + $p.Name + ' ' + $p.ProcessId }
}
$ende = (Get-Date).AddSeconds(20)
do {
    Start-Sleep -Seconds 1
    $rest = @($ziel | Where-Object { Get-Process -Id $_.ProcessId -ErrorAction SilentlyContinue })
} while ($rest.Count -gt 0 -and (Get-Date) -lt $ende)
foreach ($p in $rest) { Stop-Process -Id $p.ProcessId -Force -ErrorAction SilentlyContinue; 'hart beendet: ' + $p.Name + ' ' + $p.ProcessId }
'App danach offen: ' + @($ziel | Where-Object { Get-Process -Id $_.ProcessId -ErrorAction SilentlyContinue }).Count
exit 0
