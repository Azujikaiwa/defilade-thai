# Defilade Thai mod by XRL-8 ThaiMods - installer, updater and uninstaller.
# Finds Defilade (Steam, full game and demo), downloads the latest GitHub release, checks SHA-256, installs.
# Loader and scripts are based on Defilade_zh by Minidoracat (MIT licence).
# Usage (PowerShell):  irm https://raw.githubusercontent.com/azujikaiwa/defilade-thai/main/install.ps1 | iex
param([string]$GameDir = "", [switch]$Uninstall, [string]$ZipPath = "")
$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch { }
$Repo = "azujikaiwa/defilade-thai"
$ModDir = "xrl8_thai"
$UA = @{ "User-Agent" = "Defilade-Thai-Installer" }

function Say([string]$th, [string]$en, [string]$color = "Gray") { Write-Host "$th [$en]" -ForegroundColor $color }

function Get-SteamLibraries {
    $roots = @()
    foreach ($key in "HKCU:\Software\Valve\Steam", "HKLM:\SOFTWARE\WOW6432Node\Valve\Steam") {
        $reg = Get-ItemProperty -Path $key -ErrorAction SilentlyContinue
        foreach ($v in @($reg.SteamPath, $reg.InstallPath)) { if ($v) { $roots += $v.Replace("/", "\") } }
    }
    $libs = [System.Collections.Generic.List[string]]::new()
    foreach ($root in ($roots | Select-Object -Unique)) {
        if (-not $libs.Contains($root)) { $libs.Add($root) }
        $vdf = Join-Path $root "steamapps\libraryfolders.vdf"
        if (Test-Path -LiteralPath $vdf) {
            $text = [string](Get-Content -LiteralPath $vdf -Raw -Encoding UTF8)
            foreach ($m in [regex]::Matches($text, '"path"\s+"([^"]+)"')) {
                $p = $m.Groups[1].Value.Replace("\\", "\")
                if (-not $libs.Contains($p)) { $libs.Add($p) }
            }
        }
    }
    return $libs
}

function Find-Games {
    if ($GameDir -ne "") {
        if (-not (Test-Path (Join-Path $GameDir "Defilade.exe"))) { throw "ไม่พบ Defilade.exe ในโฟลเดอร์นี้ [Defilade.exe not found in $GameDir]" }
        return @(@{ Name = "Defilade"; Path = (Resolve-Path -LiteralPath $GameDir).Path })
    }
    $found = @()
    foreach ($lib in Get-SteamLibraries) {
        foreach ($id in 5246700, 5592220) {
            $acf = Join-Path $lib "steamapps\appmanifest_$id.acf"
            if (-not (Test-Path -LiteralPath $acf)) { continue }
            $text = Get-Content -LiteralPath $acf -Raw -Encoding UTF8
            if ($text -notmatch '"installdir"\s+"([^"]+)"') { continue }
            $dir = Join-Path $lib ("steamapps\common\" + $Matches[1])
            if (Test-Path -LiteralPath (Join-Path $dir "Defilade.exe")) {
                $found += @{ Name = $(if ($id -eq 5592220) { "Defilade Demo" } else { "Defilade" }); Path = $dir }
            }
        }
    }
    return $found
}

function Test-OurDll([string]$p) {
    if (-not (Test-Path -LiteralPath $p)) { return $true }
    return [Text.Encoding]::ASCII.GetString([IO.File]::ReadAllBytes($p)).Contains("defilade_zh_loader_version")
}

function Get-Zip([string]$tmp) {
    if ($ZipPath -ne "") { return (Resolve-Path $ZipPath).Path }
    $rel = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/releases/latest" -Headers $UA
    $zip = $rel.assets | Where-Object { $_.name -like "Defilade_Thai_XRL8-win64-*.zip" } | Select-Object -First 1
    $sum = $rel.assets | Where-Object { $_.name -eq "SHA256SUMS.txt" } | Select-Object -First 1
    if (-not $zip -or -not $sum) { throw "release $($rel.tag_name) ไม่มีไฟล์ม็อด [release has no mod zip]" }
    Say "กำลังดาวน์โหลด $($rel.tag_name)" "Downloading $($zip.name)" "Cyan"
    $out = Join-Path $tmp $zip.name
    Invoke-WebRequest -UseBasicParsing -Uri $zip.browser_download_url -OutFile $out -Headers $UA
    $sums = (Invoke-WebRequest -UseBasicParsing -Uri $sum.browser_download_url -Headers $UA).Content
    if ($sums -is [byte[]]) { $sums = [Text.Encoding]::UTF8.GetString($sums) }
    $want = ([regex]::Match($sums, "([0-9a-fA-F]{64})\s+\*?" + [regex]::Escape($zip.name))).Groups[1].Value.ToLowerInvariant()
    $fs = [IO.File]::OpenRead($out)
    try { $got = ([BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash($fs)) -replace '-', '').ToLowerInvariant() } finally { $fs.Dispose() }
    if (-not $want -or $want -ne $got) { throw "SHA-256 ไม่ตรง ไฟล์อาจเสีย [checksum mismatch]" }
    Say "ตรวจไฟล์ผ่าน" "SHA-256 OK" "Green"
    return $out
}

Write-Host ""
Say "ม็อดภาษาไทย Defilade โดย XRL-8 ThaiMods" "Defilade Thai mod by XRL-8 ThaiMods" "Yellow"
if (Get-Process -Name "Defilade" -ErrorAction SilentlyContinue) { Say "ปิดเกมก่อน แล้วรันใหม่อีกครั้ง" "Close the game first, then run this again" "Red"; return }
$games = @(Find-Games)
if ($games.Count -eq 0) {
    Say "หาเกมไม่เจอ ใส่โฟลเดอร์เกมเองด้วย -GameDir" "Game not found. Pass the game folder with -GameDir" "Red"
    $GameDir = Read-Host "โฟลเดอร์เกม [Game folder, empty = cancel]"
    if ($GameDir -eq "") { return }
    $games = @(Find-Games)
}
foreach ($g in $games) { Say "เจอเกม: $($g.Name)" "Found: $($g.Path)" }

if ($Uninstall) {
    foreach ($g in $games) {
        $dll = Join-Path $g.Path "hid.dll"
        if ((Test-Path $dll) -and (Test-OurDll $dll)) { Remove-Item $dll -Force }
        $m = Join-Path $g.Path $ModDir
        if (Test-Path $m) { Remove-Item $m -Recurse -Force }
        Say "ถอนม็อดแล้ว: $($g.Name)" "Removed from $($g.Path)" "Green"
    }
    return
}

$tmp = Join-Path ([IO.Path]::GetTempPath()) ("xrl8_thai_" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $tmp -Force | Out-Null
try {
    $zip = Get-Zip $tmp
    $stage = Join-Path $tmp "stage"
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    [IO.Compression.ZipFile]::ExtractToDirectory($zip, $stage)
    if (-not (Test-Path (Join-Path $stage "hid.dll")) -or -not (Test-Path (Join-Path $stage "$ModDir\bootstrap.gd"))) { throw "ไฟล์ม็อดไม่ครบ [bad zip]" }
    foreach ($g in $games) {
        $dll = Join-Path $g.Path "hid.dll"
        if (-not (Test-OurDll $dll)) { Say "ข้าม: มี hid.dll ของม็อดอื่นอยู่" "Skipped: another mod's hid.dll is in $($g.Path)" "Red"; continue }
        $dst = Join-Path $g.Path $ModDir
        $oldCfg = Join-Path $dst "config.cfg"
        $keep = if (Test-Path $oldCfg) { Get-Content $oldCfg -Raw -Encoding UTF8 } else { $null }
        Copy-Item (Join-Path $stage "hid.dll") $dll -Force
        if (Test-Path $dst) { Remove-Item $dst -Recurse -Force }
        Copy-Item (Join-Path $stage $ModDir) $dst -Recurse -Force
        if ($keep) { [IO.File]::WriteAllText($oldCfg, $keep, [Text.UTF8Encoding]::new($false)) }
        $ver = (Get-Content (Join-Path $dst "VERSION") -Raw).Trim()
        Say "ติดตั้ง $ver แล้ว: $($g.Name)" "Installed $ver to $($g.Path)" "Green"
    }
    Say "เปิดเกมจาก Steam ได้เลย" "Start the game from Steam" "Yellow"
} finally {
    Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
}
