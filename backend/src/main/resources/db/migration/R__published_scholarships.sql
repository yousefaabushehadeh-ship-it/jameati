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
