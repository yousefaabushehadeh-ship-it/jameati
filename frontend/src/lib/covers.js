// صور أغلفة جامعتي للمنح والفرص اللي ما إلها صورة خاصة.
// الصور رسومات SVG خاصة فينا بألوان الموقع (frontend/public/covers)، وما بتعتمد على أي موقع خارجي.
// بنختار الموضوع من نوع الفرصة وعنوانها، وبعدين النسخة حسب الـ slug، فالكروت جنب بعض ما بتكرر نفس الصورة.

const v = (m, ...bgs) => bgs.map((b) => `/covers/${m}-${b}.svg`);

const TOPICS = [
  [/مسابق|جائز|هاكاثون|تحدي|competition|award|prize|hackathon|challenge|olympiad/i, [...v('trophy', 'navy', 'lilac')]],
  [/تطوع|إنساني|انساني|خيري|volunteer|humanitarian|ngo/i, [...v('heart', 'gold', 'ice')]],
  [/مؤتمر|قمة|منتدى|ورش|ملتقى|conference|summit|forum|workshop|seminar|webinar/i, [...v('mic', 'deep', 'peach')]],
  [/ريادة|ابتكار|حاضن|مسرع|ستارت|startup|innovation|entrepreneur|incubat|accelerat/i, [...v('bulb', 'deep', 'sky')]],
  [/تقني|برمج|حاسوب|ذكاء|بيانات|رقمي|tech|software|computer|coding|data|digital|\bai\b|\bit\b/i, [...v('laptop', 'mint', 'sky')]],
  [/تدريب|وظيف|عمل|مهني|internship|intern\b|training|career|job|traineeship/i, [...v('briefcase', 'ice', 'gold')]],
  [/بحث|بحثي|دكتوراه|علوم|طبي|طب\s|مختبر|research|phd|doctoral|postdoc|science|lab/i, [...v('lab', 'navy', 'mint'), ...v('books', 'ice')]],
  [/تبادل|صيفي|سفر|exchange|summer school|summer|mobility|erasmus/i, [...v('passport', 'peach', 'ice'), ...v('globe', 'sky')]],
  [/زمال|fellowship|fellow/i, [...v('books', 'ice', 'mint'), ...v('lab', 'navy')]],
];

// المنح والباقي: تشكيلة واسعة
const GENERAL = [
  ...v('cap', 'navy'), ...v('globe', 'sky'), ...v('campus', 'sky'), ...v('books', 'mint'), ...v('passport', 'ice'),
  ...v('cap', 'gold'), ...v('globe', 'deep'), ...v('campus', 'lilac'), ...v('books', 'ice'), ...v('passport', 'peach'),
];

function hash(s) {
  let h = 2166136261;
  for (let i = 0; i < s.length; i++) h = Math.imul(h ^ s.charCodeAt(i), 16777619);
  // خلط إضافي عشان الـ slugs المتشابهة ما تتجمع على نفس الصورة
  h ^= h >>> 16; h = Math.imul(h, 0x85ebca6b); h ^= h >>> 13; h = Math.imul(h, 0xc2b2ae35); h ^= h >>> 16;
  return h >>> 0;
}

// الصور الرمادية القديمة (/images/opportunity-N.svg) منعتبرها كأنها مش موجودة
const isRealImage = (src) => !!src && !/\/images\/opportunity-\d+\.svg$/.test(src);

function poolFor(o) {
  const text = `${o.category || ''} ${o.title || ''} ${o.arabicTitle || ''}`;
  return TOPICS.find(([re]) => re.test(text))?.[1] || GENERAL;
}

export function fallbackCover(o = {}) {
  const pool = poolFor(o);
  return pool[hash(String(o.slug || o.id || o.title || '')) % pool.length];
}

export function coverFor(o) {
  return isRealImage(o?.coverImage) ? o.coverImage : fallbackCover(o);
}

// لقائمة كروت: نفس الاختيار، بس إذا نفس الرسمة طلعت بآخر 3 كروت بناخذ رسمة ثانية من نفس المجموعة
const motif = (src) => src.split('/').pop().split('-')[0];

export function coversForList(items = []) {
  const recent = [];
  return items.map((o) => {
    let src = coverFor(o);
    if (!isRealImage(o?.coverImage)) {
      const pool = poolFor(o);
      const start = pool.indexOf(src);
      const alt = pool.map((_, k) => pool[(start + k) % pool.length]).find((c) => !recent.includes(motif(c)));
      if (alt) src = alt;
    }
    recent.push(motif(src));
    if (recent.length > 3) recent.shift();
    return src;
  });
}
