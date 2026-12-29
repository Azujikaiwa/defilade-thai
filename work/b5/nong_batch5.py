# น้อง (DeepSeek) batch5 (game v0.1.250) translation (from nong_test1000 + rules v2 + menu refs) for Defilade. Stdlib only. Resumable (checkpoint per batch).
# Usage (POS):  python nong_test1000.py   (files in same folder; key from C:\XRL8_job\config\keys\config\.env or keys.env)
import json, os, re, sys, time, threading, urllib.request, concurrent.futures as cf
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "batch5_src.jsonl"); GLOSS = os.path.join(HERE, "glossary_th.tsv")
OUT = os.path.join(HERE, "nong_batch5_th.jsonl"); CK = os.path.join(HERE, "checkpoint"); REPORT = os.path.join(HERE, "report.txt")
WORKERS, BATCH = 6, 25
MODEL = None  # chosen at start: flash model only (user rule)
API = "https://api.deepseek.com"

def find_key():
    if os.environ.get("DEEPSEEK_API_KEY"): return os.environ["DEEPSEEK_API_KEY"]
    base = r"C:\XRL8_job\config"
    for p in [os.path.join(base, "keys", "config", ".env"), os.path.join(base, "keys.env")] + \
             [os.path.join(base, f) for f in (os.listdir(base) if os.path.isdir(base) else []) if f.endswith(".env")]:
        if os.path.isfile(p):
            for raw in open(p, encoding="utf-8-sig"):
                k, _, v = raw.strip().partition("=")
                if k.strip() in ("DEEPSEEK_API_KEY", "DEEPSEEK_KEY", "API_KEY") and v.strip(): return v.strip().strip('"')
    sys.exit("no DeepSeek key found")
KEY = find_key()

def http(path, body=None):
    req = urllib.request.Request(API + path, data=json.dumps(body).encode() if body else None,
        headers={"Authorization": "Bearer " + KEY, "Content-Type": "application/json"})
    with urllib.request.urlopen(req, timeout=180) as r: return json.loads(r.read().decode("utf-8"))

def balance():
    try:
        b = http("/user/balance")["balance_infos"]
        return {x["currency"]: float(x["total_balance"]) for x in b}
    except Exception as e: return {"err": repr(e)}

def pick_flash():
    ids = [m["id"] for m in http("/models").get("data", [])]
    fl = sorted([i for i in ids if "flash" in i.lower()], reverse=True)
    if not fl: sys.exit("no flash model on this key: " + ", ".join(ids))
    return fl[0]

def is_peak(t=None):  # DeepSeek peak = Mon-Fri 01:00-04:00 and 06:00-10:00 UTC (09-12, 14-18 Taipei)
    g = time.gmtime(t or time.time())
    return g.tm_wday < 5 and (1 <= g.tm_hour < 4 or 6 <= g.tm_hour < 10)

def wait_offpeak():
    while is_peak():
        print(time.strftime("%H:%M"), "peak hours: waiting for off-peak", flush=True); time.sleep(60)

PH = re.compile(r"%[-+ 0#]*\d*(?:\.\d+)?[sdifxXc%]|\{[A-Za-z0-9_]+\}|\[[A-Za-z0-9_/=#]+\]|\\n")
def ph(s): return [m for m in PH.findall(s) if m != "%%"]

gl = [l.rstrip("\n").split("\t") for l in open(GLOSS, encoding="utf-8")][1:]
RULES2 = open(os.path.join(HERE, "nong_rules_v3.md"), encoding="utf-8").read().strip()
GLOSS_TXT = "\n".join(f"{r[0]} = {r[1]}" + (f"  ({r[2]})" if len(r) > 2 and r[2] else "") for r in gl if len(r) >= 2)
SYSTEM = f"""คุณคือนักแปลเกมภาษาไทย แปลเกม Defilade (RTS สงครามสมัยใหม่ ทหารหมู่เล็ก) จากอังกฤษเป็นไทยสำหรับม็อดภาษาไทย
สไตล์:
- ภาษาพูดไทยปกติแบบที่ทหาร/คนไทยพูดจริง ไม่ใช้ภาษาเขียนหรือภาษาทางการ
- เสียงวิทยุ/คำสั่ง/รายงานในสนามรบ: สั้น กระชับ ห้วน แบบทหารตะโกนสั่ง เช่น "ATTACKING" = "บุก!" / "โจมตี!", "MOVING" = "กำลังไป", "CONSIDER IT DONE" = "จัดให้ครับ"
- ทหารพูดกับผู้บังคับบัญชาใช้ ครับ/ผม ได้ตามความเหมาะสม ไม่ต้องใส่ทุกประโยค บทตกใจ/บาดเจ็บ/ด่า ไม่ต้องสุภาพ
- "SOMEBODY!" / "SOMEBODY HELP" ของทหาร = ตะโกนเรียกให้คนมาช่วย เช่น "ใครก็ได้!" / "ใครก็ได้ช่วยที!" (ไม่ใช่ "ใครบางคน")
- เสียงประกอบในวงเล็บ เช่น (BREATHING) (COUGHS) แปลเป็นวงเล็บไทย เช่น (หายใจหอบ) (ไอ)
- ต้นฉบับเป็นตัวพิมพ์ใหญ่ทั้งหมดเพราะเป็นซับวิทยุ ไม่ใช่การตะโกนเสมอไป ดูความหมาย
- ชื่อคน/ชื่อเรียกขาน (KOVAL ฯลฯ) ถอดเสียงเป็นไทย
- placeholder เช่น %s %d %.1f {{name}} [b] \\n ต้องคงไว้ครบ จำนวนเท่าเดิม และ "ลำดับเดิม" ห้ามสลับลำดับ (Godot แทนค่าตามลำดับ) จะเรียงประโยคใหม่ให้ลำดับคงเดิม
- ตัวเลข/หน่วย: METRES = เมตร
คำศัพท์ที่ต้องใช้ (glossary):
{GLOSS_TXT}
กฎเพิ่มเติม (เรียนจากรอบทดสอบ ต้องทำตาม):
{RULES2}
ถ้ามี "คำแปลเมนู/ปุ่มที่แปลไว้แล้ว" แนบมาในข้อความ ให้ใช้คำไทยเดียวกันสำหรับคำอังกฤษเดียวกัน
ตอบเป็น JSON object เท่านั้น: {{"<id>": "<คำแปลไทย>", ...}} ครบทุก id"""

MENU = {}
for raw in open(os.path.join(HERE, "known_short_th.tsv"), encoding="utf-8").read().splitlines()[1:]:
    c = raw.split("\t")
    if len(c) >= 5 and c[3].strip() and c[4].strip() and len(c[3]) <= 40 and len(c[3].split()) <= 4:
        MENU.setdefault(c[3].strip().lower(), (c[3].strip(), c[4].strip()))
def menu_refs(items, cap=40):
    out = []
    text = " \n ".join(x["src"].lower() for x in items)
    for k, v in MENU.items():
        if len(out) >= cap: break
        if any(x["src"].strip().lower() == k for x in items) or (len(k) >= 4 and re.search(r"(?<![a-z])" + re.escape(k) + r"(?![a-z])", text)):
            out.append(f"{v[0]} = {v[1]}")
    return out

lock = threading.Lock(); usage = {"prompt": 0, "cache_hit": 0, "completion": 0, "calls": 0}
def ask(items):
    lines = "\n".join(json.dumps({"id": x["id"], "src": x["src"], "where": x["file"]}, ensure_ascii=False) for x in items)
    refs = menu_refs(items)
    pre = ("คำแปลเมนู/ปุ่มที่แปลไว้แล้ว (ใช้ให้ตรงกัน):\n" + "\n".join(refs) + "\n\n") if refs else ""
    for attempt in range(6):
        wait_offpeak()
        try:
            r = http("/chat/completions", {"model": MODEL, "temperature": 1.0, "response_format": {"type": "json_object"},
                "messages": [{"role": "system", "content": SYSTEM},
                             {"role": "user", "content": pre + "แปลบรรทัดเหล่านี้ (เรียงตามลำดับในเกม ใช้บรรทัดข้างเคียงเป็นบริบท):\n" + lines}]})
            u = r.get("usage", {})
            with lock:
                usage["calls"] += 1; usage["prompt"] += u.get("prompt_tokens", 0); usage["completion"] += u.get("completion_tokens", 0)
                usage["cache_hit"] += u.get("prompt_cache_hit_tokens", 0)
            return json.loads(r["choices"][0]["message"]["content"])
        except Exception as e:
            print("retry", attempt, repr(e)[:200], flush=True); time.sleep(10 * (attempt + 1))
    return {}

def do_batch(i, items):
    ck = os.path.join(CK, f"b{i:03d}.json")
    if os.path.exists(ck): return json.load(open(ck, encoding="utf-8"))
    got = ask(items); res = {}
    bad = [x for x in items if not isinstance(got.get(x["id"]), str) or not got[x["id"]].strip() or ph(got[x["id"]]) != ph(x["src"])]
    for x in items:
        if x not in bad: res[x["id"]] = {"th": got[x["id"]].strip(), "flag": ""}
    for x in bad:  # retry one by one, up to 2 times
        for _ in range(2):
            g = ask([x]).get(x["id"])
            if isinstance(g, str) and g.strip() and ph(g) == ph(x["src"]):
                res[x["id"]] = {"th": g.strip(), "flag": "retried"}; break
        else:
            res[x["id"]] = {"th": (g or "").strip() if isinstance(g, str) else "", "flag": "placeholder_mismatch" if g else "missing"}
    with open(ck + ".tmp", "w", encoding="utf-8") as f: json.dump(res, f, ensure_ascii=False)
    os.replace(ck + ".tmp", ck); print(f"batch {i} done", flush=True); return res

def main():
    os.makedirs(CK, exist_ok=True)
    global MODEL
    wait_offpeak(); MODEL = pick_flash(); print("model:", MODEL, flush=True)
    src = [json.loads(l) for l in open(SRC, encoding="utf-8") if l.strip()]
    b0 = balance(); t0 = time.time()
    batches = [src[i:i + BATCH] for i in range(0, len(src), BATCH)]
    allres = {}
    with cf.ThreadPoolExecutor(WORKERS) as ex:
        for r in ex.map(lambda a: do_batch(*a), enumerate(batches)): allres.update(r)
    dt = time.time() - t0; b1 = balance()
    with open(OUT, "w", encoding="utf-8") as f:
        for x in src:
            r = allres.get(x["id"], {"th": "", "flag": "missing"})
            f.write(json.dumps({"id": x["id"], "src": x["src"], "th": r["th"], "flag": r["flag"], "file": x["file"]}, ensure_ascii=False) + "\n")
    flags = {}
    for r in allres.values(): flags[r["flag"] or "ok"] = flags.get(r["flag"] or "ok", 0) + 1
    rep = {"lines": len(src), "seconds": round(dt, 1), "workers": WORKERS, "batch": BATCH, "model": MODEL, "usage": usage,
           "flags": flags, "balance_before": b0, "balance_after": b1,
           "cost_from_balance": {k: round(b0[k] - b1[k], 4) for k in b0 if k in b1 and k != "err"},
           "finished_local": time.strftime("%Y-%m-%d %H:%M:%S")}
    open(REPORT, "w", encoding="utf-8").write(json.dumps(rep, ensure_ascii=False, indent=1)); print(json.dumps(rep, ensure_ascii=False))

if __name__ == "__main__": main()
