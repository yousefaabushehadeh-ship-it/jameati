"""يعيد التحقق من وظائف official-remote-jobs-saudi.json: هل الإعلان ما زال منشورًا على صفحة توظيف الشركة؟

الاستخدام:  python3 tools/remote-jobs/verify.py [--drop]
بدون --drop يطبع الوظائف المغلقة فقط. مع --drop يحذفها من الملف ويحدّث العدّادات،
وبعد الدمج في main يسحبها السيرفر تلقائيًا (الملف completeSnapshot).
بعد الحذف عدّل الرقم في OfficialCatalogImportTest (إجمالي السجلات المستوردة).
"""
import json, sys, time, urllib.request, urllib.error
from pathlib import Path

DATA = Path(__file__).resolve().parents[2] / "backend/src/main/resources/data/official-remote-jobs-saudi.json"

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


def board_ids(ats, co):
    """كل أرقام الوظائف المنشورة حاليًا على لوحة الشركة (طلب واحد لكل لوحة، عشان ما ننحظر 429)."""
    if ats == "gh":
        return {str(j["id"]) for j in fetch(f"https://boards-api.greenhouse.io/v1/boards/{co}/jobs")["jobs"]}
    if ats == "lever":
        return {j["id"] for j in fetch(f"https://api.lever.co/v0/postings/{co}?mode=json")}
    if ats == "ashby":
        return {j["id"] for j in fetch(f"https://api.ashbyhq.com/posting-api/job-board/{co}")["jobs"]}
    raise ValueError(f"unknown ATS {ats}")


def main():
    data = json.loads(DATA.read_text(encoding="utf-8"))
    recs = data["records"]
    boards = {tuple(r["sourceExternalKey"].split(":")[1:3]) for r in recs}
    live = {b: board_ids(*b) for b in sorted(boards)}
    status = [r["sourceExternalKey"].split(":", 3)[3] in live[tuple(r["sourceExternalKey"].split(":")[1:3])] for r in recs]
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
