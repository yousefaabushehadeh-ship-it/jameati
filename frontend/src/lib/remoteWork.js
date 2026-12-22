// باقات جامعتي للعمل عن بُعد (أسعار السوق السعودي بالريال)
export const WHATSAPP_NUMBER = '962792858151';
export const waLink = (text) => `https://wa.me/${WHATSAPP_NUMBER}${text ? `?text=${encodeURIComponent(text)}` : ''}`;

export const REMOTE_PACKAGES = [
  {
    code: 'FILE',
    n: '1',
    title: 'باقة ملف التقديم',
    price: { SAR: 150, JOD: 30 },
    when: 'إذا كنت مؤهلًا للوظيفة',
    icon: 'file',
    perks: ['سيرة ذاتية مخصصة للإعلان.', 'رسالة تقديم احترافية.', 'مراجعة بشرية متخصصة.', 'تستلم ملفك جاهزًا وتقدّم بنفسك.'],
  },
  {
    code: 'FULL',
    n: '2',
    title: 'باقة التقديم المتكامل',
    price: { SAR: 200, JOD: 40 },
    when: 'إذا كنت مؤهلًا وتريد أن نتولى التقديم عنك',
    icon: 'briefcase',
    featured: true,
    perks: ['جميع خدمات الباقة الأولى.', 'تعبئة طلب التقديم نيابةً عنك بموافقتك، عندما تسمح الجهة بذلك.', 'تسليمك نسخة أو إثبات إتمام التقديم.'],
  },
  {
    code: 'SKILLS',
    n: '3',
    title: 'باقة التأهيل الوظيفي',
    price: { SAR: 150, JOD: 30 },
    when: 'إذا كانت تنقصك المهارات المطلوبة',
    icon: 'cap',
    perks: ['تحليل الفجوة بين مؤهلاتك ومتطلبات الوظيفة.', 'مسار تعلم شخصي خطوة بخطوة.', 'روابط فيديوهات يوتيوب ودورات مناسبة.', 'تطبيقات عملية تساعدك على تطوير المهارات المطلوبة.'],
  },
];

export const CURRENCIES = { SAR: { label: 'ريال', name: 'الريال السعودي', country: 'السعودية' }, JOD: { label: 'دينار', name: 'الدينار الأردني', country: 'الأردن' } };

// نخمّن بلد الزائر من المنطقة الزمنية ولغة المتصفح (بدون أي خدمة خارجية):
// الأردن -> دينار، غير هيك -> ريال. الزائر بيقدر يبدّل والاختيار بينحفظ.
const KEY = 'jameati_rw_currency';
export function detectCurrency() {
  try {
    const q = new URLSearchParams(window.location.search).get('currency')?.toUpperCase();
    if (CURRENCIES[q]) return q;
    const saved = localStorage.getItem(KEY);
    if (CURRENCIES[saved]) return saved;
    const tz = Intl.DateTimeFormat().resolvedOptions().timeZone || '';
    if (tz === 'Asia/Amman') return 'JOD';
    if (tz === 'Asia/Riyadh') return 'SAR';
    const langs = navigator.languages || [navigator.language || ''];
    if (langs.some((l) => /-JO$/i.test(l))) return 'JOD';
  } catch { /* ignore */ }
  return 'SAR';
}
export const saveCurrency = (c) => { try { localStorage.setItem(KEY, c); } catch { /* ignore */ } };

export const packageMessage = (p, cur = 'SAR') =>
  p
    ? `مرحبًا جامعتي، أريد ${p.title} (${p.price[cur]} ${CURRENCIES[cur].label}).\nرابط إعلان الوظيفة: \nمؤهلاتي وخبراتي: `
    : 'مرحبًا جامعتي، لقيت وظيفة عن بُعد وأريد تحليل مدى توافقي معها.\nرابط إعلان الوظيفة: \nمؤهلاتي وخبراتي: ';

// وظائف عن بُعد متحقق منها ومتاحة للتقديم من السعودية (data/official-remote-jobs-saudi.json)
export const REMOTE_JOBS_CATEGORY = 'وظائف عن بُعد للسعودية';
export const REMOTE_JOBS_PATH = `/jobs?category=${encodeURIComponent(REMOTE_JOBS_CATEGORY)}`;
export const jobMessage = (job, url) =>
  `مرحبًا جامعتي، أريد مساعدتكم في التقديم على وظيفة عن بُعد: ${job.title} لدى ${job.organization || ''}.\nرابط الوظيفة: ${url}\nمؤهلاتي وخبراتي: `;
