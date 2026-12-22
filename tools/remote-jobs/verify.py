"""يعيد التحقق من وظائف official-remote-jobs-saudi.json: هل الإعلان ما زال منشورًا على صفحة توظيف الشركة؟

الاستخدام:  python3 tools/remote-jobs/verify.py [--drop]
بدون --drop يطبع الوظائف المغلقة فقط. مع --drop يحذفها من الملف ويحدّث العدّادات،
وبعد الدمج في main يسحبها السيرفر تلقائيًا (الملف completeSnapshot).
بعد الحذف عدّل الرقم في OfficialCatalogImportTest (إجمالي السجلات المستوردة).
"""
import json, sys, urllib.request, urllib.error, concurrent.futures as cf
from pathlib import Path

DATA = Path(__file__).resolve().parents[2] / "backend/src/main/resources/data/official-remote-jobs-saudi.json"

def fetch(url):
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
    with urllib.request.urlopen(req, timeout=40) as r:
        return json.load(r)

_ashby = {}
def is_open(rec):
    _, ats, co, job_id = rec["sourceExternalKey"].split(":", 3)
    try:
        if ats == "gh":
            fetch(f"https://boards-api.greenhouse.io/v1/boards/{co}/jobs/{job_id}")
            return True
        if ats == "lever":
            fetch(f"https://api.lever.co/v0/postings/{co}/{job_id}")
            return True
        if ats == "ashby":
            if co not in _ashby:
                _ashby[co] = {j["id"] for j in fetch(f"https://api.ashbyhq.com/posting-api/job-board/{co}")["jobs"]}
            return job_id in _ashby[co]
    except urllib.error.HTTPError as e:
        if e.code == 404:
            return False
        raise
    raise ValueError(f"unknown ATS {ats}")

def main():
    data = json.loads(DATA.read_text(encoding="utf-8"))
    recs = data["records"]
    for co in {r["sourceExternalKey"].split(":")[2] for r in recs if ":ashby:" in r["sourceExternalKey"]}:
        _ashby[co] = {j["id"] for j in fetch(f"https://api.ashbyhq.com/posting-api/job-board/{co}")["jobs"]}
    with cf.ThreadPoolExecutor(8) as ex:
        status = list(ex.map(is_open, recs))
    closed = [r for r, ok in zip(recs, status) if not ok]
    for r in closed:
        print("مغلقة:", r["organization"], "-", r["title"], r["website"])
    print(f"{len(recs) - len(closed)} مفتوحة من {len(recs)}")
    if "--drop" in sys.argv and closed:
        data["records"] = [r for r, ok in zip(recs, status) if ok]
        n = len(data["records"])
        data["counts"]["JOB"] = n
        data["minimumCounts"]["JOB"] = n
        DATA.write_text(json.dumps(data, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")

if __name__ == "__main__":
    main()
