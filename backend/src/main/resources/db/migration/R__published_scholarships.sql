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

-- ===== إيراسموس موندوس Choreomundus (ماجستير الرقص والتراث) 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'choreomundus-erasmus-mundus-2027',
  'منحة إيراسموس موندوس Choreomundus لماجستير الرقص والتراث 2027',
  true,
  'منحة ممولة بالكامل من الاتحاد الأوروبي لماجستير مشترك بين ليتوانيا واليونان وفرنسا وبريطانيا: إعفاء كامل من الرسوم وراتب 1400 يورو شهريًا لمدة سنتين. آخر موعد 15 كانون الثاني 2027.',
  'ماجستير Choreomundus هو برنامج إيراسموس موندوس مشترك (سنتين) بيدرس الرقص والحركة كمعرفة عملية وتراث ثقافي، بين أربع جامعات: Vytautas Magnus بليتوانيا (المنسّقة)، وجامعة أثينا الوطنية باليونان، وجامعة Clermont Auvergne بفرنسا، وجامعة Roehampton ببريطانيا.

شو بتغطي المنحة؟
- إعفاء كامل من الرسوم الدراسية.
- راتب شهري 1400 يورو لمدة 24 شهر.
- في حوالي 17 منحة كاملة، وباقي المقبولين ممكن ياخدوا إعفاء من الرسوم بدون الراتب.

مين بقدر يقدّم؟
- مفتوحة لكل الجنسيات.
- شهادة بكالوريوس (180 ECTS على الأقل) بمعدل 60% أو أكثر.
- الأولوية لتخصصات العلوم الإنسانية والاجتماعية (دراسات الرقص، الأنثروبولوجيا، التراث)، والتخصصات الثانية مقبولة إذا عندك خبرة موثّقة بالرقص أو الحركة.
- لازم يكون عندك خبرة عملية بالحركة أو الرقص.

اللغة:
- إنجليزي بمستوى B2: مثلًا IELTS 5.5 إلى 6.5 أو TOEFL iBT 87 أو Duolingo 100 إلى 125، أو إذا شهادتك السابقة كلها بالإنجليزي.

آخر موعد: 15 كانون الثاني 2027 (23:59 بتوقيت شرق أوروبا)، والدراسة بتبلّش 1 أيلول 2027.',
  'منح دراسية',
  'الاتحاد الأوروبي / Erasmus Mundus',
  'ليتوانيا، اليونان، فرنسا، بريطانيا',
  'FULLY_FUNDED',
  '2027-01-15',
  null,
  false, false, true,
  'https://choreomundus.org/',
  'https://choreomundus.org/for-applicants/how-to-apply/',
  'Choreomundus', 'https://choreomundus.org/',
  '2026-12-10 00:00:00', 'Claude', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'choreomundus-erasmus-mundus-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'choreomundus-erasmus-mundus-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, 'ALL' from opportunities o
where o.slug = 'choreomundus-erasmus-mundus-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح جامعة حمد بن خليفة (قطر) للماجستير والدكتوراه 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'hbku-graduate-scholarships-2027',
  'منح جامعة حمد بن خليفة في قطر للماجستير والدكتوراه 2027',
  true,
  'جامعة حمد بن خليفة بالدوحة بتعطي طلاب الدراسات العليا الدوليين إعفاء من الرسوم وراتب شهري حسب البرنامج، والتقديم على المنحة بيصير تلقائيًا مع طلب القبول. آخر موعد للدوليين 1 شباط 2027.',
  'جامعة حمد بن خليفة (HBKU) في مؤسسة قطر بالدوحة بتدرس كل التخصصات تقريبًا (هندسة، علوم حاسوب، علوم صحية، قانون، علوم إنسانية واجتماعية، دراسات إسلامية).

شو بتغطي المنحة؟ (حسب البرنامج ومدى توفر التمويل)
- إعفاء من الرسوم الدراسية: ممكن يوصل 100% للدكتوراه، وجزئي لكثير من برامج الماجستير.
- راتب شهري للطلاب الدوليين المقبولين بالمنحة، وتذكرة سفر.
- المنحة تنافسية، والقبول بالجامعة ما بيضمن المنحة.

مين بقدر يقدّم؟
- كل الجنسيات.
- للماجستير: بكالوريوس بتخصص قريب، وللدكتوراه: ماجستير بتخصص قريب.
- كثير من البرامج بتطلب معدل 3.0 من 4 على الأقل، ولازم تحقق شروط اللغة الإنجليزية للبرنامج.

كيف تقدّم؟
- ما في طلب منحة منفصل: لما تقدّم على القبول، بيتم النظر بطلبك للتمويل تلقائيًا.

آخر موعد: 1 شباط 2027 للطلاب الدوليين (التقديم فتح من 1 تشرين الأول 2026).',
  'منح دراسية',
  'جامعة حمد بن خليفة (HBKU)',
  'قطر',
  'PARTIALLY_FUNDED',
  '2027-02-01',
  null,
  false, false, true,
  'https://hbku.edu.qa/admissions',
  'https://hbkuqa.elluciancrmrecruit.com/Apply',
  'HBKU', 'https://hbku.edu.qa/admissions',
  '2026-12-10 00:00:00', 'Claude', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'hbku-graduate-scholarships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'hbku-graduate-scholarships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, 'ALL' from opportunities o
where o.slug = 'hbku-graduate-scholarships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الحكومة الصينية CSC بجامعة نورث وسترن بوليتكنك NWPU 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'nwpu-csc-scholarship-2027',
  'منحة الحكومة الصينية في جامعة نورث وسترن بوليتكنك (NWPU) 2027',
  true,
  'منحة CSC (النوع B) للماجستير والدكتوراه بجامعة NWPU في شيآن، الصين: رسوم وسكن وتأمين صحي وراتب شهري 3000 يوان للماجستير و3500 للدكتوراه. آخر موعد 28 شباط 2027.',
  'جامعة نورث وسترن بوليتكنك (NWPU) في مدينة شيآن من أقوى جامعات الصين بالهندسة والطيران والفضاء، وبتقدّم منحة الحكومة الصينية (CSC – برنامج الجامعات، النوع B).

شو بتغطي المنحة الكاملة؟
- الرسوم الدراسية.
- السكن الجامعي.
- التأمين الصحي.
- راتب شهري: 3000 يوان للماجستير، و3500 يوان للدكتوراه.

مين بقدر يقدّم؟
- الطلاب الدوليين لدرجة الماجستير أو الدكتوراه.
- لازم تحقق شروط القبول بالجامعة، ومنها مستوى الإنجليزي، وموافقة مشرف.

كيف تقدّم؟
1. قدّم على موقع CSC (campuschina.org)، ورقم الجامعة (Agency No.) هو 10699، والنوع Type B.
2. قدّم على بوابة القبول بالجامعة admission.nwpu.edu.cn.
3. ابعت رقم طلب CSC على إيميل القبول admission-pg@nwpu.edu.cn.

المواعيد (2027):
- الدفعة الأولى: 1 تشرين الثاني لـ 31 كانون الأول 2026.
- الدفعة الثانية: 1 كانون الثاني لـ 28 شباط 2027.',
  'منح دراسية',
  'جامعة نورث وسترن بوليتكنك (NWPU) / الحكومة الصينية',
  'الصين',
  'FULLY_FUNDED',
  '2027-02-28',
  null,
  false, false, true,
  'https://studyat.nwpu.edu.cn/info/1009/10571.htm',
  'https://admission.nwpu.edu.cn/',
  'NWPU', 'https://studyat.nwpu.edu.cn/info/1009/10571.htm',
  '2026-12-10 00:00:00', 'Claude', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'nwpu-csc-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'nwpu-csc-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, 'ALL' from opportunities o
where o.slug = 'nwpu-csc-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة إيفل للتميز (فرنسا) 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'eiffel-excellence-france-2027',
  'منحة إيفل للتميز من الحكومة الفرنسية 2027 (ماجستير ودكتوراه)',
  true,
  'منحة الحكومة الفرنسية للطلاب الدوليين: 1200 يورو شهريًا للماجستير و2000 للدكتوراه، مع السفر والتأمين. الطالب ما بقدّم بنفسه: الجامعة الفرنسية بترشّحه قبل 6 كانون الثاني 2027.',
  'منحة France Excellence Eiffel من وزارة الخارجية الفرنسية، بتديرها Campus France، لجذب الطلاب الدوليين المتميزين للماجستير والدكتوراه بفرنسا.

التخصصات:
- علوم وتكنولوجيا: الأحياء والصحة، التحول البيئي، الرياضيات والعلوم الرقمية، العلوم الهندسية.
- علوم إنسانية واجتماعية: التاريخ، اللغة والحضارة الفرنسية، القانون والعلوم السياسية، الاقتصاد والإدارة.

شو بتغطي؟
- راتب شهري 1200 يورو للماجستير، و2000 يورو للدكتوراه.
- تذكرة السفر الدولية، والتنقل داخل فرنسا، والتأمين الصحي، ومساعدة بإيجاد سكن، ونشاطات ثقافية.
- ما بتغطي الرسوم الدراسية.

كيف تقدّم؟ (مهم)
- الطالب ما بقدّم مباشرة. لازم تتواصل مع مكتب العلاقات الدولية بالجامعة الفرنسية اللي بدك تدرس فيها، وهي بترشّحك وبتقدّم الطلب عن طريق Campus France.
- أي طلب بيوصل من الطالب نفسه بيترفض.

آخر موعد: الجامعات بتقدّم ترشيحاتها لحد 6 كانون الثاني 2027 تقريبًا، فتواصل مع الجامعة بأسرع وقت لأن كل جامعة إلها موعد داخلي أبكر.',
  'منح دراسية',
  'الحكومة الفرنسية / Campus France',
  'فرنسا',
  'PARTIALLY_FUNDED',
  '2027-01-06',
  null,
  false, false, true,
  'https://www.campusfrance.org/en/the-france-excellence-eiffel-scholarship-program',
  'https://www.campusfrance.org/en/the-france-excellence-eiffel-scholarship-program',
  'Campus France', 'https://www.campusfrance.org/en/the-france-excellence-eiffel-scholarship-program',
  '2026-12-10 00:00:00', 'Claude', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'eiffel-excellence-france-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'eiffel-excellence-france-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, 'ALL' from opportunities o
where o.slug = 'eiffel-excellence-france-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الحكومة الدنماركية لغير الأوروبيين 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'danish-government-scholarships-2027',
  'منح الحكومة الدنماركية للطلاب من خارج أوروبا 2027',
  true,
  'الجامعات الدنماركية بتوزع منح حكومية للطلاب من خارج الاتحاد الأوروبي: إعفاء كامل أو جزئي من الرسوم و/أو مخصص للمعيشة. التقديم عن طريق الجامعة مع طلب القبول.',
  'منح الحكومة الدنماركية (Danish Government Scholarships) مخصصة للطلاب من خارج الاتحاد الأوروبي والمنطقة الاقتصادية الأوروبية وسويسرا، اللي بدهم يدرسوا درجة كاملة بالدنمارك.

شو بتغطي؟
- إعفاء كامل أو جزئي من الرسوم الدراسية.
- و/أو منحة شهرية للمعيشة.
- كل جامعة بتقرر مين ياخد المنحة وقديش.

مين بقدر يقدّم؟
- مواطن دولة من خارج الاتحاد الأوروبي/EEA/سويسرا.
- مقبول ببرنامج درجة كاملة بجامعة دنماركية، ومعك إقامة دراسية.
- ما بتشمل مؤسسات الفنون.

كيف تقدّم؟
- الجامعات هي اللي بتدير المنح. بالعادة بتختار ضمن طلب القبول نفسه أو بنموذج منفصل، فشوف صفحة المنح بالجامعة اللي بدك إياها.
- جامعات بتقدّمها: جامعة كوبنهاغن، Aarhus، DTU، جامعة جنوب الدنمارك SDU، Roskilde وغيرها.

آخر موعد: حسب الجامعة. مواعيد قبول الماجستير للطلاب من خارج أوروبا بتكون عادة بين كانون الثاني وآذار 2027 للدراسة بأيلول 2027.',
  'منح دراسية',
  'الحكومة الدنماركية / الجامعات الدنماركية',
  'الدنمارك',
  'PARTIALLY_FUNDED',
  null,
  'حسب الجامعة (غالبًا بين كانون الثاني وآذار 2027)',
  false, false, true,
  'https://studyindenmark.dk/study-options/scholarships',
  'https://studyindenmark.dk/study-options/scholarships',
  'Study in Denmark', 'https://studyindenmark.dk/study-options/scholarships',
  '2026-12-10 00:00:00', 'Claude', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'danish-government-scholarships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'danish-government-scholarships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, 'ALL' from opportunities o
where o.slug = 'danish-government-scholarships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة NL Scholarship (هولندا) 2027-2028 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'nl-scholarship-netherlands-2027',
  'منحة NL Scholarship للدراسة في هولندا 2027-2028',
  true,
  'منحة من الحكومة الهولندية والجامعات للطلاب من خارج أوروبا: 5000 يورو بالسنة الأولى لدراسة البكالوريوس أو الماجستير. التقديم عن طريق الجامعة، والموعد حسب كل جامعة.',
  'منحة NL Scholarship (اسمها القديم Holland Scholarship) مموّلة من وزارة التعليم الهولندية والجامعات الهولندية المشاركة.

شو بتغطي؟
- مبلغ 5000 يورو مرة وحدة بالسنة الأولى من الدراسة.
- هي منحة جزئية ومش بتغطي كل الرسوم، فبتنفع مع منح ثانية أو تمويل شخصي.

مين بقدر يقدّم؟
- الطلاب من خارج المنطقة الاقتصادية الأوروبية (EEA).
- متقدم لبرنامج بكالوريوس أو ماجستير بدوام كامل بجامعة هولندية مشاركة (جامعات بحثية وجامعات علوم تطبيقية).
- تحقق شروط القبول بالجامعة.
- ما عندك شهادة سابقة من مؤسسة تعليمية هولندية.

كيف تقدّم؟
- اختار الجامعة من قائمة المشاركين على موقع Study in NL، وقدّم حسب تعليمات صفحة المنحة عندها.

آخر موعد: حسب الجامعة، وكثير من الجامعات موعدها 1 شباط 2027 للدراسة بأيلول 2027.',
  'منح دراسية',
  'الحكومة الهولندية / الجامعات الهولندية',
  'هولندا',
  'PARTIALLY_FUNDED',
  null,
  'حسب الجامعة (كثير منها 1 شباط 2027)',
  false, false, true,
  'https://studyinnl.org/finances/nl-scholarship',
  'https://www.studyinnl.org/scholarships/highlighted-scholarships/holland-scholarship/participating-research-universities',
  'Study in NL', 'https://studyinnl.org/finances/nl-scholarship',
  '2026-12-10 00:00:00', 'Claude', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'nl-scholarship-netherlands-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'nl-scholarship-netherlands-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, 'ALL' from opportunities o
where o.slug = 'nl-scholarship-netherlands-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== برنامج متطوعي الأمم المتحدة UNV (تطوع دولي مدفوع المصاريف) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'un-volunteers-talent-pool-2027',
  'برنامج متطوعي الأمم المتحدة (UNV) للتطوع الدولي',
  true,
  'برنامج الأمم المتحدة للمتطوعين بيوفر مهام تطوعية حول العالم مع مخصص معيشة شهري وتأمين وتذاكر سفر. التسجيل مفتوح طول السنة عبر منصة UNV، من عمر 18 سنة.',
  'برنامج متطوعي الأمم المتحدة (UNV) بيديره برنامج الأمم المتحدة الإنمائي، وبيرسل متطوعين لدعم وكالات الأمم المتحدة بمجالات التنمية والإغاثة والصحة والتعليم وبناء السلام، داخل بلدك أو بدولة ثانية.

الفئات:
- متطوع شباب الأمم المتحدة أو متطوع جامعي: العمر 18 لـ 26 سنة، وخبرة من 0 لـ 3 سنين.
- متطوع متخصص: العمر 27 لـ 80 سنة، وخبرة من 3 لـ 15 سنة.
- متطوع خبير: العمر 35 لـ 80 سنة، وخبرة 15 سنة أو أكثر.

الشروط العامة:
- دبلوم تقني عالي أو بكالوريوس أو ماجستير لأغلب المهام.
- إتقان الإنجليزية أو الفرنسية أو الإسبانية (وحدة على الأقل).
- الخبرة بالتطوع أو العمل بدول نامية ميزة إضافية.

شو بتوفر المهمة؟
- مخصص معيشة شهري (Volunteer Living Allowance) بيختلف حسب الدولة.
- تأمين صحي وتأمين حياة.
- تذاكر السفر في بداية ونهاية المهمة للمتطوعين الدوليين.
- مدة المهمة بتختلف، وكثير منها من 6 أشهر لسنة وقابلة للتمديد.

كيف تقدّم؟
- سجّل ملفك بمنصة UNV (Global Talent Pool) وقدّم على المهام المعلنة اللي بتناسبك. التسجيل مفتوح طول السنة.

انتبه: التقديم مجاني تمامًا، وأي جهة بتطلب منك رسوم باسم الأمم المتحدة احتيال.',
  'تطوع',
  'برنامج الأمم المتحدة للمتطوعين (UNV)',
  'دول متعددة',
  'FULLY_FUNDED',
  null,
  'مفتوح طول السنة',
  true, false, true,
  'https://www.unv.org/become-volunteer/volunteer-abroad/requirements',
  'https://app.unv.org/',
  'UNV', 'https://www.unv.org/become-volunteer/volunteer-abroad/requirements',
  '2026-12-10 00:00:00', 'Claude', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'un-volunteers-talent-pool-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'un-volunteers-talent-pool-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, 'ALL' from opportunities o
where o.slug = 'un-volunteers-talent-pool-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الحكومة الهنغارية Stipendium Hungaricum 2027/28 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'stipendium-hungaricum-2027',
  'منحة الحكومة الهنغارية Stipendium Hungaricum 2027/28',
  true,
  'منحة حكومية للدراسة في هنغاريا (بكالوريوس، ماجستير، دكتوراه) بإعفاء كامل من الرسوم وراتب شهري وسكن وتأمين صحي، لـ 14 دولة عربية. آخر موعد 15 كانون الثاني 2027.',
  'منحة Stipendium Hungaricum من الحكومة الهنغارية، وبتديرها مؤسسة Tempus العامة، للدراسة بجامعات هنغاريا بالإنجليزي أو بالهنغاري.

مين بقدر يقدّم؟
- مواطنين الدول الشريكة، ومنها 14 دولة عربية: مصر، البحرين، المغرب، لبنان، فلسطين، الجزائر، العراق (ومنه إقليم كردستان)، اليمن، سوريا، ليبيا، عُمان، الأردن، الإمارات، السودان.
- لازم الجهة المرسلة ببلدك (عادة وزارة التعليم العالي) ترشّحك، وإلا طلبك ما بينقبل.
- مواليد قبل 1 أيلول 2009 (إلا برامج الرقص).
- مش مسموح لحاملي الجنسية الهنغارية أو الجنسية المزدوجة.

شو بتغطي؟
- إعفاء كامل من الرسوم الدراسية.
- راتب شهري: 43,700 فورنت للبكالوريوس والماجستير، و140,000 فورنت للدكتوراه بأول 4 فصول وبيرتفع لـ 180,000 بعدها.
- سكن جامعي مجاني إذا متوفر، أو 40,000 فورنت شهريًا بدل سكن.
- تأمين صحي، وتأمين إضافي لحد 65,000 فورنت بالسنة.
- انتبه: الموقع الرسمي بقول إن هالمبالغ ما بتغطي كل مصاريف المعيشة، فلازم يكون معك مصروف إضافي.

اللغة:
- كل برنامج إله شروطه. البرامج بالإنجليزي بتطلب مستوى الجامعة المستضيفة، والبرامج بالهنغاري بتطلب لغة كافية أو سنة تحضيرية.

كيف تقدّم؟
- أونلاين عبر apply.stipendiumhungaricum.hu، وبتختار لحد برنامجين.
- بعض الجهات المرسلة بالدول العربية إلها إجراءات أو مواعيد داخلية أبكر، فتواصل معها بكير.

آخر موعد: 15 كانون الثاني 2027، الساعة 2 الظهر بتوقيت وسط أوروبا.',
  'منح دراسية',
  'الحكومة الهنغارية / Tempus Public Foundation',
  'هنغاريا',
  'FULLY_FUNDED',
  '2027-01-15',
  null,
  false, false, true,
  'https://stipendiumhungaricum.hu/',
  'https://apply.stipendiumhungaricum.hu/',
  'Stipendium Hungaricum', 'https://stipendiumhungaricum.hu/wp-content/uploads/2026/12/BA_MA_OTM_Call_for_Applications_2027_28.pdf',
  '2026-12-14 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'stipendium-hungaricum-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير' union all select 'دكتوراه') d
where o.slug = 'stipendium-hungaricum-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat union all select 'البحرين' union all select 'المغرب' union all select 'لبنان' union all select 'فلسطين' union all select 'الجزائر' union all select 'العراق' union all select 'اليمن' union all select 'سوريا' union all select 'ليبيا' union all select 'عُمان' union all select 'الأردن' union all select 'الإمارات' union all select 'السودان') n
where o.slug = 'stipendium-hungaricum-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة غيتس كامبريدج (بريطانيا) 2027/28 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'gates-cambridge-2027',
  'منحة غيتس كامبريدج للماجستير والدكتوراه في جامعة كامبريدج 2027/28',
  true,
  'من أقوى المنح بالعالم: ممولة بالكامل للدراسات العليا بجامعة كامبريدج لكل الجنسيات من خارج بريطانيا، بتغطي الرسوم وراتب حوالي 23 ألف جنيه بالسنة وتذاكر الطيران. آخر موعد 6 كانون الثاني 2027 (حسب التخصص).',
  'منحة Gates Cambridge بتموّلها مؤسسة بيل وميليندا غيتس، وبتنعطى لحوالي 70 طالب كل سنة من خارج بريطانيا لدراسة أي تخصص دراسات عليا بجامعة كامبريدج.

مين بقدر يقدّم؟
- أي جنسية من خارج بريطانيا (الطلاب العرب مؤهلين).
- مقدّم على برنامج ماجستير أو دكتوراه بدوام كامل بجامعة كامبريدج.
- بيختاروا على أساس التميز الأكاديمي، والقيادة، والالتزام بتحسين حياة الآخرين.

شو بتغطي؟
- الرسوم الدراسية كاملة.
- مخصص معيشة 23,152 جنيه إسترليني لـ 12 شهر (حسب أسعار 2026/27).
- تذكرة طيران بأول الدراسة وبآخرها.
- رسوم الفيزا ورسوم التأمين الصحي البريطاني (IHS).
- منح إضافية حسب الحاجة (تطوير أكاديمي، أطفال، عمل ميداني).

كيف تقدّم؟
- بتقدّم على البرنامج من بوابة القبول بجامعة كامبريدج، وبتختار منحة غيتس بنفس الطلب وبتكتب الأجوبة الخاصة فيها.

آخر موعد: لغير الأمريكان الموعد حسب التخصص: 8 كانون الأول 2026 (مر) أو 6 كانون الثاني 2027. تأكد من موعد تخصصك بدليل البرامج بجامعة كامبريدج. النتائج بتطلع لحد 8 آذار 2027.',
  'منح دراسية',
  'Gates Cambridge Trust / جامعة كامبريدج',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-01-06',
  null,
  false, true, true,
  'https://www.gatescambridge.org/programme/the-scholarship/',
  'https://www.gatescambridge.org/apply/timeline/',
  'Gates Cambridge', 'https://www.gatescambridge.org/apply/timeline/',
  '2026-12-14 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'gates-cambridge-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'gates-cambridge-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'gates-cambridge-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة وايدنفيلد هوفمان بجامعة أكسفورد 2027/28 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'weidenfeld-hoffmann-oxford-2027',
  'منحة وايدنفيلد هوفمان للدراسات العليا بجامعة أكسفورد 2027/28',
  true,
  'منحة ممولة بالكامل بأكسفورد مع برنامج قيادة، مخصصة لدول نامية منها 19 دولة عربية: رسوم كاملة ومخصص معيشة لا يقل عن 21,805 جنيه. التقديم مع طلب القبول بموعد كانون الأول أو كانون الثاني.',
  'منحة Weidenfeld-Hoffmann بجامعة أكسفورد بتجمع بين دراسة ماجستير (أو برامج مختارة) وبرنامج قيادة مدته سنة، لطلاب من دول نامية بدهم يرجعوا يخدموا بلادهم.

مين بقدر يقدّم؟
- مقيم بشكل اعتيادي بدولة مؤهلة. الدول العربية المؤهلة: الجزائر، البحرين، جزر القمر، جيبوتي، مصر، العراق، الأردن، الكويت، لبنان، ليبيا، موريتانيا، المغرب، عُمان، فلسطين، الصومال، السودان، سوريا، تونس، اليمن. (السعودية والإمارات وقطر مش مؤهلين.)
- اللاجئين والنازحين بيتم النظر فيهم إذا جنسيتهم مؤهلة.
- مقدّم على برنامج دوام كامل من حوالي 45 برنامج مؤهل (مثل MPP، MBA، BCL، MSc Economics for Development، Global Governance and Diplomacy، Migration Studies).
- عندك نية ترجع لبلدك بعد الدراسة، وتربط تخصصك بخدمة الشأن العام ببلدك أو منطقتك.

شو بتغطي؟
- 100% من الرسوم الدراسية.
- مخصص معيشة لا يقل عن 21,805 جنيه إسترليني.
- برنامج قيادة لمدة سنة (نقاشات، مهارات أعمال، تدريب على التواصل).

الأوراق المطلوبة:
- طلب القبول لأكسفورد كامل، مع اختيار المنحة بقسم Oxford Scholarships.
- نموذج Weidenfeld-Hoffmann Scholarships Statement 2027/28 مرفوع مع الطلب.

آخر موعد: موعد كانون الأول أو كانون الثاني الخاص ببرنامجك (مكتوب بصفحة البرنامج). الطلبات اللي بتتأجل لموعد آذار ما بتنحسب. المقابلات أونلاين بنيسان 2027 والقرارات آخر أيار 2027.',
  'منح دراسية',
  'جامعة أكسفورد / Weidenfeld-Hoffmann Trust',
  'بريطانيا',
  'FULLY_FUNDED',
  null,
  'حسب موعد البرنامج: كانون الأول 2026 أو كانون الثاني 2027',
  false, false, true,
  'https://www.ox.ac.uk/admissions/graduate/fees-and-funding/fees-funding-and-scholarship-search/weidenfeld-hoffmann-scholarships-and-leadership-programme',
  'https://www.ox.ac.uk/weidenfeld',
  'University of Oxford', 'https://www.ox.ac.uk/admissions/graduate/fees-and-funding/fees-funding-and-scholarship-search/weidenfeld-hoffmann-scholarships-and-leadership-programme',
  '2026-12-14 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'weidenfeld-hoffmann-oxford-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'weidenfeld-hoffmann-oxford-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الجزائر' as nat union all select 'البحرين' union all select 'جزر القمر' union all select 'جيبوتي' union all select 'مصر' union all select 'العراق' union all select 'الأردن' union all select 'الكويت' union all select 'لبنان' union all select 'ليبيا' union all select 'موريتانيا' union all select 'المغرب' union all select 'عُمان' union all select 'فلسطين' union all select 'الصومال' union all select 'السودان' union all select 'سوريا' union all select 'تونس' union all select 'اليمن') n
where o.slug = 'weidenfeld-hoffmann-oxford-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة كلارندون بجامعة أكسفورد 2027/28 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'clarendon-oxford-2027',
  'منحة كلارندون للماجستير والدكتوراه بجامعة أكسفورد 2027/28',
  true,
  'أكثر من 200 منحة جديدة كل سنة بأكسفورد لكل الجنسيات، بتغطي الرسوم ومخصص معيشة، والتقديم عليها تلقائي مع طلب القبول قبل موعد كانون الأول أو كانون الثاني.',
  'صندوق Clarendon هو أكبر برنامج منح للدراسات العليا بجامعة أكسفورد، وبيعطي أكثر من 230 منحة جديدة كل سنة.

مين بقدر يقدّم؟
- كل الجنسيات، وما في حصص حسب البلد أو التخصص.
- أي برنامج دراسات عليا بيعطي شهادة (ماجستير أو دكتوراه) بأكسفورد.
- الاختيار على أساس التميز الأكاديمي والإمكانيات بكل التخصصات.

شو بتغطي؟
- الرسوم الدراسية كاملة.
- مخصص معيشة.
- بعض المنح بالشراكة مع الكليات أو مموّلين إلهم شروط إضافية.

كيف تقدّم؟
- ما في طلب منفصل: إذا قدّمت على برنامجك قبل موعد كانون الأول أو كانون الثاني، طلبك بيدخل تلقائيًا بالمنافسة.
- الطلبات بموعد آذار أو بعده مش مؤهلة لمنح أكسفورد.

آخر موعد: موعد كانون الأول أو كانون الثاني الخاص ببرنامجك (مكتوب بصفحة البرنامج على موقع أكسفورد). مواعيد كانون الأول بكثير من البرامج مرّت، فشوف برامج كانون الثاني.',
  'منح دراسية',
  'جامعة أكسفورد / Clarendon Fund',
  'بريطانيا',
  'FULLY_FUNDED',
  null,
  'حسب موعد البرنامج: كانون الأول 2026 أو كانون الثاني 2027',
  false, false, true,
  'https://www.ox.ac.uk/admissions/graduate/fees-and-funding/funding/clarendon/about',
  'https://www.ox.ac.uk/admissions/graduate/application-guide/starting-your-application/when-to-apply',
  'University of Oxford', 'https://www.ox.ac.uk/admissions/graduate/fees-and-funding/funding/clarendon/about',
  '2026-12-14 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'clarendon-oxford-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'clarendon-oxford-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'clarendon-oxford-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== زمالة كاوست (السعودية) للماجستير والدكتوراه خريف 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'kaust-fellowship-fall-2027',
  'زمالة جامعة الملك عبدالله كاوست للماجستير والدكتوراه خريف 2027',
  true,
  'زمالة ممولة بالكامل بجامعة كاوست بالسعودية: رسوم كاملة وراتب سنوي 20 ألف دولار للماجستير و25 لـ 30 ألف للدكتوراه وسكن وتأمين صحي. آخر موعد 3 كانون الثاني 2027.',
  'جامعة الملك عبدالله للعلوم والتقنية (KAUST) بثول بالسعودية بتعطي كل طالب مقبول ببرامج الماجستير والدكتوراه زمالة KAUST Fellowship، والقيمة الكلية تقديريًا 70 لـ 80 ألف دولار بالسنة.

مين بقدر يقدّم؟
- كل الجنسيات.
- خريجين أو طلاب بآخر سنة بتخصصات العلوم والهندسة والحوسبة (مثل علوم الحاسوب والذكاء الاصطناعي، الهندسة الكهربائية والكيميائية والميكانيكية، علوم البحار، العلوم البيولوجية).
- ملاحظة: بعض الطلاب اللي عندهم تمويل أو كفالة خارجية ممكن ما يكونوا مؤهلين للزمالة.

شو بتغطي؟
- الرسوم الدراسية كاملة (لحد 35 ألف دولار بالسنة).
- راتب سنوي: 20 ألف دولار للماجستير، و25 لـ 30 ألف دولار للدكتوراه حسب المؤهلات والتقدم.
- سكن بالحرم (مشترك للعزّاب، شقة غرفتين للمتزوجين).
- تأمين صحي للطالب وعائلته المقيمة بالحرم.
- مصاريف الفيزا والانتقال والسفر بالبداية والرجوع بعد التخرج.

كيف تقدّم؟
- أونلاين من بوابة القبول بكاوست (admissions.kaust.edu.sa).

آخر موعد: 3 كانون الثاني 2027 (الجولة الثانية لخريف 2027)، والنتائج لحد 17 آذار 2027، والدراسة بتبلّش 29 آب 2027. المواعيد مبدئية وممكن تتغيّر.',
  'منح دراسية',
  'جامعة الملك عبدالله للعلوم والتقنية (KAUST)',
  'السعودية',
  'FULLY_FUNDED',
  '2027-01-03',
  null,
  false, true, true,
  'https://admissions.kaust.edu.sa/fees-funding',
  'https://admissions.kaust.edu.sa/how-to-apply/admission-timelines',
  'KAUST Admissions', 'https://admissions.kaust.edu.sa/fees-funding',
  '2026-12-14 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'kaust-fellowship-fall-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'kaust-fellowship-fall-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'kaust-fellowship-fall-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة المعهد السويدي للمهنيين SISGP 2027/28 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'si-global-professionals-2027',
  'منحة المعهد السويدي للمهنيين (SI Scholarship for Global Professionals) 2027/28',
  true,
  'منحة ممولة بالكامل لماجستير في السويد لمواطني مصر والعراق والأردن والمغرب (ضمن 34 دولة): رسوم كاملة و12 ألف كرونة شهريًا ومنحة سفر. لازم تقدّم على الجامعة لحد 15 كانون الثاني 2027.',
  'منحة المعهد السويدي (Swedish Institute) للمهنيين العالميين لدراسة ماجستير بدوام كامل بجامعة سويدية، للناس اللي عندهم خبرة عملية وقيادية وبدهم يساهموا بتنمية بلادهم.

مين بقدر يقدّم؟
- مواطني 34 دولة، منها 4 دول عربية بس: مصر، العراق، الأردن، المغرب.
- خبرة عمل وقيادة موثّقة (التفاصيل الكاملة بشروط المنحة على موقع SI).
- مقدّم على برنامج ماجستير مؤهل بالسويد يبلّش خريف 2027.

شو بتغطي؟
- الرسوم الدراسية كاملة (المعهد بيدفعها للجامعة مباشرة).
- مخصص معيشة 12,000 كرونة سويدية بالشهر.
- منحة سفر لمرة وحدة 15,000 كرونة.
- عضوية بشبكة SI للمهنيين وبعدها شبكة خريجي السويد.

خطوات التقديم:
1. قدّم على برامج الماجستير عبر universityadmissions.se من 16 تشرين الأول 2026 لحد 15 كانون الثاني 2027.
2. قدّم على المنحة نفسها من بوابة المعهد السويدي من 9 لـ 25 شباط 2027.

النتائج: القبول الجامعي 26 آذار 2027، والمنحة 23 نيسان 2027.

آخر موعد: 15 كانون الثاني 2027 لطلب الجامعة (شرط أساسي)، و25 شباط 2027 لطلب المنحة.',
  'منح دراسية',
  'المعهد السويدي (Swedish Institute)',
  'السويد',
  'FULLY_FUNDED',
  '2027-01-15',
  null,
  false, false, true,
  'https://si.se/en/apply/scholarships/swedish-institute-scholarships-for-global-professionals/',
  'https://www.universityadmissions.se/',
  'Karlstad University (SI scholarship page)', 'https://www.kau.se/en/si-scholarship-global-professionals',
  '2026-12-14 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'si-global-professionals-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'si-global-professionals-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat union all select 'العراق' union all select 'الأردن' union all select 'المغرب') n
where o.slug = 'si-global-professionals-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة قطر الكاملة للدراسات العليا خريف 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'qatar-university-graduate-scholarship-2027',
  'منحة جامعة قطر الكاملة للماجستير والدكتوراه خريف 2027',
  true,
  'جامعة قطر فتحت منح الدراسات العليا لخريف 2027: للطلاب الدوليين باقة كاملة فيها إعفاء من الرسوم وراتب شهري وبدل سكن وتذاكر وتأمين صحي، لبرامج محددة. التقديم لحد 28 شباط 2027.',
  'جامعة قطر فتحت التقديم على منح الدراسات العليا للعام 2027/2028 بثلاث فئات، والطلاب الدوليين بقدروا يقدّموا على فئة "الباقة الكاملة" بس.

شو بتغطي الباقة الكاملة للطالب الدولي؟
- إعفاء كامل من الرسوم الدراسية.
- راتب شهري: 10,000 ريال قطري للدكتوراه، و6,000 ريال للماجستير.
- بدل سكن 4,000 ريال شهريًا.
- تذاكر طيران ورعاية صحية.

البرامج المشمولة:
- ماجستير: الصحة العامة، التغذية، العلوم الطبية الحيوية، الصيدلة، الحوسبة، علوم وتكنولوجيا المواد.
- دكتوراه: العلوم الصحية، العلوم البيولوجية والبيئية، علوم الحاسوب، هندسة الحاسوب، الهندسة الكهربائية، الهندسة المدنية.

الشروط:
- قبول نهائي غير مشروط بواحد من البرامج المشمولة.
- مقابلة شخصية بيحددها البرنامج.
- دراسة بدوام كامل.

كيف تقدّم؟
- أونلاين من بوابة القبول بجامعة قطر (صفحة الدراسات العليا).

آخر موعد: التقديم من 1 كانون الأول 2026 لحد 28 شباط 2027.',
  'منح دراسية',
  'جامعة قطر',
  'قطر',
  'FULLY_FUNDED',
  '2027-02-28',
  null,
  false, false, true,
  'https://www.qu.edu.qa/en-us/students/admission/graduate',
  'https://www.qu.edu.qa/en-us/students/admission/graduate',
  'وكالة الأنباء القطرية (قنا)', 'https://qna.org.qa/en/News-Area/News/2026-12/8/qu-opens-applications-for-fall-2027-graduate-scholarships-targeting-3-categories-of-outstanding-students',
  '2026-12-14 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'qatar-university-graduate-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'qatar-university-graduate-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'qatar-university-graduate-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);
