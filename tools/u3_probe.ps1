# u3_probe.ps1 - Sylt 2, U3 (Sylt Werkbuch 2): eine Probe der App in einer Ansicht, mit Aufnahme des Fensters.
# Schreibt eine frische Einstellungsdatei (Szenario, Ansicht, Qualitaet Mittel, Fenster maximiert, Ton aus), startet
# dist\Sylt.jar mit --sekunden (Probe des Steuerhauses: Bilder/s im Mittel der zweiten Haelfte), nimmt nach -Aufnahme
# Sekunden das Fenster der App als PNG auf und wartet auf das Ende. Rueckgabe: Exit der App (2 heisst bei der Probe:
# Pruefstein 4 des Steuerhauses, 30 Bilder/s, nicht erreicht - kein Abbruch), 90: kein Fenster gefunden.
#   powershell -File tools\u3_probe.ps1 -Ansicht am_kliff -Bild docs\status\U3a_am_kliff.png -Log docs\status\x.txt [-Weitere "--menueprobe"]
param(
    [Parameter(Mandatory = $true)][string]$Ansicht,
    [Parameter(Mandatory = $true)][string]$Bild,
    [Parameter(Mandatory = $true)][string]$Log,
    [string]$Szenario = 'sommerabend',
    [int]$Sekunden = 60,
    [int]$Aufnahme = 50,
    [string]$Weitere = '',
    [switch]$Bildschirm,         # seit U11: vom Bildschirm aufnehmen (Startseite und andere Fenster der App über dem Hauptfenster)
    [string]$Serie = ''          # seit U8d: weitere Aufnahmen, Sekunden nach dem Start, etwa "90,140"; Bild mit _<s> vor .png
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
Add-Type @"
using System;
using System.Runtime.InteropServices;
public static class U3Fenster {
    [StructLayout(LayoutKind.Sequential)] public struct RECT { public int L, T, R, B; }
    [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
    [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
    [DllImport("user32.dll")] public static extern bool PrintWindow(IntPtr h, IntPtr hdc, uint f);
}
"@
[void][U3Fenster]::SetProcessDPIAware()
$projekt = Split-Path -Parent $PSScriptRoot
$einst = [IO.Path]::ChangeExtension($Log, '.properties')
$z = @("szenario=$Szenario", "ansicht=$Ansicht", 'qualitaet=mittel', 'fenster.maximiert=true', 'ton=false')
[IO.File]::WriteAllLines($einst, $z, (New-Object Text.UTF8Encoding($false)))
$argumente = @('-Dstdout.encoding=UTF-8', '-Dstderr.encoding=UTF-8', '--enable-native-access=ALL-UNNAMED', '-Xmx12g',
    '-Dorg.lwjgl.system.stackSize=256', '-jar', 'dist\Sylt.jar', '--einstellungen', ('"' + $einst + '"'), '--sekunden', "$Sekunden")
if ($Weitere) { $argumente += @($Weitere -split '\s+' | Where-Object { $_ }) }
"Probe $Ansicht ($Szenario, $Sekunden s, Aufnahme nach $Aufnahme s): java " + ($argumente -join ' ') | Out-File -FilePath "$Log.ps.txt" -Encoding utf8
$p = Start-Process -FilePath 'java' -ArgumentList $argumente -WorkingDirectory $projekt -NoNewWindow -PassThru `
    -RedirectStandardOutput $Log -RedirectStandardError "$Log.err"
$null = $p.Handle          # sonst liefert ExitCode nach Start-Process -PassThru nichts
$fenster = $false
function Aufnehmen([string]$ziel) {
    $p.Refresh()
    $h = $p.MainWindowHandle
    if ($h -eq [IntPtr]::Zero) {
        'Aufnahme: kein Fenster der App gefunden' | Out-File -FilePath "$Log.ps.txt" -Append -Encoding utf8
        return $false
    }
    [void][U3Fenster]::SetForegroundWindow($h)
    Start-Sleep -Milliseconds 700
    $r = New-Object U3Fenster+RECT
    [void][U3Fenster]::GetWindowRect($h, [ref]$r)
    $b = [Math]::Max(1, $r.R - $r.L); $hh = [Math]::Max(1, $r.B - $r.T)
    $bmp = New-Object Drawing.Bitmap($b, $hh)
    $g = [Drawing.Graphics]::FromImage($bmp)
    # seit U8j: zuerst das Fenster selbst (PrintWindow, PW_RENDERFULLCONTENT), damit ein Fenster davor nicht ins Bild kommt;
    # bleibt es schwarz, wie bisher vom Bildschirm
    $pw = $false
    if (-not $Bildschirm) { $hdc = $g.GetHdc(); $pw = [U3Fenster]::PrintWindow($h, $hdc, 2); $g.ReleaseHdc($hdc) }
    $schwarz = $true
    foreach ($f in @(0.3, 0.5, 0.7)) { $px = $bmp.GetPixel([int]($b * $f), [int]($hh * 0.4)); if ($px.R + $px.G + $px.B -gt 6) { $schwarz = $false } }
    if (-not $pw -or $schwarz) { $g.CopyFromScreen($r.L, $r.T, 0, 0, $bmp.Size); $wie = 'Bildschirm' } else { $wie = 'PrintWindow' }
    $g.Dispose()
    $bmp.Save($ziel, [Drawing.Imaging.ImageFormat]::Png)
    $bmp.Dispose()
    "Aufnahme ($wie): Fenster $b x $hh bei $($r.L), $($r.T) -> $ziel" | Out-File -FilePath "$Log.ps.txt" -Append -Encoding utf8
    return $true
}
$start = Get-Date
$bis = $start.AddSeconds($Aufnahme)
while ((Get-Date) -lt $bis -and -not $p.HasExited) { Start-Sleep -Milliseconds 500 }
if (-not $p.HasExited) { $fenster = Aufnehmen $Bild }
if ($Serie) {
    foreach ($s in ($Serie -split ',')) {
        $bis = $start.AddSeconds([double]$s)
        while ((Get-Date) -lt $bis -and -not $p.HasExited) { Start-Sleep -Milliseconds 500 }
        if (-not $p.HasExited) { [void](Aufnehmen ([IO.Path]::ChangeExtension($Bild, $null).TrimEnd('.') + "_$s.png")) }
    }
}
if (-not $p.WaitForExit(($Sekunden + 180) * 1000)) {
    Stop-Process -Id $p.Id -Force
    'App nach der Zeit hart beendet' | Out-File -FilePath "$Log.ps.txt" -Append -Encoding utf8
    exit 91
}
$p.WaitForExit()
$e = $p.ExitCode
"Exit der App: $e" | Out-File -FilePath "$Log.ps.txt" -Append -Encoding utf8
if (-not $fenster -and $e -eq 0) { exit 90 }
exit $e
