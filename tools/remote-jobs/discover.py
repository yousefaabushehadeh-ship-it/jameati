"""يدوّر على وظائف عن بُعد جديدة بصفحات توظيف الشركات الرسمية (companies.json).

الاستخدام:  python3 tools/remote-jobs/discover.py [--out candidates.json]

بيطبع ويحفظ المرشّحات: وظائف مفتوحة، عن بُعد، ومكانها بالإعلان عالمي (Worldwide/Global/Anywhere)
أو بيشمل السعودية/الشرق الأوسط، ومش موجودة أصلًا بملف الوظائف.
كل مرشّحة معها "flags": عبارات بالوصف ممكن تعني شرط إقامة أو تصريح عمل بدولة معيّنة،
لازم تقرأها قبل ما تختار الوظيفة (DAILY.md).
"""
import json, re, sys, html, time, urllib.request, urllib.error, concurrent.futures as cf
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "backend/src/main/resources/data/official-remote-jobs-saudi.json"
COMPANIES = Path(__file__).with_name("companies.json")

GLOBAL = re.compile(r"world\s*wide|\bglobal\b|anywhere|home based - worldwide", re.I)
MIDEAST = re.compile(r"saudi|\bksa\b|riyadh|jeddah|middle east|\bmena\b|\bgcc\b", re.I)
EMEA = re.compile(r"\bemea\b", re.I)
REMOTE = re.compile(r"remote|home based|anywhere|distributed", re.I)
PLAIN_REMOTE = re.compile(r"^\W*(fully )?remote\W*$", re.I)  # مكتوب "Remote" بس بدون دولة
FLAGS = re.compile(
    r"(authori[sz]ed to work in[^.]{0,60}|work authori[sz]ation[^.]{0,60}|must (?:be )?(?:reside|live|located|based)[^.]{0,60}"
    r"|(?:located|based|residing) in (?:the )?(?:us|u\.s\.|united states|uk|united kingdom|canada|europe|eu|india|latam|apac)\b[^.]{0,40}"
    r"|visa sponsorship[^.]{0,60}|\b(?:pst|est|cet|gmt|utc)\b[^.]{0,20}(?:time ?zone|hours)[^.]{0,40}|time ?zone[^.]{0,60}"
    r"|\bus[- ]based\b[^.]{0,40}|\bclearance\b[^.]{0,40})", re.I)


def fetch(url, tries=5):
    for i in range(tries):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
            with urllib.request.urlopen(req, timeout=40) as r:
                return json.load(r)
        except urllib.error.HTTPError as e:
            if e.code != 429 or i == tries - 1:
                raise
            time.sleep(5 * (i + 1))


def text(s):
    s = html.unescape(s or "")
    s = re.sub(r"<[^>]+>", " ", s)
    return re.sub(r"\s+", " ", s).strip()


def board_jobs(b):
    ats, co = b["ats"], b["board"]
    out = []
    try:
        if ats == "gh":
            for j in fetch(f"https://boards-api.greenhouse.io/v1/boards/{co}/jobs?content=true")["jobs"]:
                loc = (j.get("location") or {}).get("name", "")
                offices = "; ".join(o.get("name", "") for o in j.get("offices") or [])
                out.append(dict(id=str(j["id"]), title=j["title"], location="; ".join(x for x in [loc, offices] if x),
                                remote=None, dept=", ".join(d["name"] for d in j.get("departments") or []),
                                url=j["absolute_url"], desc=text(j.get("content"))))
        elif ats == "lever":
            for j in fetch(f"https://api.lever.co/v0/postings/{co}?mode=json"):
                c = j.get("categories") or {}
                loc = " | ".join(x for x in [c.get("location", ""), ",".join(c.get("allLocations") or []), j.get("workplaceType", "")] if x)
                out.append(dict(id=j["id"], title=j["text"], location=loc, remote=j.get("workplaceType") == "remote",
                                dept=c.get("team", "") or c.get("department", ""), url=j["hostedUrl"],
                                desc=text(j.get("descriptionPlain", "") + " " + " ".join(l.get("content", "") for l in j.get("lists") or []))))
        elif ats == "ashby":
            for j in fetch(f"https://api.ashbyhq.com/posting-api/job-board/{co}")["jobs"]:
                if not j.get("isListed", True):
                    continue
                locs = [j.get("location", "")] + [s.get("location", "") for s in j.get("secondaryLocations") or []]
                out.append(dict(id=j["id"], title=j["title"], location="; ".join(x for x in locs if x),
                                remote=j.get("isRemote") or j.get("workplaceType") == "Remote",
                                dept=j.get("department", "") or j.get("team", ""), url=j["jobUrl"],
                                desc=text(j.get("descriptionPlain") or j.get("descriptionHtml"))))
    except Exception as e:  # لوحة مش شغّالة اليوم: كمّل بالباقي
        print(f"تخطّي {ats}:{co}: {e}", file=sys.stderr)
        return []
    for j in out:
        j.update(ats=ats, board=co, company=b["name"], key=f"remote-saudi:{ats}:{co}:{j['id']}")
    return out


def eligible(j):
    loc = j["location"]
    is_remote = j["remote"] or REMOTE.search(loc)
    if not is_remote:
        return None
    if GLOBAL.search(loc):
        return "global"
    if MIDEAST.search(loc):
        return "mideast"
    if EMEA.search(loc):
        return "emea"  # السعودية من ضمن EMEA، بس تأكد من الوصف إنه ما في دول محددة
    parts = [x for x in re.split(r"[;|]", loc) if x.strip()]
    if parts and all(PLAIN_REMOTE.search(x) for x in parts):
        return "remote"  # "Remote" بدون دولة: كثير منها أمريكا بس، لازم تقرأ الوصف كامل قبل ما تختار
    return None


def main():
    existing = {r["sourceExternalKey"] for r in json.loads(DATA.read_text(encoding="utf-8"))["records"]}
    boards = json.loads(COMPANIES.read_text(encoding="utf-8"))["boards"]
    with cf.ThreadPoolExecutor(6) as ex:
        jobs = [j for js in ex.map(board_jobs, boards) for j in js]
    cands = []
    for j in jobs:
        scope = eligible(j)
        if not scope or j["key"] in existing:
            continue
        flags = sorted({m.group(0).strip()[:90] for m in FLAGS.finditer(j["desc"])})
        cands.append(dict(key=j["key"], company=j["company"], title=j["title"], location=j["location"], scope=scope,
                          dept=j["dept"], url=j["url"], flags=flags, desc=j["desc"][:1500]))
    out = sys.argv[sys.argv.index("--out") + 1] if "--out" in sys.argv else "/tmp/remote-job-candidates.json"
    Path(out).write_text(json.dumps(cands, ensure_ascii=False, indent=1), encoding="utf-8")
    by = {}
    for c in cands:
        by[c["company"]] = by.get(c["company"], 0) + 1
    print(f"{len(jobs)} وظيفة بكل اللوحات، {len(cands)} مرشّحة جديدة (حُفظت في {out})")
    for co, n in sorted(by.items(), key=lambda x: -x[1]):
        print(f"  {co}: {n}")


if __name__ == "__main__":
    main()
