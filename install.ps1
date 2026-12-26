# Crew: installieren, aktualisieren, einstellen, entfernen.
#   irm https://raw.githubusercontent.com/laurensanp/crew-app/main/install.ps1 | iex
param([switch]$Update)   # vom Update-Knopf in Crew: ohne Menü
$ErrorActionPreference = 'Stop'
$version = '0.22.1'   # wie in Cargo.toml und der Release-Tag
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

function Verknuepfung($pfad, $argumente) {
    $l = (New-Object -ComObject WScript.Shell).CreateShortcut($pfad)
    $l.TargetPath = $exe; $l.Arguments = $argumente; $l.WorkingDirectory = $dir; $l.IconLocation = "$dir\crew.ico"
    $l.Save()
}

function Installieren {
    $neu = -not (Test-Path $exe)
    New-Item -ItemType Directory -Force $dir | Out-Null
    # erst alles holen, dann die laufende Crew beenden: scheitert der Download, bleibt die alte
    $gebaut = if ($PSScriptRoot) { Join-Path $PSScriptRoot 'target\release\crew.exe' }
    if ($gebaut -and (Test-Path $gebaut)) {
        [IO.File]::WriteAllBytes("$exe.neu", [IO.File]::ReadAllBytes($gebaut))
        [IO.File]::WriteAllBytes("$dir\crew.ico", [IO.File]::ReadAllBytes("$PSScriptRoot\crew.ico"))
        [IO.File]::WriteAllBytes("$dir\crew.png", [IO.File]::ReadAllBytes("$PSScriptRoot\crew.png"))
        [IO.File]::WriteAllText("$dir\quelle.txt", $PSScriptRoot)   # dort sieht Crew nach neuen Versionen
        $s = Join-Path $PSScriptRoot 'setup\target\ausgabe\Crew-Setup.exe'
        if (Test-Path $s) { [IO.File]::WriteAllBytes("$dir\setup.exe.neu", [IO.File]::ReadAllBytes($s)) }
    } else {
        $ProgressPreference = 'SilentlyContinue'
        Invoke-WebRequest -UseBasicParsing "https://github.com/laurensanp/crew-app/releases/download/v$version/crew.bin" -OutFile "$exe.neu"
        foreach ($f in 'crew.ico', 'crew.png') { Invoke-WebRequest -UseBasicParsing "https://github.com/laurensanp/crew-app/releases/download/v$version/$f" -OutFile "$dir\$f" }
        Invoke-WebRequest -UseBasicParsing "https://github.com/laurensanp/crew-app/releases/download/v$version/Crew-Setup.exe" -OutFile "$dir\setup.exe.neu"
    }
    Stoppen
    Move-Item -Force "$exe.neu" $exe
    # das Setup muss zur selben Version gehoeren, sonst haelt es Crew fuer neuer als sich selbst; ist es gerade offen, kommt es beim naechsten Mal dran
    if (Test-Path "$dir\setup.exe.neu") { try { Move-Item -Force "$dir\setup.exe.neu" "$dir\setup.exe" } catch { Write-Host 'Das Crew-Setup ist noch offen und wird beim naechsten Update erneuert.' } }
    Set-Content -Encoding ASCII "$dir\version.py" "__version__ = `"$version`""   # fuer die Update-Anzeige im Stellwerk
    New-Item -Force $kennung | Out-Null
    Set-ItemProperty $kennung DisplayName 'Crew'
    Set-ItemProperty $kennung IconUri "$dir\crew.png"
    if (Test-Path $apps) { Set-ItemProperty $apps DisplayVersion $version }
    Verknuepfung $menue ''
    if ($neu) { Verknuepfung $auto '--still' }   # beim Update bleibt der Autostart, wie er eingestellt ist
    Start-Process $exe
    Write-Host "Crew $version laeuft."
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
