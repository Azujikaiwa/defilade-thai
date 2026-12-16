import polib,json,re,sys
from pythainlp.tokenize import word_tokenize
from pythainlp.corpus.common import thai_words
from pythainlp.util import Trie
_w=set(thai_words())
for l in open('/mnt/project-files/defilade/th/glossary_th.tsv',encoding='utf-8'):
    p=l.rstrip('\n').split('\t')
    if len(p)>=2:
        for t in p[1].split():
            if any('\u0e00'<=c<='\u0e7f' for c in t): _w.add(t)
for t in ['ฐานส่วนหน้า','ที่มั่นแนวหน้า','ค่ายทหาร','ลานเฮลิคอปเตอร์','เต็นท์พยาบาล','พลปืนเล็ก','พลปืนกล','พลซุ่มยิง','เสนารักษ์','ผู้หมวด','ผู้กอง','ยึดพื้นที่','ผลัดกันไป','ยิงได้อิสระ','รถขุด','รถขนเสบียง','ครูฝึก','กำลังพล','แนวหน้า','ประลองยุทธ์','สนามเพลาะ','ระเบิดมือ','อาร์พีจี']: _w.add(t)
TRIE=Trie(_w)
TH=re.compile(r'[฀-๿]+')
cache={}
def seg(run):
    if run not in cache:
        toks=word_tokenize(run,custom_dict=TRIE,engine='newmm',keep_whitespace=False)
        cache[run]='​'.join(toks)
    return cache[run]
def zw(s): return TH.sub(lambda m: seg(m.group()), s)
pot=polib.pofile('data/defilade.pot')
th=json.load(open('/mnt/project-files/defilade/th/all_th.json'))
po=polib.POFile(); po.metadata={'Content-Type':'text/plain; charset=UTF-8','Language':'th','MIME-Version':'1.0','Content-Transfer-Encoding':'8bit'}
ents=[e for e in pot if e.msgid]; n=0
for i,e in enumerate(ents):
    t=th['d%05d'%i]['th']
    ne=polib.POEntry(msgctxt=e.msgctxt,msgid=e.msgid,msgstr='' if t==e.msgid else zw(t),occurrences=e.occurrences,comment=e.comment,tcomment=e.tcomment,flags=[f for f in e.flags if f!='fuzzy'])
    po.append(ne); n+= t!=e.msgid
po.save('data/th.po'); print('translated',n)
