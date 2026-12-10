-- منح بننشرها مباشرة على المنصة (بدل ما تمر على مسودات Tab).
-- ملف "متكرر" (Repeatable): Flyway بيعيد تشغيله كل ما يتعدّل، وكل إضافة محمية بـ slug
-- فما بتتكرر، ولو الأدمن عدّل أو حذف المنحة من اللوحة ما بترجع.
-- لإضافة منحة جديدة: انسخ بلوك كامل تحت وغيّر الـ slug والقيم.

-- ===== منحة إرنست ماخ (النمسا) للدراسة بجامعات العلوم التطبيقية 2027/28 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ernst-mach-austria-fh-2027',
  'منحة إرنست ماخ للدراسة في النمسا 2027/28 (بدون آيلتس)',
  true,
  'منحة من الحكومة النمساوية عبر OeAD لطلاب البكالوريوس والماجستير من جامعات خارج أوروبا لقضاء فصل أو فصلين في جامعة علوم تطبيقية نمساوية، بمخصص شهري حوالي 1300 يورو، ومن غير شهادة لغة رسمية.',
  'منحة إرنست ماخ (Ernst Mach Grant) مقدّمة من وزارة التعليم النمساوية وبتديرها الوكالة النمساوية للتعليم والتدويل OeAD، للدراسة فصل أو فصلين في جامعة علوم تطبيقية نمساوية (Fachhochschule).

مين بقدر يقدّم؟
- طلاب البكالوريوس (بعد إنهاء 4 فصول على الأقل) وطلاب الماجستير المسجّلين بجامعة خارج أوروبا (ضمن قائمة الدول المحددة بشروط المنحة).
- العمر 35 سنة أو أقل.
- لازم تكون مقبول مسبقًا كطالب تبادل أو "Free mover" بجامعة علوم تطبيقية نمساوية قبل ما تقدّم.

شو بتغطي؟
- مخصص شهري حوالي 1300 يورو (حسب جامعة FH Salzburg).
- مدة المنحة من 4 لـ 10 أشهر، وأبكر وصول أيلول 2027.
- المنحة ما بتغطي كل المصاريف: السفر والتأمين الصحي الإلزامي ودفعة السكن على حسابك، فلازم يكون معك مصروف إضافي.

اللغة:
- ما في شرط شهادة رسمية زي الآيلتس أو التوفل، بس لازم إنجليزيتك تكون كافية لتدرس تخصصك.

الأوراق المطلوبة:
- رسائل توصية (عليها ترويسة وتاريخ وتوقيع وختم، وما يكون عمرها أكثر من 6 شهور).
- كشف علامات حديث، وشهادة البكالوريوس لطلاب الماجستير.
- جواز سفر بيومتري ساري.
- تأكيد مكتوب من جامعتك إنها رح تعادل 16 ساعة ECTS على الأقل من دراستك بالنمسا، واتفاقية تعلّم (Learning Agreement) إذا الجامعة المستضيفة طلبتها.

آخر موعد: 1 شباط 2027، الساعة 23:59 بتوقيت وسط أوروبا. التقديم أونلاين عبر نظام OeAD، والنتائج بتطلع بالإيميل بتموز 2027.

ملاحظة: OeAD ما بتساعد تلاقي جامعة مستضيفة. تواصل مع مكتب العلاقات الدولية بجامعتك أو مع جامعة علوم تطبيقية نمساوية (القائمة على fachhochschulen.ac.at). وبعض الجامعات بتطلب ترشيح من الجامعة الشريكة قبل الموعد بأسابيع (مثلًا FH Salzburg: 10 كانون الثاني 2027).',
  'منح دراسية',
  'الحكومة النمساوية / OeAD',
  'النمسا',
  'PARTIALLY_FUNDED',
  '2027-02-01',
  null,
  false, true, true,
  'https://oead.at/en/study-research-teaching/overview-grants-and-scholarships/ernst-mach-grant/faq-ernst-mach-grant-fachhochschule',
  'https://www.oead.at/en/to-austria/grants-and-scholarships/ernst-mach-grant/',
  'OeAD', 'https://www.oead.at/en/to-austria/grants-and-scholarships/ernst-mach-grant/',
  '2026-12-10 00:00:00', 'Claude', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ernst-mach-austria-fh-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'ernst-mach-austria-fh-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, 'ALL' from opportunities o
where o.slug = 'ernst-mach-austria-fh-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);
