"""يضيف وظائف مختارة من مرشّحات discover.py لملف الوظائف بنفس قالب السجلات الموجودة.

الاستخدام:  python3 tools/remote-jobs/add.py picks.json [--candidates /tmp/remote-job-candidates.json] [--date YYYY-MM-DD]

picks.json = قائمة، كل عنصر:
  {"key": "remote-saudi:gh:canonical:123", "field": "هندسة برمجيات", "level": "خبرة متوسطة",
   "featured": false, "note": "جملة عربية اختيارية عن شرط مهم (لغة، ساعات عمل...)"}
field من: هندسة برمجيات، بنية تحتية وسحابة، بيانات وذكاء اصطناعي، أمن معلومات، دعم فني ونجاح العملاء،
  مبيعات وتطوير أعمال، تسويق ومحتوى ومجتمع، إدارة منتجات ومشاريع، تصميم منتجات، موارد بشرية وتوظيف،
  مالية ومحاسبة، قانون وامتثال، ترجمة ولغات، عمليات وإدارة.
level من: مناسبة لحديثي التخرج والمبتدئين، خبرة متوسطة، خبرة متقدمة، خبرة متقدمة أو قيادية.
"""
import datetime, hashlib, json, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "backend/src/main/resources/data/official-remote-jobs-saudi.json"
COMPANIES = Path(__file__).with_name("companies.json")
ATS_NAME = {"gh": "Greenhouse", "lever": "Lever", "ashby": "Ashby"}


def arg(name, default):
    return sys.argv[sys.argv.index(name) + 1] if name in sys.argv else default


def slugify(s):
    return re.sub(r"-+", "-", re.sub(r"[^a-z0-9]+", "-", s.lower())).strip("-")[:70].strip("-")


def build(c, p, about, day):
    dmy = "-".join(reversed(day.split("-")))
    ats = c["key"].split(":")[1]
    loc = c["location"][:300]
    if c["scope"] == "mideast" and re.search(r"saudi|\bksa\b|riyadh|jeddah", loc, re.I):
        country, where = "السعودية (عن بُعد)", "مخصّصة للعمل من السعودية"
        loc_line = "الإعلان يحدد السعودية صراحة كمكان للعمل عن بُعد."
    elif c["scope"] == "mideast":
        country, where = "الشرق الأوسط (عن بُعد)", "مفتوحة للتقديم من الشرق الأوسط ومنه السعودية"
        loc_line = "الإعلان يشمل منطقة الشرق الأوسط، والسعودية منها."
    elif c["scope"] == "emea":
        country, where = "أوروبا والشرق الأوسط وأفريقيا (عن بُعد)", "مفتوحة للتقديم من منطقة أوروبا والشرق الأوسط وأفريقيا"
        loc_line = "يعني ذلك أن الشركة تقبل التقديم من دول أوروبا والشرق الأوسط وأفريقيا، والسعودية منها."
    else:
        country, where = "من أي دولة (عن بُعد)", "مفتوحة للتقديم من أي دولة ومنها السعودية"
        loc_line = "يعني ذلك أن الشركة تقبل التقديم من أي دولة، والسعودية منها."
    content = [
        f"الشركة: {c['company']}. {about}",
        f"المسمى الوظيفي: {c['title']}. المجال: {p['field']}. المستوى: {p['level']}.",
        f"مكان العمل كما تذكره الشركة في إعلانها: «{loc}». {loc_line}",
    ]
    if p.get("note"):
        content.append(p["note"].strip())
    content += [
        f"تحققنا في {dmy} أن الإعلان ما زال منشورًا على صفحة التوظيف الرسمية للشركة (عبر {ATS_NAME[ats]}) وأن رابط التقديم يعمل. الوظائف تُغلق دون إشعار، لذلك افتح الرابط وتأكد من الشروط والخبرة المطلوبة واللغة قبل التقديم.",
        "التقديم مجاني من الرابط الرسمي، ولا تطلب الشركات الجادة أي رسوم توظيف. جامعتي ليست جهة التوظيف.",
        "تريد ملف تقديم قوي لهذه الوظيفة؟ أرسل رابطها ومؤهلاتك لفريق جامعتي عبر واتساب، نحلّل توافقك ونجهّز لك سيرة ذاتية ورسالة تقديم أو نقدّم عنك (باقات العمل عن بُعد في صفحة /remote-work).",
    ]
    co_slug = slugify(c["company"])
    slug = f"remote-{co_slug}-{slugify(c['title'])}-{hashlib.sha1(c['key'].encode()).hexdigest()[:8]}"
    return {
        "type": "JOB",
        "sourceExternalKey": c["key"],
        "slug": slug,
        "title": c["title"].strip(),
        "summary": f"وظيفة عن بُعد لدى {c['company']} في مجال {p['field']}، {where}. تحققنا من الإعلان الرسمي بتاريخ {dmy}.",
        "content": "\n".join(content),
        "category": "وظائف عن بُعد للسعودية",
        "organization": c["company"],
        "country": country,
        "image": None,
        "website": c["url"],
        "featured": bool(p.get("featured", False)),
        "published": True,
        "rating": None,
        "meta": f"عن بُعد · {p['field']} · تحقق {day}",
        "sourceName": f"{c['company']} Careers",
        "sourceUrl": c["url"],
        "officialUrl": c["url"],
        "verifiedAt": day,
        "license": None,
        "attributes": {
            "نوع العمل": "عن بُعد بالكامل",
            "التقديم من السعودية": "متاح",
            "مكان العمل في الإعلان": loc,
            "المجال": p["field"],
            "المستوى": p["level"],
            "آخر تحقق": day,
            "أُضيفت": day,
            "recordKind": "job-listing",
            "remote": True,
            "remoteSaudi": True,
            "publicSourceLink": True,
            "listingsCopied": False,
        },
    }


def main():
    picks = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))
    cands = {c["key"]: c for c in json.loads(Path(arg("--candidates", "/tmp/remote-job-candidates.json")).read_text(encoding="utf-8"))}
    about = {(b["ats"], b["board"]): b["about"] for b in json.loads(COMPANIES.read_text(encoding="utf-8"))["boards"]}
    day = arg("--date", datetime.date.today().isoformat())
    data = json.loads(DATA.read_text(encoding="utf-8"))
    keys = {r["sourceExternalKey"] for r in data["records"]}
    slugs = {r["slug"] for r in data["records"]}
    added = []
    for p in picks:
        c = cands[p["key"]]
        if c["key"] in keys:
            print("موجودة أصلًا، تخطّي:", c["key"])
            continue
        _, ats, board, _ = c["key"].split(":", 3)
        rec = build(c, p, about[(ats, board)], day)
        assert rec["slug"] not in slugs, rec["slug"]
        data["records"].insert(0, rec)  # الأحدث أولًا
        keys.add(c["key"]); slugs.add(rec["slug"])
        added.append(rec)
    n = len(data["records"])
    data["counts"]["JOB"] = n
    data["minimumCounts"]["JOB"] = n
    data["verifiedAt"] = day
    data["version"] = f"official-remote-jobs-saudi-{day}.1"
    DATA.write_text(json.dumps(data, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    log = Path(__file__).with_name("log.md")
    with log.open("a", encoding="utf-8") as f:
        for r in added:
            f.write(f"| {day} | {r['organization']} | {r['title']} | {r['attributes']['مكان العمل في الإعلان'][:60]} | {r['website']} |\n")
    print(f"انضافت {len(added)} وظيفة، المجموع {n}")


if __name__ == "__main__":
    main()
