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

$ProgressPreference = "SilentlyContinue"   # hide PowerShell's own blue progress box (it also slows downloads)
try { $Host.UI.RawUI.WindowTitle = "XRL-8 ThaiMods - Defilade ภาษาไทย" } catch { }

$Ads = @(
    @("ม็อดภาษาไทยเกมอื่น เช่น Kingdom Come Deliverance II ดูได้ที่ xrl8.net", "More Thai mods at xrl8.net"),
    @("ติดตามม็อดใหม่และข่าวเกมได้ที่เพจ facebook.com/xrl8thai", "Follow us on Facebook"),
    @("อยากให้แปลเกมไหน ขอเกมได้ที่ xrl8.net", "Request a game at xrl8.net"),
    @("เจอคำแปลแปลกๆ แคปจอส่งมาที่เพจได้เลย เดี๋ยวแก้ให้", "Found a bad line? Send us a screenshot")
)
$script:AdIndex = 0

function Show-Banner {
    $font = @{
        "X" = @("██      ██", "  ██  ██  ", "    ██    ", "  ██  ██  ", "██      ██")
        "R" = @("████████  ", "██      ██", "████████  ", "██    ██  ", "██      ██")
        "L" = @("██        ", "██        ", "██        ", "██        ", "██████████")
        "-" = @("        ", "        ", "  ████  ", "        ", "        ")
        "8" = @("  ██████  ", "██      ██", "  ██████  ", "██      ██", "  ██████  ")
    }
    try { Clear-Host } catch { }
    Write-Host ""
    for ($row = 0; $row -lt 5; $row++) {
        Write-Host "   " -NoNewline
        foreach ($ch in "X", "R", "L", "-", "8") {
            $c = "White"
            if ($ch -eq "X") { $c = $(if ($row -lt 2) { "Red" } elseif ($row -gt 2) { "Blue" } else { "White" }) }
            Write-Host ($font[$ch][$row] + "  ") -NoNewline -ForegroundColor $c
        }
        Write-Host ""
    }
    Write-Host ""
    Write-Host "   T H A I   M O D S" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host "   Defilade ภาษาไทย  " -NoNewline -ForegroundColor Yellow
    Write-Host "ตัวติดตั้งและอัปเดต [Installer and updater]" -ForegroundColor Gray
    Write-Host "   ─────────────────────────────────────────────────────────" -ForegroundColor DarkGray
    Write-Host ""
}

function Show-Ad {
    $a = $Ads[$script:AdIndex % $Ads.Count]; $script:AdIndex++
    Write-Host ""
    Write-Host "   ┌─ XRL-8 ─────────────────────────────────────────────────" -ForegroundColor DarkCyan
    Write-Host "   │ " -NoNewline -ForegroundColor DarkCyan; Write-Host $a[0] -ForegroundColor White
    Write-Host "   │ " -NoNewline -ForegroundColor DarkCyan; Write-Host $a[1] -ForegroundColor DarkGray
    Write-Host "   └─────────────────────────────────────────────────────────" -ForegroundColor DarkCyan
    Write-Host ""
}

function Step([string]$th, [string]$en) { Write-Host "   ✓ " -NoNewline -ForegroundColor Green; Write-Host "$th " -NoNewline -ForegroundColor White; Write-Host "[$en]" -ForegroundColor DarkGray }

function Draw-Bar([long]$done, [long]$total) {
    $w = 36
    $pct = if ($total -gt 0) { [Math]::Min(100, [int](100 * $done / $total)) } else { 0 }
    $fill = [int]($w * $pct / 100)
    $mb = "{0:N1} / {1:N1} MB" -f ($done / 1MB), ($total / 1MB)
    Write-Host ("`r   [" ) -NoNewline -ForegroundColor DarkGray
    Write-Host ("█" * $fill) -NoNewline -ForegroundColor Cyan
    Write-Host ("░" * ($w - $fill)) -NoNewline -ForegroundColor DarkGray
    Write-Host ("] {0,3}%  {1}   " -f $pct, $mb) -NoNewline -ForegroundColor White
}

function Get-File([string]$url, [string]$out) {
    $req = [Net.HttpWebRequest]::Create($url)
    $req.UserAgent = $UA["User-Agent"]
    $req.AllowAutoRedirect = $true
    $resp = $req.GetResponse()
    try {
        $total = $resp.ContentLength
        $in = $resp.GetResponseStream()
        $fs = [IO.File]::Create($out)
        try {
            $buf = New-Object byte[] 65536
            $done = 0L; $last = [DateTime]::MinValue
            while (($n = $in.Read($buf, 0, $buf.Length)) -gt 0) {
                $fs.Write($buf, 0, $n); $done += $n
                if (([DateTime]::Now - $last).TotalMilliseconds -gt 80) { Draw-Bar $done $total; $last = [DateTime]::Now }
            }
            Draw-Bar $done $(if ($total -gt 0) { $total } else { $done })
            Write-Host ""
        } finally { $fs.Dispose(); $in.Dispose() }
    } finally { $resp.Dispose() }
}

function Get-SteamLibraries {
    $roots = @()
    foreach ($key in "HKCU:\Software\Valve\Steam", "HKLM:\SOFTWARE\WOW6432Node\Valve\Steam") {
        $reg = Get-ItemProperty -Path $key -ErrorAction SilentlyContinue
        foreach ($v in @($reg.SteamPath, $reg.InstallPath)) { if ($v) { $roots += $v.Replace("/", "\") } }
    }
    $libs = [System.Collections.Generic.List[string]]::new()
    foreach ($root in ($roots | Select-Object -Unique)) {
        if (-not (Test-Path -LiteralPath $root)) { continue }   # Steam folder on a drive that is gone
        if (-not $libs.Contains($root)) { $libs.Add($root) }
        $vdf = [IO.Path]::Combine($root, "steamapps", "libraryfolders.vdf")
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
        $GameDir = $GameDir.Trim().Trim('"')
        if (-not (Test-Path -LiteralPath ([IO.Path]::Combine($GameDir, "Defilade.exe")))) { throw "ไม่พบ Defilade.exe ในโฟลเดอร์นี้ [Defilade.exe not found in $GameDir]" }
        return @(@{ Name = "Defilade"; Path = (Resolve-Path -LiteralPath $GameDir).Path })
    }
    $found = @()
    foreach ($lib in Get-SteamLibraries) {
        # libraryfolders.vdf can list a library on an unplugged or removed drive: skip it, Join-Path would throw
        try { if (-not (Test-Path -LiteralPath $lib)) { continue } } catch { continue }
        foreach ($id in 5246700, 5592220) {
            $acf = [IO.Path]::Combine($lib, "steamapps", "appmanifest_$id.acf")
            if (-not (Test-Path -LiteralPath $acf)) { continue }
            $text = Get-Content -LiteralPath $acf -Raw -Encoding UTF8
            if ($text -notmatch '"installdir"\s+"([^"]+)"') { continue }
            $dir = [IO.Path]::Combine($lib, "steamapps", "common", $Matches[1])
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
    Step "เจอเวอร์ชันล่าสุด $($rel.tag_name)" "Latest release $($rel.tag_name)"
    Show-Ad
    Write-Host "   กำลังดาวน์โหลด [Downloading]" -ForegroundColor Cyan
    $out = Join-Path $tmp $zip.name
    Get-File $zip.browser_download_url $out
    $sums = (Invoke-WebRequest -UseBasicParsing -Uri $sum.browser_download_url -Headers $UA).Content
    if ($sums -is [byte[]]) { $sums = [Text.Encoding]::UTF8.GetString($sums) }
    $want = ([regex]::Match($sums, "([0-9a-fA-F]{64})\s+\*?" + [regex]::Escape($zip.name))).Groups[1].Value.ToLowerInvariant()
    $fs = [IO.File]::OpenRead($out)
    try { $got = ([BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash($fs)) -replace '-', '').ToLowerInvariant() } finally { $fs.Dispose() }
    if (-not $want -or $want -ne $got) { throw "SHA-256 ไม่ตรง ไฟล์อาจเสีย [checksum mismatch]" }
    Step "ตรวจไฟล์ผ่าน" "SHA-256 OK"
    return $out
}

Show-Banner
if (Get-Process -Name "Defilade" -ErrorAction SilentlyContinue) { Say "ปิดเกมก่อน แล้วรันใหม่อีกครั้ง" "Close the game first, then run this again" "Red"; return }
$games = @()
try { $games = @(Find-Games) } catch { Say "ค้นหาเกมอัตโนมัติไม่สำเร็จ" "Auto search failed: $($_.Exception.Message)" "DarkYellow" }
if ($games.Count -eq 0) {
    Say "หาเกมไม่เจอ ใส่โฟลเดอร์เกมเองด้วย -GameDir" "Game not found. Pass the game folder with -GameDir" "Red"
    Write-Host "   วิธีหา: ใน Steam คลิกขวา Defilade เลือก จัดการ แล้ว เรียกดูไฟล์ในเครื่อง แล้วก๊อปที่อยู่โฟลเดอร์มาวาง" -ForegroundColor Gray
    Write-Host "   [In Steam: right-click Defilade, Manage, Browse local files, copy the folder address]" -ForegroundColor DarkGray
    $GameDir = Read-Host "   โฟลเดอร์เกม [Game folder, empty = cancel]"
    if ($GameDir.Trim() -eq "") { return }
    $games = @(Find-Games)
}
foreach ($g in $games) { Step "เจอเกม $($g.Name)" $g.Path }

if ($Uninstall) {
    foreach ($g in $games) {
        $dll = Join-Path $g.Path "hid.dll"
        if ((Test-Path $dll) -and (Test-OurDll $dll)) { Remove-Item $dll -Force }
        $m = Join-Path $g.Path $ModDir
        if (Test-Path $m) { Remove-Item $m -Recurse -Force }
        Step "ถอนม็อดแล้ว $($g.Name)" "Removed"
    }
    Show-Ad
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
        Step "ติดตั้ง $ver แล้ว $($g.Name)" "Installed"
    }
    Show-Ad
    Write-Host "   เสร็จแล้ว! เปิดเกมจาก Steam ได้เลย " -NoNewline -ForegroundColor Yellow
    Write-Host "[Done! Start the game from Steam]" -ForegroundColor DarkGray
    Write-Host "   ขอบคุณที่ใช้ม็อดของ XRL-8 ThaiMods  •  xrl8.net" -ForegroundColor DarkGray
    Write-Host ""
} finally {
    Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
}
