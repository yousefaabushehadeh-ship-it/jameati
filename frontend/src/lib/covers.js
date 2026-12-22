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
  [/بحث|بحثي|دكتوراه|علوم|طب|مختبر|research|phd|doctoral|postdoc|science|lab/i, [...v('lab', 'navy', 'mint'), ...v('books', 'ice')]],
  [/تبادل|صيفي|سفر|exchange|summer school|summer|mobility|erasmus/i, [...v('passport', 'peach', 'ice'), ...v('globe', 'sky')]],
  [/زمال|fellowship|fellow/i, [...v('books', 'ice', 'mint'), ...v('lab', 'navy')]],
];

// المنح والباقي: تشكيلة واسعة
const GENERAL = [
  ...v('cap', 'navy', 'gold'), ...v('globe', 'sky', 'deep'), ...v('campus', 'sky', 'lilac'),
  ...v('books', 'mint', 'ice'), ...v('passport', 'ice', 'peach'),
];

function hash(s) {
  let h = 2166136261;
  for (let i = 0; i < s.length; i++) h = Math.imul(h ^ s.charCodeAt(i), 16777619);
  return h >>> 0;
}

// الصور الرمادية القديمة (/images/opportunity-N.svg) منعتبرها كأنها مش موجودة
const isRealImage = (src) => !!src && !/\/images\/opportunity-\d+\.svg$/.test(src);

export function fallbackCover(o = {}) {
  const text = `${o.category || ''} ${o.title || ''} ${o.arabicTitle || ''}`;
  const pool = TOPICS.find(([re]) => re.test(text))?.[1] || GENERAL;
  return pool[hash(String(o.slug || o.id || o.title || '')) % pool.length];
}

export function coverFor(o) {
  return isRealImage(o?.coverImage) ? o.coverImage : fallbackCover(o);
}
