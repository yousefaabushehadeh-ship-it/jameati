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

// ---------- صور الوظائف ----------
// كل وظيفة بتاخذ رسمة حسب مجالها من عنوانها (برمجة، دعم، مبيعات، ترجمة...)، وإذا ما عرفنا المجال
// بتاخذ رسمة عامة للعمل عن بُعد. الوظائف الجديدة اللي بتنزل كل يوم بتاخذ صورتها لحالها.
const j = (m, ...bgs) => bgs.map((b) => `/covers/job-${m}-${b}.svg`);

const JOB_TOPICS = [
  [/translat|interpret|linguist|language|evaluator|annotat|locali[sz]|conversation specialist|ترجم|لغ/i, [...j('translate', 'gold', 'deep')]],
  [/support|customer|success|service desk|helpdesk|call cent|billing|دعم|خدمة العملاء/i, [...j('headset', 'peach', 'sky')]],
  [/secur|cyber|crypt|risk|أمن/i, [...j('shield', 'navy', 'mint')]],
  [/design|\bux\b|\bui\b|graphic|brand|creative|تصميم/i, [...j('design', 'lilac', 'mint')]],
  [/marketing|social media|\bseo\b|growth|community|developer relations|devrel|تسويق/i, [...j('megaphone', 'peach', 'lilac')]],
  [/sales|account exec|business develop|\bbdr\b|\bsdr\b|partner|revenue|gtm|مبيعات/i, [...j('chart', 'ice', 'lilac')]],
  [/financ|finops|account(ant|ing)|tax|payroll|procure|treasur|محاسب|مالي/i, [...j('finance', 'ice', 'deep')]],
  [/\bhr\b|human resources|talent|recruit|people|موارد بشرية|توظيف/i, [...j('people', 'ice', 'gold')]],
  [/legal|compliance|contract|counsel|lawyer|government affairs|قانون/i, [...j('writing', 'gold', 'sky'), ...j('board', 'peach')]],
  [/author|writer|content|editor|copy|documentation|كاتب|محتوى/i, [...j('writing', 'gold', 'sky')]],
  [/product manager|project manager|program manager|product lead|operations|coordinator|planning|مدير مشروع|عمليات/i, [...j('board', 'sky', 'peach'), ...j('video', 'gold')]],
  [/cloud|infra|devops|sre|site reliab|platform|kubernetes|k8s|storage|network|database|distributed|mlops|سحاب/i, [...j('cloud', 'sky', 'deep'), ...j('code', 'navy')]],
  [/engineer|developer|software|program|kernel|backend|frontend|full.?stack|web|python|golang|data|\bai\b|مطور|مبرمج|برمج|مهندس/i, [...j('code', 'navy', 'sky', 'mint'), ...j('cloud', 'sky'), ...j('home', 'mint')]],
];

const JOB_GENERAL = [...j('home', 'ice', 'mint'), ...j('video', 'gold', 'lilac'), ...j('board', 'sky'), ...j('people', 'ice')];

function jobPool(it) {
  const text = `${it.title || ''} ${it.arabicTitle || ''}`;
  return JOB_TOPICS.find(([re]) => re.test(text))?.[1] || JOB_GENERAL;
}

export function jobCover(it = {}) {
  if (it.image) return it.image;
  const pool = jobPool(it);
  return pool[hash(String(it.slug || it.id || it.title || '')) % pool.length];
}

// للقائمة: إذا نفس الصورة بالضبط طلعت بآخر 3 كروت بناخذ نسخة ثانية من نفس المجال
export function jobCoversForList(items = []) {
  const recent = [];
  return items.map((it) => {
    let src = jobCover(it);
    if (!it.image) {
      const pool = jobPool(it);
      const start = pool.indexOf(src);
      src = pool.map((_, k) => pool[(start + k) % pool.length]).find((c) => !recent.includes(c)) || src;
    }
    recent.push(src);
    if (recent.length > 3) recent.shift();
    return src;
  });
}
