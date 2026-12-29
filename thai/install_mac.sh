#!/bin/bash
# Defilade ม็อดภาษาไทย by XRL-8 : ตัวติดตั้งสำหรับ macOS (beta)
# วิธีติดตั้งบน macOS ดัดแปลงจาก Defilade_zh โดย Minidoracat (MIT License)
#
# ใช้งาน:  bash install_mac.sh             ติดตั้ง/อัปเดต (ใช้ไฟล์ในโฟลเดอร์นี้ ถ้าไม่มีจะดาวน์โหลดตัวล่าสุด)
#          bash install_mac.sh --uninstall ถอนการติดตั้ง
#          bash install_mac.sh --game "/path/to/Defilade"   ระบุโฟลเดอร์เกมเอง
set -u
REPO="Azujikaiwa/defilade-thai"
DYLIB="libgodotsteam.macos.template_release.universal.dylib"
MARKER="defilade_zh_loader_version"
MOD="defilade_zh"          # ชื่อนี้ฝังอยู่ในตัวโหลดของ macOS ห้ามเปลี่ยน
STEAM="$HOME/Library/Application Support/Steam"
HERE=$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd)
GAME_DIR=""; MODE=install
while [ $# -gt 0 ]; do
    case "$1" in
        --uninstall) MODE=uninstall ;;
        --game) shift; GAME_DIR=${1:-} ;;
    esac
    shift
done

if [ -t 1 ]; then R=$'\033[38;5;160m'; B=$'\033[38;5;68m'; G=$'\033[32m'; Y=$'\033[33m'; D=$'\033[2m'; E=$'\033[0m'; else R=; B=; G=; Y=; D=; E=; fi
ok()   { printf '%s[✓] %s%s\n' "$G" "$*" "$E"; }
warn() { printf '%s[!] %s%s\n' "$Y" "$*" "$E"; }
die()  { printf '%s[x] %s%s\n' "$R" "$*" "$E" >&2; exit 1; }

banner() {
    printf '%s' "$R"
    cat <<'EOF'
 ██╗  ██╗██████╗ ██╗          █████╗
 ╚██╗██╔╝██╔══██╗██║         ██╔══██╗
  ╚███╔╝ ██████╔╝██║  █████╗ ╚█████╔╝
EOF
    printf '%s' "$B"
    cat <<'EOF'
  ██╔██╗ ██╔══██╗██║  ╚════╝ ██╔══██╗
 ██╔╝ ██╗██║  ██║███████╗    ╚█████╔╝
 ╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝     ╚════╝
EOF
    printf '%s' "$E"
    echo "   Defilade ม็อดภาษาไทย · macOS (beta)"
    echo "   ────────────────────────────────────────"
    printf '%s   ม็อดแปลไทยเกมอื่นๆ: https://xrl8.net  ·  เพจ: facebook.com/xrl8thai%s\n\n' "$D" "$E"
}

ours() { [ -f "$1" ] && LC_ALL=C grep -q "$MARKER" "$1"; }

# หา .app ของเกมในโฟลเดอร์ $1 -> APP
app_of() {
    local a
    for a in "$1"/*.app; do
        if [ -f "$a/Contents/Frameworks/$DYLIB" ] || ours "$a/Contents/MacOS/$DYLIB"; then APP=$a; return 0; fi
    done
    return 1
}

# หาเกมจากคลัง Steam ทุกคลัง -> GAMES (บรรทัดละ "โฟลเดอร์<TAB>.app")
find_games() {
    GAMES=""
    if [ -n "$GAME_DIR" ]; then
        local d=${GAME_DIR%/}
        case "$d" in *.app) d=$(dirname "$d") ;; esac
        d=$(cd "$d" 2>/dev/null && pwd) || die "ไม่พบโฟลเดอร์ $GAME_DIR"
        app_of "$d" || die "ไม่พบ Defilade.app ใน $d"
        GAMES="$d	$APP"$'\n'
        return
    fi
    local lib acf inst dir libs
    libs=$(printf '%s\n' "$STEAM"; sed -n 's/^[[:space:]]*"path"[[:space:]]*"\(.*\)"[[:space:]]*$/\1/p' "$STEAM/steamapps/libraryfolders.vdf" 2>/dev/null)
    while IFS= read -r lib; do
        [ -n "$lib" ] && [ -d "$lib/steamapps" ] || continue   # ข้ามคลังที่ไดรฟ์ถูกถอดออกไปแล้ว
        acf="$lib/steamapps/appmanifest_5246700.acf"
        [ -f "$acf" ] || continue
        inst=$(sed -n 's/^[[:space:]]*"installdir"[[:space:]]*"\(.*\)"[[:space:]]*$/\1/p' "$acf" | head -n 1)
        dir="$lib/steamapps/common/$inst"
        [ -n "$inst" ] && app_of "$dir" || continue
        case "$GAMES" in *"$dir	"*) continue ;; esac
        GAMES+="$dir	$APP"$'\n'
    done <<< "$libs"
    [ -n "$GAMES" ] && return
    warn "หาเกม Defilade ใน Steam ไม่เจอ"
    printf 'ลากโฟลเดอร์ที่มี Defilade.app มาวางที่นี่ แล้วกด Enter: '
    IFS= read -r GAME_DIR || die "ยกเลิก"
    GAME_DIR=$(printf '%s' "$GAME_DIR" | sed "s/^[[:space:]'\"]*//; s/[[:space:]'\"]*$//; s/\\\\ / /g")
    [ -n "$GAME_DIR" ] || die "ยกเลิก"
    find_games
}

# ติดตั้งได้มั้ย (เหมือนต้นฉบับ: รองรับเฉพาะเกมที่เซ็นแบบ ad-hoc ซึ่งทดสอบแล้ว)
installable() {
    local lib="$1/Contents/MacOS/$DYLIB" info flags
    if [ -e "$lib" ] && ! ours "$lib"; then warn "มีไฟล์ของม็อดอื่นอยู่แล้ว: $lib"; return 1; fi
    [ -f "$1/Contents/Frameworks/$DYLIB" ] || { warn "โครงสร้างเกมเปลี่ยนไป รอม็อดอัปเดตก่อน"; return 1; }
    info=$(codesign -dv --entitlements - "$1" 2>&1) || return 0
    flags=",$(printf '%s\n' "$info" | sed -n 's/.*flags=0x[0-9a-fA-F]*(\([^)]*\)).*/\1/p' | head -n 1),"
    case "$flags" in *,adhoc,*) ;; *) warn "เกมเวอร์ชันนี้เซ็นแบบที่ยังไม่ได้ทดสอบ ขอไม่ติดตั้งเพื่อความปลอดภัย"; return 1 ;; esac
    case "$info" in *disable-library-validation*) return 0 ;; esac
    case "$flags" in *,runtime,* | *,library-validation,*) warn "เกมเปิด Hardened Runtime อยู่ ตัวโหลดจะใช้ไม่ได้"; return 1 ;; esac
    return 0
}

# ไฟล์ม็อด: ใช้ที่อยู่ข้างสคริปต์ ถ้าไม่มีให้ดาวน์โหลด release ล่าสุดจาก GitHub -> STAGE
get_package() {
    if [ -f "$HERE/$DYLIB" ] && [ -f "$HERE/$MOD/bootstrap.gd" ]; then STAGE=$HERE; return; fi
    WORK=$(mktemp -d) || die "สร้างโฟลเดอร์ชั่วคราวไม่ได้"
    trap 'rm -rf "$WORK"' EXIT
    local api url zip expected actual
    echo "[…] กำลังหาเวอร์ชันล่าสุด"
    api=$(curl -fsSL --connect-timeout 10 "https://api.github.com/repos/$REPO/releases/latest") || die "ต่อ GitHub ไม่ได้ ลองใหม่อีกครั้ง"
    url=$(printf '%s' "$api" | grep -o '"browser_download_url": *"[^"]*macos[^"]*\.zip"' | head -n 1 | sed 's/.*"\(https[^"]*\)"/\1/')
    [ -n "$url" ] || die "เวอร์ชันล่าสุดยังไม่มีไฟล์ macOS"
    zip=${url##*/}
    echo "[…] ดาวน์โหลด $zip"
    curl -fL --progress-bar --connect-timeout 10 --retry 2 -o "$WORK/$zip" "$url" || die "ดาวน์โหลดไม่สำเร็จ"
    curl -fsSL -o "$WORK/SHA256SUMS.txt" "${url%/*}/SHA256SUMS.txt" || die "ไม่พบ SHA256SUMS.txt"
    expected=$(tr -d '\r' < "$WORK/SHA256SUMS.txt" | awk -v f="$zip" '{n=$2; sub(/^\*/,"",n)} n==f {print tolower($1); exit}')
    actual=$(shasum -a 256 "$WORK/$zip" | awk '{print $1}')
    [ -n "$expected" ] && [ "$actual" = "$expected" ] || die "ไฟล์ที่ดาวน์โหลดเสียหาย (SHA256 ไม่ตรง)"
    ok "ตรวจไฟล์ผ่าน"
    unzip -q -o "$WORK/$zip" -d "$WORK/x" || die "แตกไฟล์ zip ไม่ได้"
    STAGE=$(dirname "$(find "$WORK/x" -name "$DYLIB" | head -n 1)")
    [ -f "$STAGE/$MOD/bootstrap.gd" ] || die "ไฟล์ zip ไม่ครบ"
}

do_install() {
    local dir app lib mod new tmp done=0
    get_package
    while IFS=$'\t' read -r dir app <&3; do
        [ -n "$dir" ] || continue
        installable "$app" || continue
        lib="$app/Contents/MacOS/$DYLIB"; mod="$dir/$MOD"; new="$dir/.$MOD.new"
        rm -rf "$new"
        cp -R "$STAGE/$MOD" "$new" 2>/dev/null || { rm -rf "$new"; die "ไม่มีสิทธิ์เขียนใน $dir"; }
        rm -rf "$mod" && mv "$new" "$mod" || die "ไม่มีสิทธิ์เขียนใน $dir"
        # คัดลอกเป็นไฟล์ใหม่แล้วค่อยสลับ (ถ้าเขียนทับตรงๆ Apple Silicon จะปิดเกมเพราะลายเซ็นไม่ตรง)
        tmp="$app/Contents/MacOS/.$DYLIB.new"
        { cp "$STAGE/$DYLIB" "$tmp" && mv -f "$tmp" "$lib"; } 2>/dev/null || { rm -f "$tmp"; die "ไม่มีสิทธิ์เขียนใน $app"; }
        xattr -dr com.apple.quarantine "$lib" "$mod" 2>/dev/null
        ok "ติดตั้งแล้ว: $dir ($(tr -d ' \r\n' < "$mod/VERSION" 2>/dev/null))"
        done=1
    done 3<<< "$GAMES"
    [ "$done" = 1 ] || exit 1
    echo; ok "เสร็จแล้ว! เปิดเกมผ่าน Steam ได้เลย"
}

do_uninstall() {
    local dir app lib
    while IFS=$'\t' read -r dir app <&3; do
        [ -n "$dir" ] || continue
        lib="$app/Contents/MacOS/$DYLIB"
        if [ -e "$lib" ] && ! ours "$lib"; then warn "ข้าม (ไม่ใช่ไฟล์ของเรา): $lib"; else rm -f "$lib"; fi
        rm -f "$app/Contents/MacOS/.$DYLIB.new"; rm -rf "$dir/.$MOD.new" "$dir/$MOD"
        ok "ถอนการติดตั้งแล้ว: $dir"
    done 3<<< "$GAMES"
}

banner
pgrep -x Defilade >/dev/null 2>&1 && die "ปิดเกม Defilade ก่อน แล้วรันใหม่อีกครั้ง"
find_games
if [ "$MODE" = uninstall ]; then do_uninstall; else do_install; fi
