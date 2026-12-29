# Defilade ภาษาไทย [Defilade Thai translation]

ม็อดแปล Defilade เป็นภาษาไทยทั้งเกม โดย **XRL-8 ThaiMods** ([xrl8.net](https://xrl8.net/th/defilade)) [Full Thai translation mod for Defilade]

- แปลครบ 10,262 ข้อความ ทั้งเมนู บทสอน เสียงวิทยุ คำพูดทหาร และบันทึกแพตช์ [All 10,262 strings: menus, tutorial, radio, soldier talk, patch notes]
- ฟอนต์ไทย Kanit XRL8 และตัดคำไทยไม่ให้ขาดกลางคำ [Thai font and Thai word breaking]
- ไม่แก้ไฟล์เกมเดิม แปลเฉพาะตอนแสดงผล [Display-only, game files untouched]
- ใช้ได้กับ Defilade ตัวเต็ม (Early Access) และ Defilade Demo บน Steam สำหรับ Windows [Steam full game and demo, Windows]

## ดาวน์โหลด [Download]

**[⬇ ดาวน์โหลด ZIP เวอร์ชันล่าสุด [Download the latest ZIP]](https://xrl8.net/dl/defilade)** (ประมาณ 3.7 MB [about 3.7 MB])

ทุกเวอร์ชันอยู่ที่หน้า [Releases](https://github.com/azujikaiwa/defilade-thai/releases) [All versions on the Releases page]

หรือโหลดจาก [Nexus Mods](https://www.nexusmods.com/defilade/mods/122) (ติดตั้งเอง ไม่มีตัวติดตั้งอัตโนมัติ) [Also on Nexus Mods, manual install]

## ติดตั้งแบบง่าย [Easy install]

1. ดาวน์โหลด ZIP จากลิงก์ด้านบน [Download the ZIP above]
2. คลิกขวาที่ไฟล์ แล้วเลือก แตกไฟล์ทั้งหมด (Extract All) [Right-click the file and choose Extract All]
3. ปิดเกม แล้วดับเบิลคลิก `install_or_update.bat` ในโฟลเดอร์ที่แตกออกมา ระบบจะหาโฟลเดอร์เกมให้เอง [Close the game and double-click install_or_update.bat; it finds the game folder]
4. ถ้า Windows ขึ้นหน้าต่างเตือน ให้กด ข้อมูลเพิ่มเติม (More info) แล้วกด เรียกใช้ต่อไป (Run anyway) [If Windows SmartScreen warns, choose More info, then Run anyway]
5. เปิดเกมจาก Steam ตามปกติ [Start the game from Steam]

## ติดตั้งหรืออัปเดตด้วย PowerShell [Install or update with PowerShell]

ปิดเกม แล้วเปิด PowerShell วางคำสั่งนี้ [Close the game, open PowerShell and paste]:

```powershell
irm https://raw.githubusercontent.com/azujikaiwa/defilade-thai/main/install.ps1 | iex
```

สคริปต์จะหาโฟลเดอร์เกมใน Steam ให้เอง ดาวน์โหลดเวอร์ชันล่าสุดจากหน้า Releases ตรวจ SHA-256 แล้วติดตั้ง ใช้คำสั่งเดิมอัปเดตครั้งต่อไป หรือดับเบิลคลิก `install_or_update.bat` ที่อยู่ในไฟล์ zip ก็ได้ เมื่อมีเวอร์ชันใหม่ เมนูหลักของเกมจะขึ้นการ์ดแจ้ง [Finds the game, downloads the latest release, checks SHA-256 and installs. The main menu tells you when a new version is out.]

ถ้าหาเกมไม่เจอ [If the game is not found]:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/azujikaiwa/defilade-thai/main/install.ps1))) -GameDir "D:\SteamLibrary\steamapps\common\Defilade"
```

ติดตั้งเอง: แตก ZIP แล้วก๊อป `hid.dll` กับโฟลเดอร์ `xrl8_thai` ไปไว้ข้าง `Defilade.exe` [Manual: copy hid.dll and xrl8_thai next to Defilade.exe]

## macOS (beta)

ปิดเกม เปิด Terminal แล้ววางคำสั่งนี้ [Close the game, open Terminal and paste]:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/azujikaiwa/defilade-thai/main/install.sh)"
```

สคริปต์จะหา Defilade.app ใน Steam ให้เอง ดาวน์โหลดไฟล์ macOS ตัวล่าสุด ตรวจ SHA-256 แล้วติดตั้ง ถอนม็อด: ใส่ `--uninstall` ต่อท้าย หรือดาวน์โหลด `Defilade_Thai_XRL8-macos-*.zip` จากหน้า Releases แล้วรัน `bash install_mac.sh` [Finds Defilade.app, downloads the latest macOS zip, checks SHA-256 and installs. Add --uninstall to remove.]

บน Mac โฟลเดอร์ม็อดชื่อ `defilade_zh` (ชื่อนี้ฝังอยู่ในตัวโหลด) ตัวโหลดและวิธีติดตั้งบน macOS จาก [Defilade_zh](https://github.com/Minidoracat/Defilade_zh) โดย Minidoracat สัญญาอนุญาต MIT [macOS loader and install method from Defilade_zh by Minidoracat, MIT licence]

## ถอนม็อด [Uninstall]

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/azujikaiwa/defilade-thai/main/install.ps1))) -Uninstall
```

หรือลบ `hid.dll` กับโฟลเดอร์ `xrl8_thai` ออกจากโฟลเดอร์เกม [Or delete hid.dll and xrl8_thai]

## ข้อควรรู้ [Notes]

- ตัวเกม เซฟ รีเพลย์ และการเล่นออนไลน์ยังใช้ข้อมูลภาษาอังกฤษเหมือนเดิม [Game logic, saves, replays and online play are unchanged]
- ตอนเปิดม็อด ระบบส่งรายงานแครชของเกมจะปิดไว้ เจอบั๊กให้ลองปิดม็อดก่อน ถ้ายังเจอค่อยแจ้งผู้พัฒนา [The crash reporter is off while the mod is on]
- เช็กเวอร์ชันใหม่ด้วยคำขอเดียวไปที่ GitHub ตอนเข้าเมนูหลัก ไม่ส่งข้อมูลเกมหรือข้อมูลส่วนตัว ปิดได้ใน `xrl8_thai/config.cfg` (`check_update = false`) [One request to GitHub on the main menu; no personal data]
- แปลด้วย AI แล้วตรวจแก้โดยคน ระดับคำหยาบเบา [AI-assisted, human-reviewed; light profanity]

## เครดิตและสัญญาอนุญาต [Credits and licences]

- ตัวโหลดและสคริปต์ดัดแปลงจาก [Defilade_zh](https://github.com/Minidoracat/Defilade_zh) โดย Minidoracat สัญญาอนุญาต MIT ดู `LICENSE` (ใช้เฉพาะโค้ด ไม่ได้ใช้คำแปลภาษาจีน) [Loader and scripts based on Defilade_zh by Minidoracat, MIT; code only, no Chinese translations used]
- คำแปลภาษาไทย © 2026 XRL-8 ThaiMods [Thai translation by XRL-8 ThaiMods]
- ฟอนต์ Kanit XRL8 ดัดแปลงจาก Kanit (Cadson Demak) สัญญาอนุญาต SIL OFL 1.1 [Font based on Kanit, OFL]
- ข้อมูล ICU จาก Godot Engine สัญญาอนุญาต Unicode [ICU data, Unicode licence]
- ม็อดแฟนเมด ไม่เกี่ยวข้องกับ RBGames [Unofficial fan translation, not affiliated with RBGames]

## สร้างเอง [Build]

```sh
python3 scripts/make_th_po.py          # Thai .po with word breaks (needs pythainlp, polib)
sh loader/win/build_mingw.sh           # hid.dll with MinGW-w64
python3 scripts/build.py --skip-verify --version vX.Y.Z           # GitHub zip
python3 scripts/build.py --skip-verify --nexus --version vX.Y.Z   # Nexus zip (no network code, no .bat)
```
