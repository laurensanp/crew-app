# Crew: installieren, aktualisieren, einstellen, entfernen.
#   irm https://raw.githubusercontent.com/laurensanp/crew-app/main/install.ps1 | iex
param([switch]$Update)   # ohne Menü, so ruft es Crew bis 0.23.0 auf
$ErrorActionPreference = 'Stop'
$version = '1.1.1'   # wie in Cargo.toml, fuer die Anzeige im Stellwerk
$dir = Join-Path $env:LOCALAPPDATA 'Crew'
$exe = Join-Path $dir 'crew.exe'
$auto = Join-Path ([Environment]::GetFolderPath('Startup')) 'Crew.lnk'
$menue = Join-Path ([Environment]::GetFolderPath('Programs')) 'Crew.lnk'
$kennung = 'HKCU:\Software\Classes\AppUserModelId\de.laurens.crew'   # Name und Symbol der Mitteilungen
$apps = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\Crew'   # nur da, wenn Crew-Setup.exe installiert hat

function Stoppen {
    Get-Process crew -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $exe } | Stop-Process -Force
    Start-Sleep -Milliseconds 500
}

function Installieren {
    # Das Setup richtet ein und aktualisiert, es fragt auch nach dem Crew Account
    $ProgressPreference = 'SilentlyContinue'
    $von = 'https://github.com/laurensanp/crew-app/releases/latest/download/Crew-Setup.exe'
    $setup = Join-Path $env:TEMP 'Crew-Setup.exe'
    Invoke-WebRequest -UseBasicParsing $von -OutFile $setup
    Invoke-WebRequest -UseBasicParsing "$von.sha256" -OutFile "$setup.sha256"
    if ((Get-FileHash $setup -Algorithm SHA256).Hash -ne ((Get-Content -Raw "$setup.sha256") -split '\s')[0]) { throw 'Crew-Setup.exe kam beschaedigt an. Versuche es noch einmal.' }
    Start-Process $setup
    Write-Host 'Das Crew-Setup ist offen und fuehrt weiter.'
}

if ($Update -or -not (Test-Path $exe)) { Installieren; return }
switch (Read-Host "[1] Update  [2] Settings  [3] Uninstall  [0] Cancel") {
    '1' { Installieren }
    '2' {
        $e = Join-Path $dir 'einstellungen.json'
        if (-not (Test-Path $e)) { Set-Content -Encoding ASCII $e '{ "adresse": "http://127.0.0.1:8765" }' }
        notepad.exe $e
    }
    '3' {
        Stoppen
        $s = Join-Path $dir 'server.json'   # der eigene Server, wenn Crew-Setup.exe einen eingerichtet hat
        if (Test-Path $s) {
            $distro = (Get-Content -Raw $s | ConvertFrom-Json).distro
            if ((Read-Host "Auch den Server mit allen Bots und Chats endgueltig loeschen? [j/N]") -eq 'j') { wsl.exe --unregister $distro | Out-Null } else { wsl.exe --terminate $distro | Out-Null }
        }
        Remove-Item -Force $auto, $menue -ErrorAction SilentlyContinue
        $tisch = Join-Path ([Environment]::GetFolderPath('Desktop')) 'Crew.lnk'   # legt Crew-Setup.exe auf Wunsch an
        if ((Test-Path $tisch) -and (New-Object -ComObject WScript.Shell).CreateShortcut($tisch).TargetPath -eq $exe) { Remove-Item -Force $tisch }
        Remove-Item -Recurse -Force $kennung, $apps -ErrorAction SilentlyContinue
        cmdkey /list | Select-String -Pattern 'target=(\S+\.Crew)$' | ForEach-Object { cmdkey "/delete:$($_.Matches[0].Groups[1].Value)" | Out-Null }
        Remove-Item -Recurse -Force $dir
        Write-Host 'Crew ist entfernt.'
    }
}
