Extra rules for น้อง (Defilade), learned from test 1000:
- Output Thai only. Never leave English/Persian/Portuguese words (e.g. "surrendering", "reinforcements", "situação"). Keep only acronyms: RPG IFV APC ATGM FOB HQ AI FPV MANPADS TOS BMP MRAP, unit model names, key names (ESC, TAB, SHIFT, F1-F12).
- No full stop "." after Thai text.
- Soldiers speak as ผม (never ข้า); enemies/prisoners addressed as แก/มึง when hostile.
- Ranks in speech: SERGEANT=จ่า, CORPORAL=สิบตรี, LIEUTENANT=ผู้หมวด, CAPTAIN=ผู้กอง.
- FLANK = อ้อมตีปีก (not "take sides"). ON FIRE = ไฟลุก/ไฟไหม้ (burning), not "being shot".
- Keep %s %d %.1f etc in the SAME ORDER as English; keep {name} tokens unchanged; keep \n count and leading/trailing spaces.
- Use glossary_th.tsv terms. UI menu names already translated by Claude are in claude_menu_tutorial_th.tsv: use the same Thai for the same English button/mode names.

## Post-process (Claude, after every run) — learned from batch 2
- Restore leading/trailing spaces and \n from the source mechanically (น้อง dropped them on 75 of 2,889 lines even with the rule in the prompt). Fragments like "TOO ", " of " are glued in code.
- Thai abbreviations ending in "." (ม. กม. ชม. ธ.ค. ฮ. พล.) are correct: do not flag them as trailing periods.
- Scan for Hangul/other scripts (batch 2 had one Korean word 몇).

## Locked decisions from the user (brief, 2026-12-16) — must follow
- Tutorial coach / instructor lines call the player นาย (never คุณ). Menus, tooltips, rules text and patch notes address the player as คุณ.
- Soldiers: no ครับ in shouts, orders or firefights; ผม/ครับ only in calm reports to the leader.
- AI generals (general_mind, aar_general): self ผม, player คุณ, enemy พวกมัน.
- Profanity level A (soft). Exception kept: "I'LL KILL YOU!" = มึงตายแน่!
- Spoken questions use มั้ย (not ไหม) and หรอ (never เหรอ/หรือ? at the end).
- Patch notes (lower-case lines like "a fix for ...", "the army cap no longer ..."): plain short Thai, คุณ for the player, game mode names as in the menus (FRONTLINES = แนวหน้า, SKIRMISH = ประลองยุทธ์, MULTIPLAYER = เล่นหลายคน, HOST A GAME = เปิดห้องเกม), bridge tank = รถถังวางสะพาน, wave = ระลอก, army cap = เพดานกองทัพ, crash to desktop = เกมเด้งออก.
- Vehicle/weapon model names stay English (Leopard 2, Bradley, BTR-80, BMP-3). AI general names (ECHELON, DEM, BOTFOR) stay English. Key names stay English.
- Short UI labels must stay short (about as long as the English).
- CHECK MY PC (performance test button) = ทดสอบประสิทธิภาพ (never เช็กเครื่องผม/ตรวจเครื่องผม). LOAD a map = โหลด (not บรรทุก). PERFORMANCE page = ประสิทธิภาพ.
