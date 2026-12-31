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

-- ##### دفعة البحث اليومي 2026-12-19 #####

-- ===== منحة عميد كلية الهندسة والعلوم الفيزيائية بجامعة ساوثهامبتون للماجستير 2027 (خصم 10,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'southampton-feps-global-talent-2027',
  'منحة عميد كلية الهندسة والعلوم الفيزيائية بجامعة ساوثهامبتون للماجستير 2027 (خصم 10,000 جنيه)',
  true,
  'جامعة ساوثهامبتون البريطانية بتعطي لحد 5 منح بقيمة 10,000 جنيه خصم من الرسوم لطلاب الماجستير الدوليين بكلية الهندسة والعلوم الفيزيائية. كل الدول العربية مؤهلة، وآخر موعد 30 نيسان 2027.',
  'منحة Dean of Faculty of Engineering and Physical Sciences Global Talent Award من جامعة ساوثهامبتون (University of Southampton) لطلاب الماجستير الدوليين بكلية الهندسة والعلوم الفيزيائية. عددها لحد 5 منح موزعة على أربع مدارس بالكلية.

مين بقدر يقدّم؟
- مقيم إقامة دائمة بدولة من القائمة المؤهلة (كل الدول العربية موجودة فيها) وبتدفع رسوم الطلاب الدوليين على حسابك (مش مبتعث).
- معك قبول مشروط أو نهائي ببرنامج ماجستير دوام كامل بالحرم الجامعي بساوثهامبتون.
- علاماتك أعلى من شروط القبول للبرنامج.
- ما بتشمل PGCert/PGDip ولا الدكتوراه ولا التعليم عن بعد ولا فروع ماليزيا ودلهي.

شو بتغطي؟
- خصم 10,000 جنيه إسترليني من الرسوم الدراسية.
- ما في مصروف معيشة ولا سكن.

الأوراق المطلوبة
- طلب القبول على البرنامج أولًا.
- نموذج طلب المنحة مع بيان قصير (لحد 250 كلمة): ليش اخترت البرنامج، وكيف مرتبط بخبرتك وأهدافك، وكيف أهدافك بتساهم بعالم أكثر استدامة وشمولًا.

آخر موعد: 30 نيسان 2027 الساعة 5 مساءً بتوقيت بريطانيا، وما بيقبلوا طلبات متأخرة.',
  'منح دراسية',
  'جامعة ساوثهامبتون',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-30',
  null,
  false, false, true,
  'https://www.southampton.ac.uk/study/fees-funding/scholarships/engineering-physical-science-global',
  'https://www.southampton.ac.uk/study/fees-funding/scholarships/engineering-physical-science-global',
  'University of Southampton', 'https://www.southampton.ac.uk/study/fees-funding/scholarships/engineering-physical-science-global',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'southampton-feps-global-talent-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'southampton-feps-global-talent-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'southampton-feps-global-talent-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة عميد كلية العلوم البيئية وعلوم الحياة بجامعة ساوثهامبتون للماجستير 2027 (خصم 10,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'southampton-fels-global-talent-2027',
  'منحة عميد كلية العلوم البيئية وعلوم الحياة بجامعة ساوثهامبتون للماجستير 2027 (خصم 10,000 جنيه)',
  true,
  'لحد 5 منح بقيمة 10,000 جنيه خصم من رسوم الماجستير بكلية العلوم البيئية وعلوم الحياة بجامعة ساوثهامبتون، لأصحاب المعدلات العالية من كل الدول العربية. آخر موعد 30 نيسان 2027.',
  'منحة Dean of Faculty of Environmental and Life Sciences Global Talent Award من جامعة ساوثهامبتون لطلاب الماجستير الدوليين بكلية العلوم البيئية وعلوم الحياة. عددها لحد 5 منح، ولازم يكون معدلك بمستوى مرتبة الشرف الأولى البريطانية (First Class) أو ما يعادله.

مين بقدر يقدّم؟
- مقيم إقامة دائمة بدولة من القائمة المؤهلة (كل الدول العربية موجودة فيها) وبتدفع رسوم الطلاب الدوليين على حسابك (مش مبتعث).
- معك قبول مشروط أو نهائي ببرنامج ماجستير دوام كامل بالحرم الجامعي بساوثهامبتون.
- علاماتك أعلى من شروط القبول للبرنامج.
- ما بتشمل PGCert/PGDip ولا الدكتوراه ولا التعليم عن بعد ولا فروع ماليزيا ودلهي.

شو بتغطي؟
- خصم 10,000 جنيه إسترليني من الرسوم الدراسية.
- ما في مصروف معيشة ولا سكن.

الأوراق المطلوبة
- طلب القبول على البرنامج أولًا.
- نموذج طلب المنحة مع بيان قصير (لحد 250 كلمة): ليش اخترت البرنامج، وكيف مرتبط بخبرتك وأهدافك، وكيف أهدافك بتساهم بعالم أكثر استدامة وشمولًا.

آخر موعد: 30 نيسان 2027 الساعة 5 مساءً بتوقيت بريطانيا، وما بيقبلوا طلبات متأخرة.',
  'منح دراسية',
  'جامعة ساوثهامبتون',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-30',
  null,
  false, false, true,
  'https://www.southampton.ac.uk/study/fees-funding/scholarships/environmental-life-science-deans-global',
  'https://www.southampton.ac.uk/study/fees-funding/scholarships/environmental-life-science-deans-global',
  'University of Southampton', 'https://www.southampton.ac.uk/study/fees-funding/scholarships/environmental-life-science-deans-global',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'southampton-fels-global-talent-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'southampton-fels-global-talent-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'southampton-fels-global-talent-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة عميد كلية العلوم الاجتماعية بجامعة ساوثهامبتون للماجستير 2027 (خصم 10,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'southampton-fss-global-talent-2027',
  'منحة عميد كلية العلوم الاجتماعية بجامعة ساوثهامبتون للماجستير 2027 (خصم 10,000 جنيه)',
  true,
  'لحد 4 منح بقيمة 10,000 جنيه خصم من رسوم ماجستير السنة الواحدة بكلية العلوم الاجتماعية بجامعة ساوثهامبتون (تربية، رياضيات، اقتصاد وسياسة). كل الدول العربية مؤهلة، وآخر موعد 30 نيسان 2027.',
  'منحة Dean of Faculty of Social Sciences Global Talent Award من جامعة ساوثهامبتون لطلاب ماجستير السنة الواحدة بكلية العلوم الاجتماعية. عددها لحد 4 منح: وحدة لمدرسة التربية، ووحدة لمدرسة العلوم الرياضية، واثنتين لمدرسة الاقتصاد والعلوم الاجتماعية والسياسية.

مين بقدر يقدّم؟
- مقيم إقامة دائمة بدولة من القائمة المؤهلة (كل الدول العربية موجودة فيها) وبتدفع رسوم الطلاب الدوليين على حسابك (مش مبتعث).
- معك قبول مشروط أو نهائي ببرنامج ماجستير دوام كامل بالحرم الجامعي بساوثهامبتون.
- علاماتك أعلى من شروط القبول للبرنامج.
- ما بتشمل PGCert/PGDip ولا الدكتوراه ولا التعليم عن بعد ولا فروع ماليزيا ودلهي.

شو بتغطي؟
- خصم 10,000 جنيه إسترليني من الرسوم الدراسية.
- ما في مصروف معيشة ولا سكن.

الأوراق المطلوبة
- طلب القبول على البرنامج أولًا.
- نموذج طلب المنحة مع بيان قصير (لحد 250 كلمة): ليش اخترت البرنامج، وكيف مرتبط بخبرتك وأهدافك، وكيف أهدافك بتساهم بعالم أكثر استدامة وشمولًا.

آخر موعد: 30 نيسان 2027 الساعة 5 مساءً بتوقيت بريطانيا، وما بيقبلوا طلبات متأخرة.',
  'منح دراسية',
  'جامعة ساوثهامبتون',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-30',
  null,
  false, false, true,
  'https://www.southampton.ac.uk/study/fees-funding/scholarships/social-science-deans-global',
  'https://www.southampton.ac.uk/study/fees-funding/scholarships/social-science-deans-global',
  'University of Southampton', 'https://www.southampton.ac.uk/study/fees-funding/scholarships/social-science-deans-global',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'southampton-fss-global-talent-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'southampton-fss-global-talent-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'southampton-fss-global-talent-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة يورك الدولية للماجستير 2027 (لحد 8,000 جنيه بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'york-international-masters-2027',
  'منحة جامعة يورك الدولية للماجستير 2027 (لحد 8,000 جنيه بالسنة)',
  true,
  'جامعة يورك البريطانية بتعطي تلقائيًا 8,000 جنيه بالسنة لطلاب الماجستير من الأردن ومصر، و5,000 جنيه لطلاب السعودية والإمارات والكويت وقطر والبحرين، بدون طلب منفصل. لازم يكون معك قبول لحد 31 آب 2027.',
  'منحة York International Masters Scholarship من جامعة يورك (University of York) لطلاب الماجستير الدوليين اللي بيبدؤوا أيلول 2027، وبتنعطى لدول محددة.

مين بقدر يقدّم؟
- من الدول العربية المؤهلة: الأردن ومصر (8,000 جنيه)، والسعودية والإمارات والكويت وقطر والبحرين (5,000 جنيه).
- معك قبول مشروط أو نهائي (أو مقدّم) لحد 31 آب 2027 ببرنامج ماجستير دوام كامل بحرم يورك، وبتدفع رسوم الطلاب الدوليين.
- مش مبتعث ابتعاث كامل وما معك منحة بتغطي 100% من الرسوم.

شو بتغطي؟
- خصم 5,000 أو 8,000 جنيه إسترليني عن كل سنة دراسة حسب بلدك.
- ما في مصروف معيشة.

كيف تقدّم؟
- ما في طلب منفصل: الجامعة بتمنحها تلقائيًا للمؤهلين مع عرض القبول.
- لازم تقبل المنحة من الرابط اللي بيوصلك بإيميل العرض، وتقبل عرض الدراسة بالموعد المذكور فيه.

آخر موعد: لازم يكون معك قبول (أو مقدّم) لحد 31 آب 2027، والجامعة ممكن توقف المنحة بأي وقت فالأحسن تقدّم بكير.',
  'منح دراسية',
  'جامعة يورك',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-08-31',
  null,
  false, false, true,
  'https://www.york.ac.uk/study/postgraduate-taught/funding/international/york-international-masters-scholarship/',
  'https://www.york.ac.uk/study/postgraduate-taught/funding/international/york-international-masters-scholarship/',
  'University of York', 'https://www.york.ac.uk/study/postgraduate-taught/funding/international/york-international-masters-scholarship/',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'york-international-masters-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'york-international-masters-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat union all select 'مصر' union all select 'السعودية' union all select 'الإمارات' union all select 'الكويت' union all select 'قطر' union all select 'البحرين') n
where o.slug = 'york-international-masters-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة باث للتميّز العالمي للماجستير 2027 (10,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bath-global-excellence-pg-2027',
  'منحة باث للتميّز العالمي للماجستير 2027 (10,000 جنيه)',
  true,
  'جامعة باث البريطانية بتعطي لحد 250 منحة بقيمة 10,000 جنيه خصم من رسوم الماجستير للطلاب الدوليين بأيلول 2027. التقديم على ثلاث جولات، أولها 4 شباط 2027 وآخرها 11 حزيران 2027.',
  'منحة Bath Global Excellence Scholarship من جامعة باث (University of Bath) لطلاب الماجستير الدوليين اللي بيبدؤوا أيلول 2027 بكليات الهندسة والتصميم، والعلوم الإنسانية والاجتماعية، والعلوم.

مين بقدر يقدّم؟
- طالب دولي (من أي دولة) معه عرض قبول لماجستير دوام كامل بيبدأ أيلول 2027.
- البرنامج تابع لكلية الهندسة والتصميم أو العلوم الإنسانية والاجتماعية أو العلوم (كلية الإدارة إلها منح منفصلة).

شو بتغطي؟
- 10,000 جنيه إسترليني خصم من الرسوم الدراسية (ما بتنصرف كاش).
- عددها لحد 250 منحة.

كيف تقدّم؟
- قدّم على الماجستير وخذ عرض قبول أولًا.
- بعدها عبّي نموذج المنحة من Application Tracker، وبتجاوب فيه على ثلاث أسئلة.

آخر موعد (ثلاث جولات):
- 4 شباط 2027 (النتيجة 27 شباط).
- 8 نيسان 2027 (النتيجة 8 أيار).
- 11 حزيران 2027 (النتيجة 9 تموز).',
  'منح دراسية',
  'جامعة باث',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-06-11',
  null,
  false, false, true,
  'https://www.bath.ac.uk/campaigns/bath-global-excellence-scholarship/',
  'https://www.bath.ac.uk/guides/applying-for-the-bath-global-excellence-scholarship/',
  'University of Bath', 'https://www.bath.ac.uk/campaigns/bath-global-excellence-scholarship/',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bath-global-excellence-pg-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'bath-global-excellence-pg-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'bath-global-excellence-pg-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة باث للتميّز الدولي للبكالوريوس 2027 (8,000 جنيه بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bath-international-excellence-ug-2027',
  'منحة باث للتميّز الدولي للبكالوريوس 2027 (8,000 جنيه بالسنة)',
  true,
  'لحد 300 منحة من جامعة باث البريطانية بقيمة 8,000 جنيه خصم كل سنة (لحد 24,000) لطلاب البكالوريوس الدوليين بأيلول 2027. الجولة الأولى بتسكّر 14 شباط 2027 والثانية 31 آذار 2027.',
  'منحة Bath International Excellence Scholarship من جامعة باث لطلاب البكالوريوس الجدد اللي بيدفعوا رسوم دولية وبيبدؤوا أيلول 2027.

مين بقدر يقدّم؟
- طالب سنة أولى جديد مصنّف كطالب دولي (overseas fee) من أي دولة.
- معك عرض قبول لبكالوريوس بباث بيبدأ أيلول 2027، ولازم تكون باث اختيارك الأول (firm) على UCAS إذا أخذت المنحة.
- مستثنى برنامج MArch للعمارة (سنتين).

شو بتغطي؟
- خصم 8,000 جنيه إسترليني من الرسوم كل سنة دراسية، يعني لحد 24,000 جنيه على ثلاث سنين.
- عددها لحد 300 منحة.

كيف تقدّم؟
- قدّم على البكالوريوس عن طريق UCAS وخذ عرض قبول.
- بعد ما تتأكد صفتك كطالب دولي، عبّي نموذج المنحة من Bath Application Tracker.

آخر موعد: الجولة الأولى 14 شباط 2027، والجولة الثانية 31 آذار 2027.',
  'منح دراسية',
  'جامعة باث',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-03-31',
  null,
  false, false, true,
  'https://www.bath.ac.uk/guides/bath-international-excellence-scholarship/',
  'https://www.bath.ac.uk/guides/bath-international-excellence-scholarship/',
  'University of Bath', 'https://www.bath.ac.uk/guides/bath-international-excellence-scholarship/',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bath-international-excellence-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'bath-international-excellence-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'bath-international-excellence-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة UCL العالمية للماجستير 2027-2028 (15,000 جنيه للطلاب محدودي الدخل) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ucl-global-masters-2027',
  'منحة UCL العالمية للماجستير 2027-2028 (15,000 جنيه للطلاب محدودي الدخل)',
  true,
  'جامعة UCL بلندن بتعطي لحد 85 منحة بقيمة 15,000 جنيه لطلاب الماجستير الدوليين من خلفيات محدودة الدخل، بتغطي الرسوم والباقي مصروف. آخر موعد 6 أيار 2027.',
  'منحة UCL Global Masters Scholarship من جامعة كلية لندن (UCL) لطلاب الماجستير الدوليين من أي دولة خارج بريطانيا، والاختيار على أساس الحاجة المادية.

مين بقدر يقدّم؟
- طالب من أي دولة خارج بريطانيا بيدفع الرسوم الدولية، ومن خلفية محدودة الدخل حسب تعريف UCL.
- مقدّم طلب كامل (مع التوصيات) لماجستير دوام كامل حضوري، ومعك عرض قبول لحد 22 أيار 2027.
- ملاحظة من الجامعة: مواطنو السودان (وغيرهم) ما قدروا ياخذوا فيزا دراسة بريطانية من 26 آذار 2026، فتأكد من وضع الفيزا قبل ما تقدّم.

شو بتغطي؟
- 15,000 جنيه إسترليني لسنة واحدة (للبرامج السنتين بتنقسم على السنتين).
- بتروح للرسوم أولًا، واللي بيضل بينصرفلك مصروف معيشة على ثلاث دفعات.
- عددها لحد 85 منحة.

كيف تقدّم؟
- قدّم على الماجستير أولًا.
- الجامعة بتنزّل طريقة طلب المنحة بكانون الثاني 2027، والمرشحين بيطلب منهم إثبات الوضع المادي بنص أيار.

آخر موعد: 6 أيار 2027 الساعة 5 مساءً بتوقيت بريطانيا، والنتائج عادة بآخر حزيران.',
  'منح دراسية',
  'جامعة كلية لندن UCL',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-05-06',
  null,
  false, false, true,
  'https://www.ucl.ac.uk/scholarships/ucl-global-masters-scholarship',
  'https://www.ucl.ac.uk/scholarships/ucl-global-masters-scholarship',
  'UCL', 'https://www.ucl.ac.uk/scholarships/ucl-global-masters-scholarship',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ucl-global-masters-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'ucl-global-masters-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ucl-global-masters-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة ريدينغ للتميّز للماجستير 2027-2028 (لحد 10,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'reading-masters-excellence-2027',
  'منحة جامعة ريدينغ للتميّز للماجستير 2027-2028 (لحد 10,000 جنيه)',
  true,
  'جامعة ريدينغ البريطانية بتعطي طلاب الماجستير الدوليين خصم لحد 10,000 جنيه حسب معدل البكالوريوس، تلقائيًا مع طلب القبول وبدون طلب منفصل.',
  'منحة Masters Excellence Scholarship من جامعة ريدينغ (University of Reading) لطلاب الماجستير الدوليين بالسنة الدراسية 2027-2028.

مين بقدر يقدّم؟
- طالب دولي بيدفع الرسوم الدولية، على ماجستير دوام كامل أو جزئي (مش البرامج المرنة/المعيارية).
- معك بكالوريوس (أو متوقع تتخرج) بدرجة 2:2 أو أعلى أو ما يعادلها.

شو بتغطي؟
- خصم من الرسوم حسب درجتك: مرتبة أولى (First) = 10,000 جنيه، 2:1 = 9,000 جنيه، 2:2 = 4,000 جنيه.

كيف تقدّم؟
- ما في طلب منفصل: بتنحسب تلقائيًا من طلب الماجستير، فتأكد إنك كاتب معلومات البكالوريوس كاملة.
- المنحة بتظهر برسالة عرض القبول، ولازم تقبل العرض.

آخر موعد: ما في موعد منفصل للمنحة، بتنعطى مع عروض القبول لدخول 2027-2028.',
  'منح دراسية',
  'جامعة ريدينغ',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول لسنة 2027-2028',
  true, false, true,
  'https://www.reading.ac.uk/ready-to-study/study/fees-and-funding/scholarships/masters-excellence-scholarships',
  'https://www.reading.ac.uk/ready-to-study/study/fees-and-funding/scholarships/masters-excellence-scholarships',
  'University of Reading', 'https://www.reading.ac.uk/ready-to-study/study/fees-and-funding/scholarships/masters-excellence-scholarships',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'reading-masters-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'reading-masters-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'reading-masters-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة ملبورن الدولية للبكالوريوس 2027 (خصم 20% لطلاب الدول محدودة الدخل) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'melbourne-intl-undergraduate-2027',
  'منحة ملبورن الدولية للبكالوريوس 2027 (خصم 20% لطلاب الدول محدودة الدخل)',
  true,
  'جامعة ملبورن الأسترالية بتعطي خصم 20% من الرسوم طول البكالوريوس لطلاب الدول اللي دخل الفرد فيها 10,000 دولار أو أقل (تقريبًا كل الدول العربية غير الخليجية)، تلقائيًا مع القبول.',
  'منحة Melbourne International Undergraduate Scholarship من جامعة ملبورن (The University of Melbourne) لطلاب البكالوريوس الدوليين من دول دخل الفرد فيها منخفض حسب بيانات البنك الدولي. من 2027 صار عددها 225 منحة.

مين بقدر يقدّم؟
- مواطن دولة دخل الفرد فيها 10,000 دولار أو أقل حسب البنك الدولي (لدول محددة، منها: الأردن، فلسطين، سوريا، لبنان، العراق، مصر، اليمن، ليبيا، تونس، الجزائر، المغرب، موريتانيا، السودان، الصومال، جيبوتي، جزر القمر).
- معك عرض قبول ببكالوريوس برسوم دولية، وما درست بالجامعة قبل.

شو بتغطي؟
- خصم 20% من الرسوم الدراسية طول مدة البكالوريوس (للمنح اللي بتنعطى من 2027).
- ما بتغطي المعيشة ولا السكن.

كيف تقدّم؟
- ما في طلب منفصل: أي حدا بيقدّم على بكالوريوس بينحسب تلقائيًا.
- المقبولين للمنحة بيوصلهم خبر خلال 5 أيام عمل من عرض القبول.

آخر موعد: مفتوحة للنظر التلقائي مع طلبات القبول لدخول 2027.',
  'منح دراسية',
  'جامعة ملبورن',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027)',
  true, false, true,
  'https://scholarships.unimelb.edu.au/awards/melbourne-international-undergraduate-scholarship',
  'https://scholarships.unimelb.edu.au/awards/melbourne-international-undergraduate-scholarship',
  'The University of Melbourne', 'https://scholarships.unimelb.edu.au/awards/melbourne-international-undergraduate-scholarship',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'melbourne-intl-undergraduate-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'melbourne-intl-undergraduate-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat union all select 'فلسطين' union all select 'سوريا' union all select 'لبنان' union all select 'العراق' union all select 'مصر' union all select 'اليمن' union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'melbourne-intl-undergraduate-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة ملبورن الدولية للتميّز للبكالوريوس 2027 (خصم 20%) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'melbourne-intl-excellence-ug-2027',
  'منحة ملبورن الدولية للتميّز للبكالوريوس 2027 (خصم 20%)',
  true,
  'جامعة ملبورن بتعطي على الأقل 140 منحة خصم 20% من الرسوم طول البكالوريوس للطلاب الدوليين من كل الدول اللي بيبدؤوا 2027، تلقائيًا مع القبول.',
  'منحة Melbourne International Excellence Scholarship (Undergraduate) من جامعة ملبورن الأسترالية للطلاب الدوليين المتفوقين اللي بيبدؤوا البكالوريوس من 2027.

مين بقدر يقدّم؟
- طالب دولي من أي دولة، معه عرض قبول ببكالوريوس برسوم دولية بيبدأ 2027.
- ما عنده دراسة جامعية سابقة.

شو بتغطي؟
- خصم 20% من الرسوم الدراسية طول مدة الدراسة.
- على الأقل 140 منحة، وما بتنجمع مع منحة أو خصم ثاني على الرسوم.

كيف تقدّم؟
- ما في طلب منفصل: بتنحسب تلقائيًا لما تقدّم على البرنامج.
- المقبولين بيوصلهم خبر خلال 5 أيام عمل من عرض القبول.

آخر موعد: مفتوحة للنظر التلقائي مع طلبات القبول لدخول 2027.',
  'منح دراسية',
  'جامعة ملبورن',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027)',
  true, false, true,
  'https://scholarships.unimelb.edu.au/awards/melbourne-international-excellence-scholarship-undergraduate',
  'https://scholarships.unimelb.edu.au/awards/melbourne-international-excellence-scholarship-undergraduate',
  'The University of Melbourne', 'https://scholarships.unimelb.edu.au/awards/melbourne-international-excellence-scholarship-undergraduate',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'melbourne-intl-excellence-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'melbourne-intl-excellence-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'melbourne-intl-excellence-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة ملبورن الدولية للتميّز للماجستير 2027 (خصم 20%) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'melbourne-intl-excellence-graduate-2027',
  'منحة ملبورن الدولية للتميّز للماجستير 2027 (خصم 20%)',
  true,
  'على الأقل 180 منحة من جامعة ملبورن بخصم 20% من رسوم الماجستير طول مدة الدراسة للطلاب الدوليين اللي بيبدؤوا من 2027، تلقائيًا مع عرض القبول.',
  'منحة Melbourne International Excellence Scholarship (Graduate) من جامعة ملبورن الأسترالية لطلاب الماجستير الدوليين اللي بيبدؤوا من 2027.

مين بقدر يقدّم؟
- طالب دولي من أي دولة، معه عرض قبول بماجستير برسوم دولية.
- مستثنى بعض برامج الدكتوراه المهنية وJuris Doctor وماجستير صيانة المواد الثقافية.

شو بتغطي؟
- خصم 20% من الرسوم الدراسية طول مدة البرنامج.
- على الأقل 180 منحة، وما بتنجمع مع خصم أو ابتعاث ثاني على الرسوم.

كيف تقدّم؟
- ما في طلب منفصل: بتنحسب تلقائيًا لما تقدّم على الماجستير.
- المقبولين بيوصلهم خبر خلال 5 أيام عمل من عرض القبول.

آخر موعد: مفتوحة للنظر التلقائي مع طلبات القبول لدخول 2027.',
  'منح دراسية',
  'جامعة ملبورن',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027)',
  true, false, true,
  'https://scholarships.unimelb.edu.au/awards/melbourne-international-excellence-scholarship-graduate',
  'https://scholarships.unimelb.edu.au/awards/melbourne-international-excellence-scholarship-graduate',
  'The University of Melbourne', 'https://scholarships.unimelb.edu.au/awards/melbourne-international-excellence-scholarship-graduate',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'melbourne-intl-excellence-graduate-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'melbourne-intl-excellence-graduate-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'melbourne-intl-excellence-graduate-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة Master Mind بجامعة غنت في بلجيكا للماجستير 2027-2028 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ghent-master-mind-2027',
  'منحة Master Mind بجامعة غنت في بلجيكا للماجستير 2027-2028',
  true,
  'جامعة غنت البلجيكية بتعطي 5 منح Master Mind: 5,375 يورو مرة وحدة ورسوم مخفّضة (1,230 يورو بدل 12,558) للماجستير بالإنجليزي. لازم يوصلك قبول قبل 1 آذار 2027.',
  'منحة Master Mind من حكومة فلاندرز عن طريق جامعة غنت (Ghent University) لطلاب الماجستير الدوليين بالسنة 2027-2028. الجامعة بتمنح 5 منح بس.

مين بقدر يقدّم؟
- طلاب من كل الجنسيات (ما عدا روسيا)، وأول ماجستير إلك ببلجيكا.
- مقبول بماجستير بيتدرّس بالإنجليزي بجامعة غنت (مش برامج الكونسورتيوم المشتركة).
- منسّق البرنامج الأكاديمي هو اللي بيرشّحك (مرشح واحد لكل برنامج).

شو بتغطي؟
- منحة مرة وحدة بقيمة 5,375 يورو.
- رسوم مخفّضة 1,229.70 يورو للبرنامج كله بدل 12,557.70 يورو لغير الأوروبيين.
- منحة جزئية وما بتغطي كل المعيشة.

كيف تقدّم؟
- ما في طلب منفصل: قدّم على الماجستير بالطريقة العادية، والبرنامج بيرشّح أفضل مقبول.

آخر موعد: لازم يكون معك رسالة قبول من جامعة غنت قبل 1 آذار 2027.',
  'منح دراسية',
  'جامعة غنت',
  'بلجيكا',
  'PARTIALLY_FUNDED',
  '2027-03-01',
  null,
  false, false, true,
  'https://www.ugent.be/en/research/funding/globalsouth/master-mind',
  'https://www.ugent.be/en/research/funding/globalsouth/master-mind',
  'Ghent University', 'https://www.ugent.be/en/research/funding/globalsouth/master-mind',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ghent-master-mind-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'ghent-master-mind-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ghent-master-mind-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة ITC للتميّز بجامعة توينتي في هولندا لماجستير علوم المعلومات الجغرافية 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'twente-itc-excellence-2027',
  'منحة ITC للتميّز بجامعة توينتي في هولندا لماجستير علوم المعلومات الجغرافية 2027',
  true,
  'جامعة توينتي الهولندية بتعطي منحة 25,000 يورو مع إعفاء من الرسوم (33,180 يورو) لماجستير الجيومعلوماتية ورصد الأرض أو الأنظمة المكانية، لطلاب 15 دولة عربية. آخر موعد 1 آذار 2027.',
  'منحة ITC Excellence Scholarship من كلية ITC بجامعة توينتي (University of Twente) لبرنامجين ماجستير: Geo-information Science and Earth Observation، وSpatial Systems & Society.

مين بقدر يقدّم؟
- مواطن ومقيم بدولة من القائمة، ومن الدول العربية: الجزائر، جزر القمر، جيبوتي، مصر، العراق، الأردن، لبنان، ليبيا، موريتانيا، المغرب، الصومال، السودان، سوريا، تونس، اليمن (دول الخليج وفلسطين مش بالقائمة).
- مقبول أكاديميًا بأحد البرنامجين، ومعدلك عالي، وIELTS 6.5 أو ما يعادله.

شو بتغطي؟
- منحة جزئية 25,000 يورو.
- إعفاء من الرسوم الدراسية بقيمة 33,180 يورو.
- لازم تغطي حوالي 17,500 يورو من جيبك (جزء من الرسوم والمصاريف والتأمين والإقامة)، وتدفعها لحد 1 أيار 2027.

كيف تقدّم؟
- قدّم على القبول من نظام جامعة توينتي وخذ رسالة قبول.
- بعدها عبّي نموذج منحة ITC Excellence مع الأوراق المطلوبة.

آخر موعد: 1 آذار 2027، والنتيجة 1 نيسان 2027.',
  'منح دراسية',
  'جامعة توينتي (ITC)',
  'هولندا',
  'PARTIALLY_FUNDED',
  '2027-03-01',
  null,
  false, false, true,
  'https://www.utwente.nl/en/education/scholarship-finder/itc-excellence-scholarship-programme/',
  'https://www.utwente.nl/en/education/scholarship-finder/itc-excellence-scholarship-programme/',
  'University of Twente', 'https://www.utwente.nl/en/education/scholarship-finder/itc-excellence-scholarship-programme/',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'twente-itc-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'twente-itc-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الجزائر' as nat union all select 'جزر القمر' union all select 'جيبوتي' union all select 'مصر' union all select 'العراق' union all select 'الأردن' union all select 'لبنان' union all select 'ليبيا' union all select 'موريتانيا' union all select 'المغرب' union all select 'الصومال' union all select 'السودان' union all select 'سوريا' union all select 'تونس' union all select 'اليمن') n
where o.slug = 'twente-itc-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة معهد هاربين للتكنولوجيا للطلاب الدوليين (بكالوريوس) 2027 في الصين =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'hit-international-ug-scholarship-2027',
  'منحة معهد هاربين للتكنولوجيا للطلاب الدوليين (بكالوريوس) 2027 في الصين',
  true,
  'معهد هاربين للتكنولوجيا (HIT) بالصين بيعطي طلاب البكالوريوس الدوليين إعفاء من الرسوم بنسبة 20% لحد 100% حسب التفوق. آخر موعد لمنحة الجامعة 20 نيسان 2027.',
  'منحة HIT International Students Scholarship من معهد هاربين للتكنولوجيا (Harbin Institute of Technology) لطلاب البكالوريوس الدوليين اللي بيبدؤوا أيلول 2027، ببرامج بالإنجليزي أو بالصيني.

مين بقدر يقدّم؟
- طالب مش صيني الجنسية، معه شهادة ثانوية، وعمره أقل من 25 سنة (لمنحة الجامعة).
- للبرامج الإنجليزية: IELTS 6.0 أو ما يعادله. للبرامج الصينية: HSK 4 بعلامة 210 على الأقل.
- لازم تقدّم امتحان CSCA (اختبار الكفاءة الدراسية للدراسة بالصين).

شو بتغطي؟
- إعفاء من الرسوم حسب الفئة: النخبة 100%، الأولى 50%، الثانية 30%، الثالثة 20%.
- في كمان منحة الحكومة الصينية (CSC) الكاملة، بس مواعيدها بتمشي عن طريق السفارة الصينية ببلدك.

الأوراق المطلوبة
- طلب أونلاين على بوابة apply.hit.edu.cn مع رفع الأوراق ودفع رسوم الطلب (600 يوان لطلبات المنح).
- ممكن تنطلب مقابلة للمرشحين.

آخر موعد: 20 نيسان 2027 لمنحة الجامعة.',
  'منح دراسية',
  'معهد هاربين للتكنولوجيا',
  'الصين',
  'PARTIALLY_FUNDED',
  '2027-04-20',
  null,
  false, false, true,
  'https://studyathit.hit.edu.cn/18337/list.htm',
  'https://apply.hit.edu.cn/',
  'Harbin Institute of Technology', 'https://studyathit.hit.edu.cn/18337/list.htm',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'hit-international-ug-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'hit-international-ug-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'hit-international-ug-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الرئيس للتميّز الدولي بجامعة يورك في كندا (بكالوريوس 2027) بقيمة 180,000 دولار كندي =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'york-u-presidents-intl-excellence-2027',
  'منحة الرئيس للتميّز الدولي بجامعة يورك في كندا (بكالوريوس 2027) بقيمة 180,000 دولار كندي',
  true,
  'جامعة يورك الكندية (تورونتو) بتعطي طلاب البكالوريوس الدوليين المتفوقين منحة 45,000 دولار كندي بالسنة لمدة 4 سنين. لازم ترشيح من المدرسة، وآخر موعد 27 كانون الثاني 2027.',
  'منحة President''s International Scholarship of Excellence من جامعة يورك (York University) في تورونتو لطلاب الثانوية الدوليين المتفوقين اللي بيبدؤوا البكالوريوس خريف 2027.

مين بقدر يقدّم؟
- طالب دولي (من أي دولة) بيدفع رسوم دولية، عمره أقل من 21 سنة لحد 31 كانون الأول 2027.
- متخرج من الثانوية من أقل من سنتين وما درس بجامعة قبل.
- معدل قبول نهائي 80% (A) أو ما يعادله على الأقل، مع نشاط قيادي وتطوعي.
- لازم يرشّحك المرشد أو مدير المدرسة (كل مدرسة بترشّح طالبين بالكثير).

شو بتغطي؟
- 180,000 دولار كندي على 4 سنين (45,000 بالسنة).

الأوراق المطلوبة
- قدّم على بكالوريوس بيورك لخريف 2027 وخذ رقم York Reference Number.
- طلب المنحة أونلاين: بيان شخصي (500 كلمة بالكثير)، لحد 3 أنشطة و3 جوائز سابقة، معلومات المرشّح، وملف مالي.
- المرشّح بيوصله رابط ليأكد الترشيح ويرفع رسالة توصية.

آخر موعد: 27 كانون الثاني 2027 لطلب الطالب، و4 شباط 2027 للترشيح والتوصية.',
  'منح دراسية',
  'جامعة يورك (كندا)',
  'كندا',
  'PARTIALLY_FUNDED',
  '2027-01-27',
  null,
  false, false, true,
  'https://futurestudents.yorku.ca/presidents-international-scholarship-excellence',
  'https://futurestudents.yorku.ca/presidents-international-scholarship-excellence-application-guides',
  'York University', 'https://futurestudents.yorku.ca/presidents-international-scholarship-excellence',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'york-u-presidents-intl-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'york-u-presidents-intl-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'york-u-presidents-intl-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة أديلايد للتميّز الأكاديمي (خصم 50% من الرسوم) 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'adelaide-academic-excellence-50-2027',
  'منحة جامعة أديلايد للتميّز الأكاديمي (خصم 50% من الرسوم) 2027',
  true,
  'جامعة أديلايد الأسترالية بتعطي الطلاب الدوليين المتفوقين جدًا خصم 50% من الرسوم طول البكالوريوس أو الماجستير. التقديم مفتوح وبيتقيّم أول بأول لحد ما تخلص المنح.',
  'منحة Adelaide Academic Excellence Scholarship (50%) من جامعة أديلايد (Adelaide University) للطلاب الدوليين بالبكالوريوس والماجستير بالمساقات الدراسية. التقديم فتح 24 آب 2026.

مين بقدر يقدّم؟
- طالب دولي من أي دولة.
- للبكالوريوس: ATAR 99 أو ما يعادله دوليًا (يعني من الأوائل جدًا).
- للماجستير: معدل 6.7 من 7 أو ما يعادله.
- مستثنى أغلب برامج الطب وطب الأسنان والعلوم الصحية وبعض برامج MBA وعلم النفس، وحاملي منح Australia Awards.

شو بتغطي؟
- خصم 50% من الرسوم الدراسية طول مدة البرنامج، بشرط تحافظ على معدل 5.5 من 7.

كيف تقدّم؟
- عبّي نموذج طلب المنحة (Adelaide Academic Excellence Scholarship Application Form) وتابع التعليمات.
- لجنة بتقيّم الطلبات على أساس التفوق، والمنحة بتنضاف لعرض القبول.

آخر موعد: ما في موعد ثابت، الطلبات بتتقيّم أول بأول لحد ما تخلص المنح، فقدّم بكير.',
  'منح دراسية',
  'جامعة أديلايد',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'مفتوحة لحد ما تخلص المنح (تقييم أول بأول)',
  true, false, true,
  'https://adelaide.edu.au/study/scholarships/int/adelaide-academic-excellence-scholarship-50/',
  'https://adelaide.edu.au/study/scholarships/int/adelaide-academic-excellence-scholarship-50/',
  'Adelaide University', 'https://adelaide.edu.au/study/scholarships/int/adelaide-academic-excellence-scholarship-50/',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'adelaide-academic-excellence-50-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'adelaide-academic-excellence-50-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'adelaide-academic-excellence-50-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة موناش الدولية للتفوق للبكالوريوس (15,000 دولار أسترالي بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'monash-international-merit-2027',
  'منحة موناش الدولية للتفوق للبكالوريوس (15,000 دولار أسترالي بالسنة)',
  true,
  'جامعة موناش الأسترالية بتعطي 20 منحة بالسنة بقيمة 15,000 دولار أسترالي سنويًا (لحد 75,000) لطلاب البكالوريوس الدوليين، تلقائيًا مع عرض القبول.',
  'منحة Monash International Merit Scholarship من جامعة موناش (Monash University) لطلاب البكالوريوس الدوليين المتفوقين بحرم موناش في أستراليا.

مين بقدر يقدّم؟
- طالب دولي من أي دولة، معه عرض قبول نهائي (غير مشروط) لبكالوريوس دوام كامل بحرم موناش بأستراليا.
- مش طالب حالي بموناش ولا ببرامج Monash Pathway، ومستثنى بكالوريوس العلوم الطبية والطب MD والطلاب المحوّلين.

شو بتغطي؟
- 15,000 دولار أسترالي بالسنة (لكل 48 ساعة معتمدة) لحد ما تخلص البكالوريوس، يعني لحد 75,000 دولار.
- 20 منحة بالسنة بس.

كيف تقدّم؟
- ما في طلب منفصل: أي حدا معه عرض قبول بكالوريوس مؤهل بينحسب تلقائيًا.

آخر موعد: ما في موعد منفصل، بتنعطى مع عروض القبول على مدار السنة.',
  'منح دراسية',
  'جامعة موناش',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول',
  true, false, true,
  'https://monash.edu/study/fees-scholarships/scholarships/find-a-scholarship/international-merit-5770',
  'https://monash.edu/study/fees-scholarships/scholarships/find-a-scholarship/international-merit-5770',
  'Monash University', 'https://monash.edu/study/fees-scholarships/scholarships/find-a-scholarship/international-merit-5770',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'monash-international-merit-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'monash-international-merit-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'monash-international-merit-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة Thrive من جامعة سوانزي للماجستير (خصم 4,000 جنيه) 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'swansea-thrive-bursary-2027',
  'منحة Thrive من جامعة سوانزي للماجستير (خصم 4,000 جنيه) 2027',
  true,
  'جامعة سوانزي البريطانية بتعطي خصم 4,000 جنيه تلقائيًا لطلاب الماجستير (التعليمي) الممولين ذاتيًا من الأردن ومصر ولبنان والمغرب ودول الخليج، بدون طلب منفصل.',
  'منحة Thrive Bursary من جامعة سوانزي (Swansea University) بويلز لطلاب الدراسات العليا التعليمية الجدد الممولين ذاتيًا من دول محددة.

مين بقدر يقدّم؟
- طالب جديد ممول ذاتيًا على برنامج دراسات عليا تعليمي (ماجستير).
- مقيم بدولة من القائمة، ومن الدول العربية: البحرين، مصر، الأردن، الكويت، لبنان، المغرب، عُمان، قطر، السعودية، الإمارات.

شو بتغطي؟
- خصم 4,000 جنيه إسترليني من الرسوم الدراسية.

كيف تقدّم؟
- ما في طلب منفصل: بتنعطى تلقائيًا للمؤهلين مع عرض القبول.

آخر موعد: ما في موعد منفصل، بتنعطى مع القبول لدخول أيلول 2027.',
  'منح دراسية',
  'جامعة سوانزي',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول',
  true, false, true,
  'https://swansea.ac.uk/international-students/my-finances/international-scholarships/pg-scholarships/',
  'https://swansea.ac.uk/international-students/my-finances/international-scholarships/pg-scholarships/',
  'Swansea University', 'https://swansea.ac.uk/international-students/my-finances/international-scholarships/pg-scholarships/',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'swansea-thrive-bursary-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'swansea-thrive-bursary-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'البحرين' as nat union all select 'مصر' union all select 'الأردن' union all select 'الكويت' union all select 'لبنان' union all select 'المغرب' union all select 'عُمان' union all select 'قطر' union all select 'السعودية' union all select 'الإمارات') n
where o.slug = 'swansea-thrive-bursary-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة نائب الرئيس للتميّز الدولي بجامعة برونيل للماجستير 2027-2028 (خصم 6,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'brunel-vc-pg-intl-excellence-2027',
  'منحة نائب الرئيس للتميّز الدولي بجامعة برونيل للماجستير 2027-2028 (خصم 6,000 جنيه)',
  true,
  'جامعة برونيل بلندن بتعطي خصم 6,000 جنيه تلقائيًا لطلاب الماجستير الدوليين الممولين ذاتيًا اللي معهم بكالوريوس 2:1 أو ما يعادله، لدخول أيلول 2027 أو كانون الثاني 2028.',
  'منحة Vice Chancellor''s Postgraduate International Excellence Award من جامعة برونيل (Brunel University London) لطلاب الماجستير والـMRes الدوليين بالسنة 2027-2028.

مين بقدر يقدّم؟
- طالب دولي من أي دولة بيدفع الرسوم الدولية على حسابه (مش مبتعث).
- معك بكالوريوس بدرجة 2:1 بريطانية أو ما يعادلها.
- معك عرض قبول لماجستير تعليمي أو MRes دوام كامل (مش الدكتوراه ولا التعليم عن بعد).

شو بتغطي؟
- خصم 6,000 جنيه إسترليني من الرسوم لسنة واحدة (أو لكل سنة إذا البرنامج سنتين دوام كامل).

كيف تقدّم؟
- ما في نموذج طلب: بتنحسب تلقائيًا لما تحقق الشروط وتدفع العربون (5,000 جنيه) ويوصل للجامعة.

آخر موعد: 1 أيلول 2027 لدخول أيلول 2027 (و30 تشرين الثاني 2027 لدخول كانون الثاني 2028)، والمواعيد إرشادية.',
  'منح دراسية',
  'جامعة برونيل لندن',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-09-01',
  null,
  false, false, true,
  'https://www.brunel.ac.uk/scholarships/vice-chancellors-postgraduate-international-excellence-award-terms-and-conditions-202728',
  'https://www.brunel.ac.uk/scholarships/vice-chancellors-postgraduate-international-excellence-award-terms-and-conditions-202728',
  'Brunel University London', 'https://www.brunel.ac.uk/scholarships/vice-chancellors-postgraduate-international-excellence-award-terms-and-conditions-202728',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'brunel-vc-pg-intl-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'brunel-vc-pg-intl-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'brunel-vc-pg-intl-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة كوينزلاند للطلاب الدوليين المتفوقين 2027 (خصم 20%) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'uq-international-high-achievers-2027',
  'منحة جامعة كوينزلاند للطلاب الدوليين المتفوقين 2027 (خصم 20%)',
  true,
  'جامعة كوينزلاند الأسترالية بتعطي خصم 20% من الرسوم طول مدة البكالوريوس أو الماجستير للطلاب الدوليين المتفوقين اللي بيبدؤوا 2027، تلقائيًا مع طلب القبول.',
  'منحة UQ International High Achievers Award من جامعة كوينزلاند (The University of Queensland) للطلاب الدوليين المتفوقين اللي بيبدؤوا برامج دوام كامل بـ2027.

مين بقدر يقدّم؟
- طالب دولي من أي دولة، مقدّم على برنامج بكالوريوس أو ماجستير بالمساقات (دوام كامل) بيبدأ 2027.
- حققت شروط عرض القبول واللغة الإنجليزية، وعلاماتك منافسة بين المقبولين.
- ما معك منحة أو خصم ثاني من الجامعة (غير منحة اللغة الإنجليزية) ولا ابتعاث كامل من جهة ثانية.

شو بتغطي؟
- خصم 20% من الرسوم الدراسية كل فصل طول مدة البرنامج.

كيف تقدّم؟
- ما في طلب منفصل: بتنحسب تلقائيًا لما تقدّم على برنامج بالجامعة، والعرض بيجي مع عرض القبول.

آخر موعد: ما في موعد منفصل، والجامعة بتبلّغك بموعد قبول المنحة لما تنعرض عليك.',
  'منح دراسية',
  'جامعة كوينزلاند',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027)',
  true, false, true,
  'https://scholarships.uq.edu.au/scholarship/uq-international-high-achievers-award',
  'https://scholarships.uq.edu.au/scholarship/uq-international-high-achievers-award',
  'The University of Queensland', 'https://scholarships.uq.edu.au/scholarship/uq-international-high-achievers-award',
  '2026-12-19 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'uq-international-high-achievers-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'uq-international-high-achievers-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'uq-international-high-achievers-2027'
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

-- ##### دفعة البحث اليومي 2026-12-18 #####

-- ===== منح التميّز العالمية من جامعة كلية دبلن UCD للبكالوريوس والماجستير 2027/28 (50% أو 100% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ucd-global-excellence-2027',
  'منح التميّز العالمية من جامعة كلية دبلن UCD للبكالوريوس والماجستير 2027/28 (50% أو 100% من الرسوم)',
  true,
  'جامعة كلية دبلن (UCD) بإيرلندا بتعطي منح بتغطي نص الرسوم أو كلها لطلاب البكالوريوس والماجستير من خارج الاتحاد الأوروبي. لطلاب الشرق الأوسط وأفريقيا آخر موعد 28 شباط 2027.',
  'منح التميّز العالمية (UCD Global Excellence Scholarships) لسنة 2027/28 بجامعة كلية دبلن، أكبر جامعة بإيرلندا.

مين بقدر يقدّم؟
- طالب جديد مصنّف "من خارج الاتحاد الأوروبي" بالرسوم الدراسية.
- عندك قبول أو قبول مشروط ببرنامج بكالوريوس أو ماجستير دراسي (taught) مؤهل.
- بعض البرامج مستثناة، فشيك على قائمة البرامج المؤهلة 2027 بصفحة المنحة.

شو بتغطي؟
- 100% أو 50% من الرسوم الدراسية، وعدد المنح محدود.
- ما بتغطي المعيشة ولا السكن.

كيف تقدّم؟
- قدّم على البرنامج بأسرع وقت (لازم طلب البرنامج يكون واصل لحد 5 شباط 2027 إذا لسا ما معك قبول).
- بعدها عبّي طلب المنحة من رابط Apply Now بصفحة المنحة حسب تعليمات 2027/28.
- النتائج بتطلع تقريبًا بعد 7 أسابيع من الموعد عن طريق SISWeb.

آخر موعد: 28 شباط 2027 لطلاب الشرق الأوسط وأفريقيا (بكالوريوس وماجستير)، و31 آذار 2027 لباقي الطلاب.',
  'منح دراسية',
  'جامعة كلية دبلن UCD',
  'إيرلندا',
  'PARTIALLY_FUNDED',
  '2027-02-28',
  null,
  false, false, true,
  'https://www.ucd.ie/global/scholarships/globalexcellencescholarships',
  'https://www.ucd.ie/global/scholarships/globalexcellencescholarships',
  'University College Dublin', 'https://www.ucd.ie/global/scholarships/globalexcellencescholarships',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ucd-global-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'ucd-global-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ucd-global-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التميّز الدولية من جامعة سانت أندروز للبكالوريوس 2027 (رسوم كاملة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'st-andrews-intl-excellence-ug-2027',
  'منحة التميّز الدولية من جامعة سانت أندروز للبكالوريوس 2027 (رسوم كاملة)',
  true,
  'جامعة سانت أندروز الاسكتلندية بتعطي منحة بتغطي الرسوم الدراسية كاملة طول سنين البكالوريوس لطالب دولي متميّز بيبدأ 2027. آخر موعد 27 كانون الثاني 2027.',
  'منحة التميّز الدولية (International Excellence Scholarship) بجامعة سانت أندروز، من أعرق جامعات بريطانيا.

مين بقدر يقدّم؟
- طالب مصنّف "Overseas" بالرسوم، بيبدأ سنة أولى بكالوريوس بـ 2027 (أو دخول مباشر للسنة الثانية، بس مش تحويل من جامعة ثانية).
- مستثنى: الطب وبرامج BA International Honours المشتركة مع William & Mary.
- ما في شرط جنسية.

شو بتغطي؟
- الرسوم الدراسية كاملة لكل سنة من سنين البكالوريوس (منحة وحدة بس، فالمنافسة قوية).
- ما بتغطي المعيشة ولا السكن.

كيف تقدّم؟
- قدّم على البرنامج أول، وبعد يومين عمل بتوصلك بيانات الدخول على My Application.
- من قسم Scholarships and Funding عبّي نموذج "University of St Andrews International Undergraduate Scholarships" (ما لازم تستنى القبول).
- النتائج بأسبوع 17 آذار 2027.

آخر موعد: الأربعاء 27 كانون الثاني 2027.',
  'منح دراسية',
  'جامعة سانت أندروز',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-01-27',
  null,
  false, false, true,
  'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/undergraduate-scholarships/international-excellence-scholarship/',
  'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/undergraduate-scholarships/international-excellence-scholarship/',
  'University of St Andrews', 'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/undergraduate-scholarships/international-excellence-scholarship/',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'st-andrews-intl-excellence-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'st-andrews-intl-excellence-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'st-andrews-intl-excellence-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة سانت أندروز الدولية للبكالوريوس حسب الحاجة المادية 2027 (10,000 جنيه سنويًا) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'st-andrews-intl-ug-need-2027',
  'منحة سانت أندروز الدولية للبكالوريوس حسب الحاجة المادية 2027 (10,000 جنيه سنويًا)',
  true,
  'منحة من جامعة سانت أندروز بقيمة 10,000 جنيه بالسنة من الرسوم طول البكالوريوس، للطلاب الدوليين اللي وضعهم المادي صعب. آخر موعد 27 كانون الثاني 2027.',
  'منحة سانت أندروز الدولية للبكالوريوس (International Undergraduate Scholarship) بتنعطى على أساس الحاجة المادية.

مين بقدر يقدّم؟
- طالب مصنّف "Overseas" بالرسوم، بيبدأ سنة أولى بكالوريوس بـ 2027 (أو دخول مباشر للسنة الثانية).
- الاختيار حسب دخل العيلة والظروف المادية، وبتقدر تذكر إذا كان عندك دعم مادي سابق، أو بتعيش بمنطقة محرومة، أو عندك إعاقة.

شو بتغطي؟
- 4 منح على الأقل، كل وحدة 10,000 جنيه إسترليني خصم من الرسوم كل سنة من سنين الدراسة.

الأوراق المطلوبة
- دخل العيلة السنوي الإجمالي بالجنيه الإسترليني (مع سعر الصرف إذا عملتك غير).

كيف تقدّم؟
- قدّم على البرنامج أول، وبعدها عبّي نموذج "University of St Andrews International Undergraduate Scholarships" على My Application (نفس النموذج بيدخلك كمان لمنحة التميّز).
- النتائج بنص آذار 2027.

آخر موعد: الأربعاء 27 كانون الثاني 2027.',
  'منح دراسية',
  'جامعة سانت أندروز',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-01-27',
  null,
  false, false, true,
  'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/undergraduate-scholarships/international-undergraduate-scholarship/',
  'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/undergraduate-scholarships/international-undergraduate-scholarship/',
  'University of St Andrews', 'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/undergraduate-scholarships/international-undergraduate-scholarship/',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'st-andrews-intl-ug-need-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'st-andrews-intl-ug-need-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'st-andrews-intl-ug-need-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة سانت ليونارد للماجستير الدولي من جامعة سانت أندروز 2027 (لحد رسوم كاملة وراتب) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'st-leonards-masters-intl-2027',
  'منحة سانت ليونارد للماجستير الدولي من جامعة سانت أندروز 2027 (لحد رسوم كاملة وراتب)',
  true,
  'جامعة سانت أندروز بتعطي منح ماجستير للطلاب الدوليين بمستويات مختلفة: أعلاها بتغطي الرسوم كاملة مع راتب 18,000 جنيه. آخر موعد 3 شباط 2027.',
  'منحة سانت ليونارد للماجستير (St Leonard''s Masters Scholarship - International) لسنة 2027.

مين بقدر يقدّم؟
- طالب مصنّف "Overseas" بالرسوم، من أي دولة.
- دراسة دوام كامل بماجستير مدته سنة (أو أول سنة من iPhD أو MPhil أو MFA)، بتبدأ أيلول 2027 أو كانون الثاني 2028.
- مش للدكتوراه ولا الدبلومات ولا البرامج أونلاين.

شو بتغطي؟ (3 مستويات)
- Global Widening Participation: رسوم كاملة + راتب 18,000 جنيه + حجز غرفة سكن (أجرة السكن عليك).
- Leadership: خصم 75% من الرسوم + لحد 2,000 جنيه للتطوير المهني.
- Excellence: خصم 25% أو 50% من الرسوم.

الأوراق المطلوبة
- توصيتين (أكاديمية وشخصية) وكشف العلامات.

كيف تقدّم؟
- قدّم على البرنامج أول، وبعدها من My Application ادخل Scholarships and Funding ودوّر على "St Leonard''s Masters Scholarship (International)".

آخر موعد: الأربعاء 3 شباط 2027.',
  'منح دراسية',
  'جامعة سانت أندروز',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-02-03',
  null,
  false, false, true,
  'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/postgraduate-scholarships/st-leonards-masters-scholarship-international',
  'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/postgraduate-scholarships/st-leonards-masters-scholarship-international',
  'University of St Andrews', 'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/postgraduate-scholarships/st-leonards-masters-scholarship-international',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'st-leonards-masters-intl-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'st-leonards-masters-intl-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'st-leonards-masters-intl-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة كلية الهندسة بجامعة ستراثكلايد للماجستير الدولي أيلول 2027 (6,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'strathclyde-engineering-intl-pgt-2027',
  'منحة كلية الهندسة بجامعة ستراثكلايد للماجستير الدولي أيلول 2027 (6,000 جنيه)',
  true,
  'جامعة ستراثكلايد بغلاسكو بتخصم 6,000 جنيه من رسوم الماجستير بكلية الهندسة للطلاب الدوليين اللي بيبدؤوا أيلول 2027، وبتنعطى تلقائيًا. آخر موعد 27 آب 2027.',
  'منحة كلية الهندسة الدولية للماجستير (Faculty of Engineering International Scholarship) بجامعة ستراثكلايد، لدفعة أيلول 2027.

مين بقدر يقدّم؟
- طالب دولي (من خارج الاتحاد الأوروبي) بيدفع رسومه بنفسه.
- معك قبول بماجستير دراسي دوام كامل بكلية الهندسة بغلاسكو (هندسة، عمارة، هندسة بحرية وغيرها).
- مش للي ممولين بالكامل من حكومة أو سفارة.

شو بتغطي؟
- 6,000 جنيه إسترليني خصم من الرسوم الدراسية.
- في كمان عدد محدود من جوائز العميد للتميّز (9,000 لـ 12,000 جنيه).

كيف تقدّم؟
- ما في طلب منفصل: المنحة بتنعطى تلقائيًا للمقبولين المؤهلين وبتظهر بملفك بعد ما تدفع العربون.

آخر موعد: 27 آب 2027 (فتحت 2 تشرين الثاني 2026).',
  'منح دراسية',
  'جامعة ستراثكلايد',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-08-27',
  null,
  false, false, true,
  'https://www.strath.ac.uk/studywithus/scholarships/facultyofengineeringinternationalscholarshippgtseptember2027/',
  'https://www.strath.ac.uk/studywithus/scholarships/facultyofengineeringinternationalscholarshippgtseptember2027/',
  'University of Strathclyde', 'https://www.strath.ac.uk/studywithus/scholarships/facultyofengineeringinternationalscholarshippgtseptember2027/',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'strathclyde-engineering-intl-pgt-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'strathclyde-engineering-intl-pgt-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'strathclyde-engineering-intl-pgt-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة كلية العلوم الإنسانية والاجتماعية بجامعة ستراثكلايد للماجستير الدولي 2027 (6,000 لـ 8,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'strathclyde-hass-intl-masters-2027',
  'منحة كلية العلوم الإنسانية والاجتماعية بجامعة ستراثكلايد للماجستير الدولي 2027 (6,000 لـ 8,000 جنيه)',
  true,
  'خصم 6,000 أو 8,000 جنيه من رسوم الماجستير بكلية العلوم الإنسانية والاجتماعية بجامعة ستراثكلايد للطلاب الدوليين، بيبدأ أيلول 2027 وبتنعطى تلقائيًا.',
  'منح الماجستير الدولية بكلية العلوم الإنسانية والاجتماعية (Humanities & Social Sciences International Masters Scholarships) بجامعة ستراثكلايد لدفعة أيلول 2027.

مين بقدر يقدّم؟
- طالب دولي (من خارج الاتحاد الأوروبي) بيدفع رسومه بنفسه.
- معك قبول ببرنامج ماجستير أو MSW أو PGDE دوام كامل بالحرم الجامعي.
- البرامج أونلاين والدبلومات مش مشمولة.

شو بتغطي؟
- 8,000 جنيه لماجستيرات القانون وعلم النفس والصحة.
- 6,000 جنيه لباقي البرامج المؤهلة.

كيف تقدّم؟
- ما في طلب منفصل: بتنعطى تلقائيًا بعد ما الجامعة تتأكد إنك دفعت العربون.

آخر موعد: 31 آب 2027 (لازم يكون العربون مدفوع لهالتاريخ).',
  'منح دراسية',
  'جامعة ستراثكلايد',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-08-31',
  null,
  false, false, true,
  'https://www.strath.ac.uk/studywithus/scholarships/humanitiessocialsciencesinternationalmastersscholarshipsseptember/',
  'https://www.strath.ac.uk/studywithus/scholarships/humanitiessocialsciencesinternationalmastersscholarshipsseptember/',
  'University of Strathclyde', 'https://www.strath.ac.uk/studywithus/scholarships/humanitiessocialsciencesinternationalmastersscholarshipsseptember/',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'strathclyde-hass-intl-masters-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'strathclyde-hass-intl-masters-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'strathclyde-hass-intl-masters-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة أبردين العالمية للماجستير 2027/28 (8,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'aberdeen-global-scholarship-pg-2027',
  'منحة أبردين العالمية للماجستير 2027/28 (8,000 جنيه)',
  true,
  'جامعة أبردين الاسكتلندية بتخصم 8,000 جنيه من رسوم الماجستير للطلاب الدوليين اللي بيدفعوا على حسابهم، وبتنعطى تلقائيًا بدون طلب.',
  'منحة أبردين العالمية للدراسات العليا (Aberdeen Global Scholarship - Postgraduate) للسنتين الدراسيتين 2026/27 و2027/28.

مين بقدر يقدّم؟
- طالب ماجستير (دراسي أو بحثي) دوام كامل بالحرم الجامعي بأبردين، مصنّف دولي بالرسوم.
- بتدفع على حسابك: مش ممول بالكامل من جهة ثانية ولا معك منحة كاملة ثانية من الجامعة.
- مستثنى: DPLP وPGDE وطب الأسنان.

شو بتغطي؟
- 8,000 جنيه إسترليني خصم من الرسوم الدراسية.

كيف تقدّم؟
- ما في طلب: المنحة بتنحط تلقائيًا للمؤهلين وبتظهر على الـ CAS.

آخر موعد: ما في موعد، متاحة لحد إشعار آخر.',
  'منح دراسية',
  'جامعة أبردين',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'متاحة لحد إشعار آخر (بتنعطى تلقائيًا)',
  true, false, true,
  'https://www.abdn.ac.uk/study/funding/561',
  'https://www.abdn.ac.uk/study/funding/561',
  'University of Aberdeen', 'https://www.abdn.ac.uk/study/funding/561',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'aberdeen-global-scholarship-pg-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'aberdeen-global-scholarship-pg-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'aberdeen-global-scholarship-pg-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التميّز العالمية من جامعة دندي للبكالوريوس والماجستير أيلول 2027 (3,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'dundee-global-excellence-2027',
  'منحة التميّز العالمية من جامعة دندي للبكالوريوس والماجستير أيلول 2027 (3,000 جنيه)',
  true,
  'جامعة دندي الاسكتلندية بتخصم 3,000 جنيه من الرسوم للطلاب الدوليين المتفوقين بالبكالوريوس والماجستير اللي بيبدؤوا أيلول 2027، بدون طلب منفصل.',
  'منحة التميّز العالمية (Global Excellence Scholarship) بجامعة دندي لدفعة أيلول 2027، والشرق الأوسط من المناطق المؤهلة.

مين بقدر يقدّم؟
- طالب دولي بالرسوم (حسب رسالة القبول)، دوام كامل بالحرم الجامعي.
- ماجستير: قبول ببرنامج رسومه 19,900 جنيه أو أكثر، ومعدل يعادل الدرجة الأولى البريطانية (First Class).
- بكالوريوس: قبول ببرنامج رسومه 19,450 جنيه أو أكثر (غير الطب وطب الأسنان)، ونتائج تعادل AAB بالـ A-level.

شو بتغطي؟
- 3,000 جنيه إسترليني خصم من الرسوم.

كيف تقدّم؟
- ما في طلب منفصل: بس ارفع شهاداتك النهائية، وقسم القبول بيراجعها (ما بتنعطى على العلامات المتوقعة).

آخر موعد: الخميس 14 تشرين الأول 2027.',
  'منح دراسية',
  'جامعة دندي',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-10-14',
  null,
  false, false, true,
  'https://www.dundee.ac.uk/scholarships/global-excellence-scholarship-postgraduate-september-2027',
  'https://www.dundee.ac.uk/scholarships/global-excellence-scholarship-postgraduate-september-2027',
  'University of Dundee', 'https://www.dundee.ac.uk/scholarships/global-excellence-scholarship-postgraduate-september-2027',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'dundee-global-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'dundee-global-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'dundee-global-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة رئيس جامعة ستيرلنغ للماجستير الدولي 2027-28 (7,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'stirling-vc-pg-intl-2027',
  'منحة رئيس جامعة ستيرلنغ للماجستير الدولي 2027-28 (7,000 جنيه)',
  true,
  'جامعة ستيرلنغ الاسكتلندية بتعطي 100 منحة خصم 7,000 جنيه من رسوم السنة الأولى للماجستير، للطلاب الدوليين اللي بيبدؤوا أيلول 2027 أو كانون الثاني 2028.',
  'منحة رئيس الجامعة للدراسات العليا الدولية (Vice Chancellor''s Postgraduate International Scholarship) بجامعة ستيرلنغ.

مين بقدر يقدّم؟
- طالب جديد مصنّف دولي بالرسوم، من أي دولة، وبيدفع على حسابه.
- معك قبول (مشروط أو نهائي) بماجستير دراسي دوام كامل بحرم ستيرلنغ، بيبدأ أيلول 2027 أو كانون الثاني 2028.
- مستثنى: البرامج أونلاين وMRes وMPhil.

شو بتغطي؟
- 7,000 جنيه إسترليني خصم من رسوم السنة الأولى (100 منحة).

كيف تقدّم؟
- عبّي نموذج "Vice Chancellor''s Scholarship Application 2027-28" من صفحة المنحة.
- إذا انقبلت لازم تدفع عربون 1,000 جنيه بالموعد المكتوب برسالة العرض.
- التقديم على دفعات، وكل ما قدّمت بكير أحسن.

آخر موعد: آخر دفعة بتسكّر 30 تشرين الأول 2027 (لبداية كانون الثاني 2028).',
  'منح دراسية',
  'جامعة ستيرلنغ',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-10-30',
  null,
  false, false, true,
  'https://www.stir.ac.uk/scholarships/general/postgraduate/vice-chancellors-postgraduate-international-scholarship/',
  'https://www.stir.ac.uk/scholarships/general/postgraduate/vice-chancellors-postgraduate-international-scholarship/',
  'University of Stirling', 'https://www.stir.ac.uk/scholarships/general/postgraduate/vice-chancellors-postgraduate-international-scholarship/',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'stirling-vc-pg-intl-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'stirling-vc-pg-intl-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'stirling-vc-pg-intl-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة ستيرلنغ الدولية للبكالوريوس 2027 (10,000 جنيه على 4 سنين) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'stirling-intl-ug-scholarship-2027',
  'منحة جامعة ستيرلنغ الدولية للبكالوريوس 2027 (10,000 جنيه على 4 سنين)',
  true,
  'جامعة ستيرلنغ بتخصم 2,500 جنيه كل سنة (10,000 على 4 سنين) من رسوم البكالوريوس لكل الطلاب الدوليين المقبولين، تلقائيًا وبدون طلب.',
  'المنحة الدولية للبكالوريوس (International Undergraduate Scholarship) بجامعة ستيرلنغ الاسكتلندية.

مين بقدر يقدّم؟
- كل الطلاب الدوليين (حسب تصنيف الرسوم) من أي دولة.
- معك قبول ببكالوريوس دوام كامل بيبدأ كانون الثاني 2027 أو أيلول 2027 أو كانون الثاني 2028.

شو بتغطي؟
- 2,500 جنيه إسترليني خصم من الرسوم كل سنة، يعني 10,000 جنيه على 4 سنين.
- ما بتنجمع مع منح ستيرلنغ الثانية (إلا منحة الرياضة).

كيف تقدّم؟
- ما في طلب منفصل: الجامعة بتحددك تلقائيًا من طلب القبول.

آخر موعد: ما في موعد منفصل، بتمشي مع مواعيد القبول.',
  'منح دراسية',
  'جامعة ستيرلنغ',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'بتنعطى تلقائيًا مع القبول (دفعات 2027 وكانون الثاني 2028)',
  true, false, true,
  'https://www.stir.ac.uk/scholarships/general/undergraduate/international-undergraduate-scholarship',
  'https://www.stir.ac.uk/scholarships/general/undergraduate/international-undergraduate-scholarship',
  'University of Stirling', 'https://www.stir.ac.uk/scholarships/general/undergraduate/international-undergraduate-scholarship',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'stirling-intl-ug-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'stirling-intl-ug-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'stirling-intl-ug-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الحكومة الصينية للماجستير والدكتوراه بجامعة تسينغهوا 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'tsinghua-cgs-graduate-2027',
  'منحة الحكومة الصينية للماجستير والدكتوراه بجامعة تسينغهوا 2027',
  true,
  'جامعة تسينغهوا ببكين فتحت قبول 2027 للطلاب الدوليين بالماجستير والدكتوراه، ومعه منحة الحكومة الصينية الكاملة (رسوم وسكن وراتب وتأمين). كل قسم إله موعد لحد شباط 2027.',
  'قبول جامعة تسينغهوا للطلاب الدوليين بالماجستير والدكتوراه لسنة 2027، ومعه منح.

مين بقدر يقدّم؟
- أجنبي ما معه جنسية صينية، ومعه جواز ساري.
- للماجستير: بكالوريوس. للدكتوراه: ماجستير (و39 قسم بيقبلوا حملة البكالوريوس مباشرة بالدكتوراه).
- 54 قسم، منهم 40 برنامج بالإنجليزي. شروط اللغة والخبرة بتختلف حسب البرنامج.

شو بتغطي؟
- منحة الحكومة الصينية (CGS) الكاملة: الرسوم، سكن مجاني أو بدل سكن، راتب شهري، وتأمين صحي. في كمان نسخة جزئية.
- منحة حكومة بكين (BGS): الرسوم والتأمين الصحي لسنة.

ملاحظات
- رسوم الطلب 800 يوان.
- إذا بدك منحة الحكومة الصينية، جهّز شهادة HSK إذا البرنامج بطلبها.

آخر موعد: كل قسم إله موعد مكتوب بدليل البرامج، والتقديم عمومًا بين أيلول وشباط. الجامعة بتنصح تقدّم قبل الموعد بأسبوعين لـ 3 (عطلة الشتاء من 21 كانون الثاني لـ 17 شباط 2027).',
  'منح دراسية',
  'جامعة تسينغهوا',
  'الصين',
  'FULLY_FUNDED',
  null,
  'كل قسم إله موعد (التقديم بين أيلول 2026 وشباط 2027)',
  false, true, true,
  'https://yz.tsinghua.edu.cn/en/info/1035/1581.htm',
  'https://yz.tsinghua.edu.cn/en/info/1035/1581.htm',
  'Tsinghua University Graduate Admissions', 'https://yz.tsinghua.edu.cn/en/info/1035/1581.htm',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'tsinghua-cgs-graduate-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'tsinghua-cgs-graduate-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'tsinghua-cgs-graduate-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح جامعة مدينة دبلن DCU للطلاب من خارج أوروبا 2027-28 (لحد 6,100 يورو) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'dcu-international-scholarships-2027',
  'منح جامعة مدينة دبلن DCU للطلاب من خارج أوروبا 2027-28 (لحد 6,100 يورو)',
  true,
  'جامعة مدينة دبلن (DCU) بإيرلندا بتخصم من 1,850 لـ 6,100 يورو من رسوم البكالوريوس والماجستير للطلاب من خارج الاتحاد الأوروبي، تلقائيًا مع القبول.',
  'منح DCU الدولية للطلاب من خارج الاتحاد الأوروبي لسنة 2027-28.

مين بقدر يقدّم؟
- طالب من خارج الاتحاد الأوروبي معه قبول بواحد من البرامج المذكورة بصفحة المنحة (بكالوريوس أو ماجستير دوام كامل).

شو بتغطي؟ (خصم من الرسوم حسب الكلية)
- العلوم والصحة: 6,100 يورو للبكالوريوس (معظم البرامج)، و4,500 لـ 5,000 يورو للماجستير.
- الهندسة والحاسوب: 5,000 يورو للبكالوريوس و4,400 يورو للماجستير.
- كلية الأعمال: 2,800 يورو للبكالوريوس و2,000 يورو للماجستير.
- العلوم الإنسانية والاجتماعية: 1,850 يورو للبكالوريوس و2,000 يورو للماجستير.
- في كمان منحة الجدارة (DCU Merit Scholarship) للمتفوقين.

كيف تقدّم؟
- ما في طلب منفصل: بتندرس تلقائيًا لما تقدّم على DCU، وبيوصلك إيميل إذا أخذتها.

آخر موعد: ما في موعد منفصل، بتمشي مع مواعيد القبول.',
  'منح دراسية',
  'جامعة مدينة دبلن DCU',
  'إيرلندا',
  'PARTIALLY_FUNDED',
  null,
  'بتنعطى تلقائيًا مع القبول لسنة 2027-28',
  true, false, true,
  'https://www.dcu.ie/global/dcu-international-scholarships-non-eu-students-2027-28',
  'https://www.dcu.ie/global/dcu-international-scholarships-non-eu-students-2027-28',
  'Dublin City University', 'https://www.dcu.ie/global/dcu-international-scholarships-non-eu-students-2027-28',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'dcu-international-scholarships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'dcu-international-scholarships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'dcu-international-scholarships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة رئيس جامعة نيوكاسل الدولية للبكالوريوس 2027 (7,000 جنيه سنويًا) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'newcastle-vcis-ug-2027',
  'منحة رئيس جامعة نيوكاسل الدولية للبكالوريوس 2027 (7,000 جنيه سنويًا)',
  true,
  'جامعة نيوكاسل البريطانية بتخصم 7,000 جنيه كل سنة من رسوم البكالوريوس لطلاب دول محددة منها مصر والأردن والإمارات والمغرب والجزائر والبحرين. قدّم على UCAS لحد 13 كانون الثاني 2027.',
  'منح رئيس الجامعة الدولية للبكالوريوس (Vice-Chancellor''s International Scholarships) بجامعة نيوكاسل لدفعة أيلول 2027. المنحة لدول محددة.

مين بقدر يقدّم؟
- مقيم بواحدة من الدول المؤهلة، ومن الدول العربية: الجزائر، البحرين، مصر، الأردن، المغرب، الإمارات.
- مصنّف دولي بالرسوم ومعك قبول ببرنامج بكالوريوس مؤهل بحرم نيوكاسل لسنة 2027/28.

شو بتغطي؟
- 7,000 جنيه إسترليني بالسنة خصم من الرسوم، طول مدة البرنامج.

كيف تقدّم؟
- ما في نموذج منفصل: بتندرس تلقائيًا من طلبك على UCAS.
- إذا وصلك عرض لحد 31 آذار 2027، لازم تقبله (Firm أو Insurance) لحد 3 أيار 2027.

آخر موعد: 13 كانون الثاني 2027 (موعد UCAS للنظر المتساوي)، والمنح بتتوزع طول السنة.',
  'منح دراسية',
  'جامعة نيوكاسل',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-01-13',
  null,
  false, false, true,
  'https://www.ncl.ac.uk/undergraduate/fees-funding/scholarships-bursaries/vc-international',
  'https://www.ncl.ac.uk/undergraduate/fees-funding/scholarships-bursaries/vc-international',
  'Newcastle University', 'https://www.ncl.ac.uk/undergraduate/fees-funding/scholarships-bursaries/vc-international',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'newcastle-vcis-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'newcastle-vcis-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الجزائر' as nat union all select 'البحرين' union all select 'مصر' union all select 'الأردن' union all select 'المغرب' union all select 'الإمارات') n
where o.slug = 'newcastle-vcis-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة قادة المستقبل من جامعة لوبورو للماجستير أيلول 2027 (10,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'loughborough-future-leaders-2027',
  'منحة قادة المستقبل من جامعة لوبورو للماجستير أيلول 2027 (10,000 جنيه)',
  true,
  'جامعة لوبورو البريطانية بتخصم 10,000 جنيه من رسوم الماجستير للطلاب الدوليين اللي بيبدؤوا أيلول 2027. آخر موعد 3 أيار 2027.',
  'منحة قادة المستقبل (Future Leaders Scholarship) بجامعة لوبورو لدفعة أيلول 2027.

مين بقدر يقدّم؟
- طالب دولي بالرسوم معه قبول بماجستير دراسي بلوبورو لأيلول 2027 قبل ما يقدّم على المنحة.
- بتدفع على حسابك وبتقدر تثبت إنك قادر تغطي باقي الرسوم والمعيشة.

شو بتغطي؟
- 10,000 جنيه إسترليني خصم من الرسوم لسنة دراسية وحدة.
- المنح ما بتنجمع، وإذا أخذت أكثر من وحدة بتاخذ الأعلى.

كيف تقدّم؟
- عبّي نموذج الطلب من صفحة المنحة بعد ما يوصلك القبول.
- القرارات بتطلع لحد 1 تموز 2027.

آخر موعد: 3 أيار 2027.',
  'منح دراسية',
  'جامعة لوبورو',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-05-03',
  null,
  false, false, true,
  'https://lboro.ac.uk/study/postgraduate/fees-funding/masters-funding/future-leaders-scholarship/',
  'https://lboro.ac.uk/study/postgraduate/fees-funding/masters-funding/future-leaders-scholarship/',
  'Loughborough University', 'https://lboro.ac.uk/study/postgraduate/fees-funding/masters-funding/future-leaders-scholarship/',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'loughborough-future-leaders-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'loughborough-future-leaders-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'loughborough-future-leaders-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة كنت الدولية للماجستير أيلول 2027 (5,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'kent-international-pgt-2027',
  'منحة جامعة كنت الدولية للماجستير أيلول 2027 (5,000 جنيه)',
  true,
  'جامعة كنت البريطانية بتخصم 5,000 جنيه من رسوم الماجستير للطلاب الدوليين اللي بيدفعوا على حسابهم وبيبدؤوا أيلول 2027، بدون طلب منفصل.',
  'منحة كنت الدولية للماجستير الدراسي (Kent International Scholarship Postgraduate Taught) لدفعة أيلول 2027.

مين بقدر يقدّم؟
- طالب دولي (Overseas) بيدفع الرسوم بنفسه مباشرة للجامعة.
- قدّمت على ماجستير دراسي دوام كامل بحرم جامعة كنت.
- مستثنى: برامج ما قبل الماجستير، الدراسة عن بعد، الدبلومات، وبعض البرامج المزدوجة.

شو بتغطي؟
- 5,000 جنيه إسترليني خصم من الرسوم.
- بتنجمع مع منحة التميّز الدولية بكنت ومنح الرياضة والموسيقى.

كيف تقدّم؟
- ما في طلب: لما يصير قبولك "unconditional firm" قبل الموعد، الجامعة بتتواصل معك بعرض المنحة ولازم تقبله.

آخر موعد: 8 أيلول 2027، الساعة 5 مساءً بتوقيت بريطانيا.',
  'منح دراسية',
  'جامعة كنت',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-09-08',
  null,
  false, false, true,
  'https://www.kent.ac.uk/scholarships/search/FNADKINTSS01',
  'https://www.kent.ac.uk/scholarships/search/FNADKINTSS01',
  'University of Kent', 'https://www.kent.ac.uk/scholarships/search/FNADKINTSS01',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'kent-international-pgt-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'kent-international-pgt-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'kent-international-pgt-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة كنت الدولية للبكالوريوس أيلول 2027 (لحد 5,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'kent-international-ug-2027',
  'منحة جامعة كنت الدولية للبكالوريوس أيلول 2027 (لحد 5,000 جنيه)',
  true,
  'جامعة كنت بتخصم لحد 5,000 جنيه (3,000 أول سنة و2,000 ثاني سنة) من رسوم البكالوريوس للطلاب الدوليين اللي بيبدؤوا أيلول 2027.',
  'منحة كنت الدولية للبكالوريوس (Kent International Scholarship for Undergraduates) لدفعة أيلول 2027.

مين بقدر يقدّم؟
- طالب دولي (Overseas) بيدفع الرسوم بنفسه مباشرة للجامعة.
- بكالوريوس دوام كامل.
- مستثنى: الدراسة عن بعد، البرامج القصيرة، كلية Kent and Medway للطب، كلية الصيدلة، وبعض مسارات الشركاء.

شو بتغطي؟
- لحد 5,000 جنيه: 3,000 بالسنة الأولى و2,000 بالسنة الثانية (3,000 بس إذا البرنامج سنة وحدة).

كيف تقدّم؟
- ما في طلب: لما يصير قبولك "unconditional firm" قبل الموعد، الجامعة بتبعتلك عرض المنحة ولازم تقبله.

آخر موعد: 8 أيلول 2027، الساعة 5 مساءً بتوقيت بريطانيا.',
  'منح دراسية',
  'جامعة كنت',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-09-08',
  null,
  false, false, true,
  'https://www.kent.ac.uk/scholarships/search/FNADKISFUG01',
  'https://www.kent.ac.uk/scholarships/search/FNADKISFUG01',
  'University of Kent', 'https://www.kent.ac.uk/scholarships/search/FNADKISFUG01',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'kent-international-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'kent-international-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'kent-international-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الجدارة الدولية من جامعة ليستر للبكالوريوس 2027 (5,000 جنيه سنويًا) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'leicester-intl-ug-merit-2027',
  'منحة الجدارة الدولية من جامعة ليستر للبكالوريوس 2027 (5,000 جنيه سنويًا)',
  true,
  'جامعة ليستر البريطانية بتخصم 5,000 جنيه كل سنة من رسوم البكالوريوس للطلاب الدوليين اللي علاماتهم أعلى من شرط القبول بدرجتين، تلقائيًا.',
  'منحة الجدارة الدولية للبكالوريوس (International Undergraduate Merit Scholarship) بجامعة ليستر، للدفعات اللي بتبدأ بين كانون الثاني 2027 ونيسان 2028.

مين بقدر يقدّم؟
- طالب مصنّف دولي بالرسوم (طلاب تايلند إلهم منحة ثانية).
- علاماتك أعلى من شرط القبول بدرجتين (مثلًا إذا الشرط ABB لازم يكون عندك AAA أو ما يعادلها بشهادتك).
- بكالوريوس دوام كامل بالحرم الجامعي. مستثنى: الطب وLLB Maitrise وسنوات التأسيس.

شو بتغطي؟
- 5,000 جنيه إسترليني خصم من الرسوم كل سنة.

كيف تقدّم؟
- ما في طلب: بتندرس تلقائيًا وبيوصلك إشعار لما تسلّم نتائجك النهائية.

آخر موعد: ما في موعد منفصل، بتمشي مع مواعيد القبول.',
  'منح دراسية',
  'جامعة ليستر',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'بتنعطى تلقائيًا عند تسليم النتائج النهائية',
  true, false, true,
  'https://le.ac.uk/study/undergraduates/scholarships-bursaries-discounts/international-undergraduate-merit-scholarship',
  'https://le.ac.uk/study/undergraduates/scholarships-bursaries-discounts/international-undergraduate-merit-scholarship',
  'University of Leicester', 'https://le.ac.uk/study/undergraduates/scholarships-bursaries-discounts/international-undergraduate-merit-scholarship',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'leicester-intl-ug-merit-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'leicester-intl-ug-merit-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'leicester-intl-ug-merit-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التميّز العالمية من جامعة كوين ماري لندن للماجستير أيلول 2027 (8,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'qmul-global-excellence-pgt-2027',
  'منحة التميّز العالمية من جامعة كوين ماري لندن للماجستير أيلول 2027 (8,000 جنيه)',
  true,
  'جامعة كوين ماري بلندن بتخصم 8,000 جنيه من رسوم الماجستير للطلاب الدوليين الحاصلين على تقدير ممتاز، لدفعة أيلول 2027. المنح بتتوزع أول بأول لحد نيسان 2027.',
  'منحة التميّز العالمية للماجستير (Global Excellence Scholarship - Postgraduate Taught) بجامعة كوين ماري لندن لدفعة أيلول 2027.

مين بقدر يقدّم؟
- طالب مصنّف "Overseas" بالرسوم، من أي دولة.
- عندك (أو متوقع تاخذ) بكالوريوس بتقدير يعادل الدرجة الأولى البريطانية (First Class).
- معك قبول بماجستير دوام كامل مؤهل. مستثنى: MRes والدبلومات والدراسة عن بعد وبعض البرامج.
- ما معك منحة ثانية من الجامعة ولا منحة رسوم كاملة.

شو بتغطي؟
- 8,000 جنيه إسترليني خصم من الرسوم عند التسجيل.

كيف تقدّم؟
- قدّم على الماجستير وخذ قبول، وبعدها بيوصلك نموذج طلب المنحة بالإيميل (نفس النموذج بيدخلك كمان لمنحتي Global Talent وGlobal Merit).

آخر موعد: المنح بتتوزع أول بأول وعددها مفتوح لحد نيسان 2027، فقدّم بكير.',
  'منح دراسية',
  'جامعة كوين ماري لندن',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'بتتوزع أول بأول، وعددها مفتوح لحد نيسان 2027',
  false, false, true,
  'https://www.qmul.ac.uk/scholarships/items/global-excellence-scholarship--postgraduate-taught-september-2027.html',
  'https://www.qmul.ac.uk/scholarships/items/global-excellence-scholarship--postgraduate-taught-september-2027.html',
  'Queen Mary University of London', 'https://www.qmul.ac.uk/scholarships/items/global-excellence-scholarship--postgraduate-taught-september-2027.html',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'qmul-global-excellence-pgt-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'qmul-global-excellence-pgt-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'qmul-global-excellence-pgt-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح التميّز الدولية من جامعة ليدز للماجستير 2027 (3,000 لـ 16,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'leeds-masters-intl-excellence-2027',
  'منح التميّز الدولية من جامعة ليدز للماجستير 2027 (3,000 لـ 16,000 جنيه)',
  true,
  'جامعة ليدز البريطانية بتعطي خصم 3,000 أو 6,000 أو 16,000 جنيه من رسوم الماجستير للطلاب الدوليين اللي بيبدؤوا أيلول 2027. الجولة الأولى بتسكّر 28 شباط 2027.',
  'منح التميّز الدولية للماجستير (Masters International Excellence Scholarships 2027) بجامعة ليدز.

مين بقدر يقدّم؟
- طالب مصنّف دولي بالرسوم، بيدفع على حسابه أو ممول جزئيًا.
- معك قبول (مشروط أو نهائي) بماجستير دراسي دوام كامل بيبدأ أيلول 2027.
- معدلك (أو المتوقع) 2:1 أو ما يعادله (جيد جدًا تقريبًا)، وعندك خبرة عملية أو نشاطات.
- مستثنى: MBA والبرامج أونلاين.

شو بتغطي؟
- خصم من الرسوم بقيمة 3,000 أو 6,000 أو 16,000 جنيه إسترليني.

الأوراق المطلوبة
- رقم الطالب ورقم الطلب من ليدز، ونبذة 100 كلمة ليش بتقدّم وكيف المنحة بتخدم أهدافك.

كيف تقدّم؟
- عبّي النموذج أونلاين (ما بتقدر تحفظ وترجع، فجهّز كل شي قبل). طلب منفصل لكل برنامج.

آخر موعد: الجولة الأولى 28 شباط 2027 (النتائج 2 نيسان)، والجولة الثانية 16 أيار 2027.',
  'منح دراسية',
  'جامعة ليدز',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-02-28',
  null,
  false, false, true,
  'https://www.leeds.ac.uk/scholarship/12/masters-international-excellence-scholarships-2027',
  'https://www.leeds.ac.uk/scholarship/12/masters-international-excellence-scholarships-2027',
  'University of Leeds', 'https://www.leeds.ac.uk/scholarship/12/masters-international-excellence-scholarships-2027',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'leeds-masters-intl-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'leeds-masters-intl-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'leeds-masters-intl-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة ليدز الإقليمية للماجستير لطلاب مصر 2027 (6,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'leeds-masters-intl-regional-egypt-2027',
  'منحة ليدز الإقليمية للماجستير لطلاب مصر 2027 (6,000 جنيه)',
  true,
  'جامعة ليدز بتخصم 6,000 جنيه من رسوم الماجستير لحاملي الجواز المصري (ودول ثانية غير عربية) اللي بيبدؤوا أيلول 2027، تلقائيًا مع القبول.',
  'منح ليدز الإقليمية للماجستير (Masters International Regional Scholarships 2027). المنحة لدول محددة، ومصر هي الدولة العربية الوحيدة فيها.

مين بقدر يقدّم؟
- حامل جواز مصري (أو من الدول الثانية بالقائمة مثل الهند وتركيا وفيتنام).
- معك قبول بماجستير (بما فيه MRes) بيبدأ أيلول 2027.
- مستثنى: MBA والبرامج أونلاين وبرنامج LLB القانون لسنتين.

شو بتغطي؟
- 6,000 جنيه إسترليني خصم من الرسوم.

كيف تقدّم؟
- ما في طلب: إذا بتحقق الشروط بتاخذها تلقائيًا وبيوصلك إشعار بعد عرض القبول بفترة قصيرة.

آخر موعد: مستمرة، وما في موعد نهائي محدد.',
  'منح دراسية',
  'جامعة ليدز',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'مستمرة (بتنعطى تلقائيًا مع القبول)',
  true, false, true,
  'https://www.leeds.ac.uk/scholarship/14/masters-international-regional-scholarships-2027',
  'https://www.leeds.ac.uk/scholarship/14/masters-international-regional-scholarships-2027',
  'University of Leeds', 'https://www.leeds.ac.uk/scholarship/14/masters-international-regional-scholarships-2027',
  '2026-12-18 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'leeds-masters-intl-regional-egypt-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'leeds-masters-intl-regional-egypt-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat) n
where o.slug = 'leeds-masters-intl-regional-egypt-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);


-- ##### دفعة البحث اليومي 2026-12-17 #####

-- ===== منحة جامعة لينيوس للماجستير في السويد 2027 (خصم 50% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'linnaeus-university-scholarship-2027',
  'منحة جامعة لينيوس للماجستير في السويد 2027 (خصم 50% من الرسوم)',
  true,
  'جامعة لينيوس السويدية بتعطي منحة بتغطي 50% من الرسوم الدراسية لطلاب الماجستير من خارج أوروبا اللي بيبدؤوا خريف 2027. لازم تقدّم على البرنامج قبل 15 كانون الثاني 2027.',
  'منحة جامعة لينيوس (Linnaeus University Scholarship) لطلاب الماجستير اللي بيبدؤوا بخريف 2027.

مين بقدر يقدّم؟
- طالب من خارج الاتحاد الأوروبي وسويسرا ومطلوب منه يدفع رسوم دراسية.
- قدّمت على ماجستير بجامعة لينيوس عن طريق University Admissions لحد 15 كانون الثاني 2027، وحاطط البرنامج اختيارك الأول.
- دفعت رسوم طلب التقديم ورفعت كل الأوراق لحد 1 شباط 2027.
- معدلك B على الأقل أو ما يعادله، وبتحقق شروط القبول.

شو بتغطي؟
- 50% من الرسوم الدراسية.
- بتنعطى لفصل واحد بالأول وبتتمدد لباقي البرنامج إذا نتائجك الدراسية منيحة.
- ما بتغطي المعيشة ولا السكن ولا السفر.

كيف تقدّم؟
- طلب المنحة منفصل، والجامعة بتبعتلك التفاصيل بالإيميل لما تفتح الفترة (أوائل شباط 2027).
- الاختيار على أساس التفوق الأكاديمي ومستوى الإنجليزي.

آخر موعد: التقديم على البرنامج لحد 15 كانون الثاني 2027، وطلب المنحة بيسكّر بشباط 2027 والنتائج بنيسان.',
  'منح دراسية',
  'جامعة لينيوس',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-01-15',
  null,
  false, false, true,
  'https://lnu.se/en/education/study-at-linnaeus-university/scholarships/',
  'https://lnu.se/en/education/study-at-linnaeus-university/scholarships/',
  'Linnaeus University', 'https://lnu.se/en/education/study-at-linnaeus-university/scholarships/',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'linnaeus-university-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'linnaeus-university-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'linnaeus-university-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة أمستردام للتميّز (AMS) لماجستير العلوم بجامعة أمستردام 2027-2028 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'uva-amsterdam-merit-science-2027',
  'منحة أمستردام للتميّز (AMS) لماجستير العلوم بجامعة أمستردام 2027-2028',
  true,
  'جامعة أمستردام بتعطي منحة بقيمة 26,125 يورو لطالب متفوق من خارج أوروبا ببرامج ماجستير العلوم اللي بتبدأ أيلول 2027. آخر موعد 15 كانون الثاني 2027.',
  'منحة أمستردام للتميّز (Amsterdam Merit Scholarship) من كلية العلوم بجامعة أمستردام (UvA)، لماجستير بيبدأ أيلول 2027.

مين بقدر يقدّم؟
- مش مواطن من الاتحاد الأوروبي أو المنطقة الاقتصادية الأوروبية أو سويسرا.
- قدّمت طلب كامل لماجستير علوم (MSc) بجامعة أمستردام لأول مرة.
- من أفضل 10% بدفعتك (تقريبًا معدل 3.5 من 4 أو ما يعادله).
- خلّصت دراستك السابقة من مش أكثر من 3 سنين.
- ما معك منحة كاملة ثانية لنفس الفترة، ومعك مصاري تكفي باقي المصاريف.

شو بتغطي؟
- 26,125 يورو بتنصرف على دفعات شهرية.
- المنحة مش إعفاء من الرسوم، يعني لازم تدفع الرسوم كاملة (فيك تقسّطها).
- منحة وحدة بس متاحة، فالمنافسة قوية جدًا.
- السنة الثانية بتتجدد إذا نجحت بـ 40 ساعة معتمدة (ECTS) على الأقل بالسنة الأولى.

كيف تقدّم؟
- علّم على خانة المنحة بطلب الماجستير نفسه.
- رسالة دافع لحد 500 كلمة.

آخر موعد: 15 كانون الثاني 2027. الاختيار بآذار والنتائج بنيسان.',
  'منح دراسية',
  'جامعة أمستردام',
  'هولندا',
  'PARTIALLY_FUNDED',
  '2027-01-15',
  null,
  false, false, true,
  'https://www.uva.nl/en/education/fees-and-funding/masters-scholarships-and-loans/science',
  'https://www.uva.nl/en/education/fees-and-funding/masters-scholarships-and-loans/science',
  'University of Amsterdam', 'https://www.uva.nl/en/education/fees-and-funding/masters-scholarships-and-loans/science',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'uva-amsterdam-merit-science-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'uva-amsterdam-merit-science-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'uva-amsterdam-merit-science-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة إدنبرة العالمية للبكالوريوس في الرياضيات 2027 (5,000 جنيه سنويًا) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'edinburgh-global-ug-maths-2027',
  'منحة إدنبرة العالمية للبكالوريوس في الرياضيات 2027 (5,000 جنيه سنويًا)',
  true,
  'جامعة إدنبرة بتعطي منح بقيمة 5,000 جنيه بالسنة طول فترة الدراسة للطلاب الدوليين اللي بيدرسوا بكالوريوس بكلية الرياضيات. آخر موعد 31 آذار 2027.',
  'منح إدنبرة العالمية للبكالوريوس في الرياضيات (Edinburgh Global Undergraduate Mathematics Scholarships) لدخول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية (International/EU fee status).
- مقدّم على بكالوريوس بدوام كامل بكلية الرياضيات بجامعة إدنبرة (عن طريق UCAS).
- الطلاب اللي بيدرسوا رياضيات ضمن تخصص بكلية ثانية مش مشمولين.
- ما لازم يكون معك عرض قبول لتقدّم على المنحة.

شو بتغطي؟
- 5,000 جنيه إسترليني بالسنة كمساهمة بمصاريف المعيشة، على دفعات.
- بتستمر طول البرنامج إذا تقدّمك الدراسي مرضي.

كيف تقدّم؟
- قدّم على الجامعة عن طريق UCAS أولًا.
- بعدها عبّي طلب المنحة أونلاين بنظام EUCLID عن طريق MyEd. الوصول للنظام ممكن ياخد لحد 5 أيام عمل، فقدّم بكير.
- الاختيار تنافسي على أساس التفوق الأكاديمي.

آخر موعد: 31 آذار 2027 الساعة 23:59 بتوقيت بريطانيا، والنتائج لحد 23 نيسان 2027.',
  'منح دراسية',
  'جامعة إدنبرة',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-03-31',
  null,
  false, false, true,
  'https://registryservices.ed.ac.uk/student-funding/undergraduate/international/mathematics',
  'https://registryservices.ed.ac.uk/student-funding/undergraduate/international/mathematics',
  'University of Edinburgh', 'https://registryservices.ed.ac.uk/student-funding/undergraduate/international/mathematics',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'edinburgh-global-ug-maths-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'edinburgh-global-ug-maths-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'edinburgh-global-ug-maths-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة مالاردالين للماجستير في السويد 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'malardalen-university-scholarship-2027',
  'منحة جامعة مالاردالين للماجستير في السويد 2027',
  true,
  'جامعة مالاردالين (MDU) السويدية بتغطي جزء من الرسوم الدراسية لطلاب الماجستير من خارج أوروبا. آخر موعد لطلب المنحة والأوراق 1 شباط 2027.',
  'برنامج منح جامعة مالاردالين (Mälardalen University Scholarship Programme) لماجستير خريف 2027.

مين بقدر يقدّم؟
- طالب من خارج الاتحاد الأوروبي وسويسرا ومطلوب منه يدفع رسوم.
- حاطط ماجستير بجامعة مالاردالين اختيارك الأول على University Admissions.
- رفعت الأوراق ودفعت رسوم التقديم بالوقت.
- طلاب الدول الـ 12 اللي إلها تعاون تنموي طويل مع السويد مستثنين، وهدول بيقدّموا على منحة المعهد السويدي بدالها.

شو بتغطي؟
- جزء من الرسوم الدراسية، بشرط تمشي حسب الخطة الدراسية (22.5 ساعة معتمدة بالفصل على الأقل).
- ما بتغطي مصاريف المعيشة.

كيف تقدّم؟
- عبّي نموذج المنحة (PDF من موقع الجامعة) وارفعه مع باقي أوراقك على universityadmissions.se.

آخر موعد: 1 شباط 2027 للأوراق وطلب المنحة (والتقديم على البرنامج نفسه لحد 15 كانون الثاني 2027). النتائج بالإيميل بين 2 و6 نيسان.',
  'منح دراسية',
  'جامعة مالاردالين',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-02-01',
  null,
  false, false, true,
  'https://www.mdu.se/en/malardalen-university/education/international/application-and-admission/malardalen-university-scholarship-programme',
  'https://www.mdu.se/en/malardalen-university/education/international/application-and-admission/malardalen-university-scholarship-programme',
  'Mälardalen University', 'https://www.mdu.se/en/malardalen-university/education/international/application-and-admission/malardalen-university-scholarship-programme',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'malardalen-university-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'malardalen-university-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'malardalen-university-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة بوروس في السويد للماجستير 2027 (75% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'boras-tuition-scholarship-2027',
  'منحة جامعة بوروس في السويد للماجستير 2027 (75% من الرسوم)',
  true,
  'جامعة بوروس السويدية بتخصم حوالي 75% من الرسوم لطلاب 12 برنامج ماجستير (نسيج وأزياء ونظم معلومات وإعادة تدوير الموارد). طلب المنحة مفتوح من 1 كانون الأول 2026.',
  'منحة جامعة بوروس (University of Borås Scholarship) لماجستير خريف 2027.

مين بقدر يقدّم؟
- طالب مطلوب منه يدفع رسوم دراسية بالسويد.
- مقدّم على واحد من برامج الماجستير المحددة لخريف 2027، منها: إدارة النسيج، تسويق وإدارة الأزياء، هندسة النسيج، نظم المعلومات وإدارة الذكاء الاصطناعي، علم المعلومات، وبرامج إعادة تدوير الموارد (تكنولوجيا حيوية، طاقة مستدامة، بوليمرات، هندسة مدنية مستدامة).
- برامج البكالوريوس والبرامج الفنية وبرامج قبول الربيع مش مشمولة.

شو بتغطي؟
- حوالي 75% من الرسوم الدراسية كخصم مباشر (مش مصاري بإيدك).
- ما بتغطي المعيشة.

كيف بيصير الاختيار؟
- أول خطوة: معدلك من 10، ولازم تجيب 5 على الأقل.
- ثاني خطوة: الدافع، مشروع باللغة الإنجليزية، اهتمامك بالاستدامة، وإنجازات إضافية.

كيف تقدّم؟
- نموذج المنحة على صفحة المنح بموقع الجامعة، وانفتح 1 كانون الأول 2026.

آخر موعد: قدّم على البرنامج عن طريق University Admissions لحد 15 كانون الثاني 2027، وتأكد من موعد إغلاق طلب المنحة على صفحة الجامعة. النتائج بآذار 2027.',
  'منح دراسية',
  'جامعة بوروس',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-01-15',
  null,
  false, false, true,
  'https://hb.se/en/International-Student/Fees-and-scholarships/Scholarships',
  'https://hb.se/en/International-Student/Fees-and-scholarships/Scholarships',
  'University of Borås', 'https://hb.se/en/International-Student/Fees-and-scholarships/Scholarships',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'boras-tuition-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'boras-tuition-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'boras-tuition-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة المستشار من جامعة برمنغهام لطلاب الشرق الأوسط وشمال أفريقيا (ماجستير 2027) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'birmingham-mena-chancellors-pg-2027',
  'منحة المستشار من جامعة برمنغهام لطلاب الشرق الأوسط وشمال أفريقيا (ماجستير 2027)',
  true,
  'جامعة برمنغهام بتعطي 10,000 جنيه من رسوم سنة الماجستير الأولى للطلاب المقيمين بدول عربية محددة (منها مصر والأردن والسعودية والمغرب). آخر موعد 31 أيار 2027.',
  'منحة المستشار للدراسات العليا لطلاب الشرق الأوسط وشمال أفريقيا (Postgraduate Chancellor''s Scholarship for MENA) من جامعة برمنغهام، لماجستير بيبدأ أيلول 2027.

مين بقدر يقدّم؟
- مقيم بوحدة من هالدول (أي جنسية): الجزائر، البحرين، مصر، الأردن، الكويت، لبنان، المغرب، عُمان، قطر، السعودية، الإمارات (وإيران).
- معك عرض قبول مقبول لماجستير تدريسي بدوام كامل بحرم برمنغهام بأيلول 2027.
- برسوم دولية، وممول نفسك (ما معك منحة أو ابتعاث من بلدك أو أي جهة).
- برامج التعليم عن بعد وMPhil وMRes والدكتوراه والدبلومات مش مشمولة.

شو بتغطي؟
- 10,000 جنيه إسترليني من رسوم السنة الأولى.
- ما بتتأجل، لازم تبدأ أيلول 2027.

كيف تقدّم؟
- اقبل عرض الجامعة، وبعدين قدّم طلب المنحة عن طريق واحد من الوكلاء المحليين المعتمدين ببلدك (متل IDP أو Acceptix أو Bridge International).
- الاختيار على أساس التفوق الأكاديمي.

آخر موعد: 31 أيار 2027، والنتائج لحد 14 آب 2027.',
  'منح دراسية',
  'جامعة برمنغهام',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-05-31',
  null,
  false, false, true,
  'https://www.birmingham.ac.uk/study/scholarships-funding/middle-east-and-north-africa-postgraduate-chancellors-scholarships',
  'https://www.birmingham.ac.uk/study/scholarships-funding/middle-east-and-north-africa-postgraduate-chancellors-scholarships',
  'University of Birmingham', 'https://www.birmingham.ac.uk/study/scholarships-funding/middle-east-and-north-africa-postgraduate-chancellors-scholarships',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'birmingham-mena-chancellors-pg-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'birmingham-mena-chancellors-pg-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الجزائر' as nat union all select 'البحرين' union all select 'مصر' union all select 'الأردن' union all select 'الكويت' union all select 'لبنان' union all select 'المغرب' union all select 'عُمان' union all select 'قطر' union all select 'السعودية' union all select 'الإمارات') n
where o.slug = 'birmingham-mena-chancellors-pg-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح Inspiring Excellence من جامعة دورهام للماجستير 2027 (لحد 10,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'durham-inspiring-excellence-pg-2027',
  'منح Inspiring Excellence من جامعة دورهام للماجستير 2027 (لحد 10,000 جنيه)',
  true,
  'جامعة دورهام البريطانية بتعطي خصم 5,000 أو 10,000 جنيه من رسوم الماجستير للطلاب الدوليين الممولين ذاتيًا. الجولة الجاية بتسكّر 31 كانون الثاني 2027.',
  'منح دورهام Inspiring Excellence للدراسات العليا، لماجستير بيبدأ أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية (Overseas)، وممول نفسك من غير أي منحة ثانية.
- مقدّم على ماجستير تدريسي لسنة وحدة بدوام كامل وحضوري (MSc أو MA أو LLM أو MDS).
- MBA وMSW وPGCE مش مشمولين.
- ما لازم يكون معك عرض قبول وقت ما تقدّم على المنحة.

شو بتغطي؟
- خصم 5,000 أو 10,000 جنيه إسترليني من الرسوم (ما في بديل نقدي).
- ما بتنجمع مع منح ثانية.

كيف تقدّم؟
- قدّم على الماجستير عن طريق بوابة دورهام وخذ رقم الطلب (Applicant ID).
- عبّي نموذج منحة Inspiring Excellence قبل الموعد.
- إذا ما انختارت بجولة، بتنحسب تلقائيًا بالجولات اللي بعدها.

آخر موعد: الجولة الإضافية 31 كانون الثاني 2027، الجولة الثانية 15 آذار 2027، والأخيرة 1 أيار 2027 (الساعة 23:59 بتوقيت غرينتش).',
  'منح دراسية',
  'جامعة دورهام',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-01-31',
  null,
  false, false, true,
  'https://www.durham.ac.uk/study/scholarships/international/durham-inspiring-excellence-scholarships/postgraduate/',
  'https://www.durham.ac.uk/study/scholarships/international/durham-inspiring-excellence-scholarships/postgraduate/',
  'Durham University', 'https://www.durham.ac.uk/study/scholarships/international/durham-inspiring-excellence-scholarships/postgraduate/',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'durham-inspiring-excellence-pg-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'durham-inspiring-excellence-pg-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'durham-inspiring-excellence-pg-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة Serum Institute من جامعة وستمنستر لدراسة العلوم الصحية والحيوية 2027 (إعفاء كامل من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'westminster-serum-pathways-intl-2027',
  'منحة Serum Institute من جامعة وستمنستر لدراسة العلوم الصحية والحيوية 2027 (إعفاء كامل من الرسوم)',
  true,
  'جامعة وستمنستر بلندن بتعطي إعفاء كامل من الرسوم طول مدة الدراسة لطلاب دوليين بتخصصات العلوم الصحية وعلوم الحياة. آخر موعد 16 نيسان 2027.',
  'برنامج Serum Institute Pathways للطلاب الدوليين من جامعة وستمنستر (University of Westminster)، ضمن منح دخول أيلول 2027.

مين بقدر يقدّم؟
- طالب دولي (International) مقدّم على تخصص بمجال العلوم الصحية وعلوم الحياة بجامعة وستمنستر.
- الصفحة الرسمية ما بتحدد دول، يعني مفتوحة للطلاب الدوليين من كل الجنسيات.

شو بتغطي؟
- إعفاء كامل من الرسوم الدراسية لمدة الدراسة العادية، مع مزايا إضافية حسب شروط البرنامج.
- المعيشة والسكن على حسابك إلا إذا الشروط قالت غير هيك.

كيف تقدّم؟
- قدّم على التخصص بالجامعة، وبعدين ادخل على رابط البرنامج من صفحة المنح وعبّي طلب المنحة.
- لأي سؤال، تواصل مع فريق المنح بالجامعة.

آخر موعد: 16 نيسان 2027.',
  'منح دراسية',
  'جامعة وستمنستر',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-16',
  null,
  false, false, true,
  'https://www.westminster.ac.uk/study/fees-and-funding/scholarships/pathways-to-excellence-in-health-and-life-sciences-programme',
  'https://www.westminster.ac.uk/study/fees-and-funding/scholarships/pathways-to-excellence-in-health-and-life-sciences-programme',
  'University of Westminster', 'https://www.westminster.ac.uk/study/fees-and-funding/scholarships/pathways-to-excellence-in-health-and-life-sciences-programme',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'westminster-serum-pathways-intl-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'westminster-serum-pathways-intl-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'westminster-serum-pathways-intl-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة معهد بليكينغ للتكنولوجيا BTH للماجستير في السويد 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bth-scholarship-2027',
  'منحة معهد بليكينغ للتكنولوجيا BTH للماجستير في السويد 2027',
  true,
  'معهد بليكينغ للتكنولوجيا (BTH) بالسويد بيغطي جزء من الرسوم لطلاب الماجستير الحضوري من خارج أوروبا. لازم تقدّم على البرنامج قبل 15 كانون الثاني 2027 وتحطه اختيارك الأول.',
  'منحة BTH للطلاب الجدد (Blekinge Institute of Technology) لماجستير خريف 2027.

مين بقدر يقدّم؟
- مواطن من خارج الاتحاد الأوروبي، ومطلوب منك تدفع رسوم لبرنامج ماجستير حضوري بـ BTH.
- طلاب التعليم عن بعد والمعفيين من الرسوم مش مشمولين.

شو بتغطي؟
- جزء من الرسوم الدراسية بس، ما بتغطي المعيشة.

كيف تقدّم؟
- قدّم على universityadmissions.se لحد 15 كانون الثاني 2027 وحط BTH اختيارك الأول.
- بأوائل شباط بيوصلك إيميل فيه نموذج المنحة وموعده. الطلبات الناقصة أو المتأخرة ما بتنقبل.
- الاختيار على أساس التفوق الأكاديمي داخل كل برنامج، وما بيحسبوا الخبرة أو الوضع المادي.

آخر موعد: التقديم على البرنامج 15 كانون الثاني 2027، ونموذج المنحة حسب الموعد اللي بيوصلك بشباط. النتائج بعد نتائج القبول الأولى آخر آذار.',
  'منح دراسية',
  'معهد بليكينغ للتكنولوجيا',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-01-15',
  null,
  false, false, true,
  'https://www.bth.se/english/education/application-and-admission/scholarships',
  'https://www.bth.se/english/education/application-and-admission/scholarships',
  'Blekinge Institute of Technology', 'https://www.bth.se/english/education/application-and-admission/scholarships',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bth-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'bth-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'bth-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== جائزة التميّز الدولية من جامعة سري للبكالوريوس 2027 (5,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'surrey-international-excellence-ug-2027',
  'جائزة التميّز الدولية من جامعة سري للبكالوريوس 2027 (5,000 جنيه)',
  true,
  'جامعة سري البريطانية بتخصم 5,000 جنيه من رسوم السنة الأولى للطلاب الدوليين بالبكالوريوس اللي بيختاروها كخيار أول. آخر موعد 24 آب 2027.',
  'جائزة التميّز الدولية للبكالوريوس (International Excellence Award) من جامعة سري (University of Surrey)، لدخول أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية (Overseas)، وممول نفسك (مش مبتعث ولا معك منحة ثانية).
- معك عرض لبكالوريوس بدوام كامل من السنة الأولى.
- حاطط سري خيار ثابت (Firm) على UCAS.
- الدوام الجزئي والتعليم عن بعد والتمريض (إله منحة لحاله) مش مشمولين.

شو بتغطي؟
- خصم 5,000 جنيه إسترليني من رسوم السنة الأولى بس.
- ما بتتأجل.

كيف تقدّم؟
- قدّم على UCAS لحد 30 حزيران 2027 وحط سري خيارك الثابت.
- لما ياخد عرض، عبّي نموذج المنحة من صفحة الجائزة برقم الطالب أو رقم UCAS، وقبل ما ينصدر الـ CAS.
- الطلبات بتنراجع كل شهر والجوائز بتتوزع بالأسبقية، فقدّم بكير.

آخر موعد: 24 آب 2027.',
  'منح دراسية',
  'جامعة سري',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-08-24',
  null,
  false, false, true,
  'https://www.surrey.ac.uk/fees-and-funding/scholarships-and-bursaries/international-excellence-award-undergraduate',
  'https://www.surrey.ac.uk/fees-and-funding/scholarships-and-bursaries/international-excellence-award-undergraduate',
  'University of Surrey', 'https://www.surrey.ac.uk/fees-and-funding/scholarships-and-bursaries/international-excellence-award-undergraduate',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'surrey-international-excellence-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'surrey-international-excellence-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'surrey-international-excellence-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح Global Futures من جامعة مانشستر لطلاب السعودية والإمارات 2027 (12,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'manchester-global-futures-gulf-2027',
  'منح Global Futures من جامعة مانشستر لطلاب السعودية والإمارات 2027 (12,000 جنيه)',
  true,
  'جامعة مانشستر بتعطي طلاب السعودية والإمارات خصم 12,000 جنيه بالسنة من رسوم البكالوريوس (لحد 36,000) و12,000 جنيه للماجستير. آخر موعد للبكالوريوس 20 أيار 2027.',
  'منح Global Futures من جامعة مانشستر (University of Manchester) لدخول 2027، للطلاب المقيمين بالسعودية والإمارات.

مين بقدر يقدّم؟
- طالب ممول ذاتيًا ومقيم عادةً بالسعودية أو الإمارات، وعايش هناك أغلب آخر 3 سنين.
- ما درست قبل بجامعة بريطانية.

البكالوريوس:
- خصم 12,000 جنيه بالسنة لـ 3 سنين (لحد 36,000 جنيه)، والتجديد بشرط 60% بامتحانات كل سنة.
- الشهادات المقبولة: A-level، البكالوريا الفرنسية، IB، أو الثاني عشر الهندي.
- الطب وطب الأسنان والعمارة والسنة التأسيسية مش مشمولين.
- آخر موعد: 20 أيار 2027 (وهو نفس موعد اختيار مانشستر Firm على UCAS)، والنتائج لحد 22 حزيران.

الماجستير:
- خصم 12,000 جنيه من الرسوم الدولية لماجستير حضوري بدوام كامل بيبدأ أيلول 2027.
- MBA وMPhil وPGCE وبعض البرامج الطبية والبرامج عن بعد مش مشمولة.
- آخر موعد: 6 حزيران 2027 للعرض وطلب المنحة أونلاين، والنتائج لحد 2 تموز.

كيف تقدّم؟
- قدّم على الجامعة، وبعدين عبّي نموذج المنحة الأونلاين من صفحة المنح الخاصة بالإمارات/السعودية.',
  'منح دراسية',
  'جامعة مانشستر',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-05-20',
  null,
  false, false, true,
  'https://www.manchester.ac.uk/study/international/country-specific-information/united-arab-emirates/scholarships/',
  'https://www.manchester.ac.uk/study/international/country-specific-information/united-arab-emirates/scholarships/',
  'University of Manchester', 'https://www.manchester.ac.uk/study/international/country-specific-information/united-arab-emirates/scholarships/',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'manchester-global-futures-gulf-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'manchester-global-futures-gulf-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'السعودية' as nat union all select 'الإمارات') n
where o.slug = 'manchester-global-futures-gulf-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الجدارة العالمية من جامعة فيدريشن الأسترالية 2027 (خصم 25%) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'federation-global-merit-2027',
  'منحة الجدارة العالمية من جامعة فيدريشن الأسترالية 2027 (خصم 25%)',
  true,
  'جامعة فيدريشن في أستراليا بتخصم 25% من الرسوم طول فترة الدراسة للطلاب الدوليين بمعدل 75% فما فوق، تلقائيًا ومن غير طلب منفصل. متاحة لدخول 2027.',
  'منحة الجدارة العالمية 2027 (Global Merit Scholarship) من جامعة فيدريشن أستراليا (Federation University Australia).

مين بقدر يقدّم؟
- طالب دولي (مش تبادل ولا أونلاين) بيبدأ بكالوريوس أو ماجستير تدريسي بالجامعة سنة 2027.
- معدلك بالدراسة السابقة 75% أو ما يعادله على الأقل.
- مؤهل تاخد فيزا دراسة بأستراليا.

شو بتغطي؟
- خصم 25% من الرسوم السنوية طول مدة البرنامج.

كيف تقدّم؟
- ما في طلب منفصل: قسم القبول الدولي بيقيّمك تلقائيًا لما ياخد عرض الدراسة.

آخر موعد: المنحة متاحة لعروض 2027 لحد 7 تشرين الثاني 2027 حسب صفحة الجامعة، بس الأفضل تقدّم بكير حسب مواعيد بداية الفصول.',
  'منح دراسية',
  'جامعة فيدريشن أستراليا',
  'أستراليا',
  'PARTIALLY_FUNDED',
  '2027-11-07',
  null,
  false, false, true,
  'https://www.federation.edu.au/study/scholarships/details/international/2027-global-merit-scholarship/',
  'https://www.federation.edu.au/study/scholarships/details/international/2027-global-merit-scholarship/',
  'Federation University Australia', 'https://www.federation.edu.au/study/scholarships/details/international/2027-global-merit-scholarship/',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'federation-global-merit-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'federation-global-merit-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'federation-global-merit-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== المنح والدعم المالي بجامعة نيويورك أبوظبي للبكالوريوس خريف 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'nyuad-financial-aid-2027',
  'المنح والدعم المالي بجامعة نيويورك أبوظبي للبكالوريوس خريف 2027',
  true,
  'جامعة نيويورك أبوظبي (NYUAD) بتقبل طلبات الدعم المالي من كل الجنسيات، والمنح حسب الحاجة المادية. آخر موعد للقبول العادي 5 كانون الثاني 2027 وللدعم المالي 1 شباط.',
  'المنح والدعم المالي بجامعة نيويورك أبوظبي (NYU Abu Dhabi) لطلاب البكالوريوس.

مين بقدر يقدّم؟
- أي طالب ثانوي من أي جنسية بيقدّم على البكالوريوس. الجامعة بتقول إنها بتستقبل طلبات الدعم المالي من كل الطلاب بغض النظر عن الجنسية.
- الطلاب الإماراتيين بياخدوا منحة الشيخ محمد بن زايد تلقائيًا إذا انقبلوا.

شو بتغطي؟
- كل منح الجامعة لغير الإماراتيين مبنية على الحاجة المادية، وقيمتها بتختلف حسب وضع عيلتك، وبتنحسب على كامل تكلفة الدراسة.

كيف تقدّم؟
- قدّم على الجامعة بالقبول العادي (Regular Decision).
- عبّي نموذج CSS Profile للدعم المالي (للأب والأم). الجامعة نوّهت إن النموذج متوقف مؤقتًا بسبب مشكلة أمنية عند College Board، فتابع صفحة الدعم المالي للتحديثات.

آخر موعد: طلب القبول العادي 5 كانون الثاني 2027 (23:59 بتوقيت نيويورك)، وطلب الدعم المالي 1 شباط 2027، والنتائج 1 نيسان.',
  'منح دراسية',
  'جامعة نيويورك أبوظبي',
  'الإمارات',
  'PARTIALLY_FUNDED',
  '2027-01-05',
  null,
  false, true, true,
  'https://nyuad.nyu.edu/en/admissions/undergraduate/financial-support.html',
  'https://nyuad.nyu.edu/en/apply/undergraduate/apply/key-dates-and-deadlines.html',
  'NYU Abu Dhabi', 'https://nyuad.nyu.edu/en/admissions/undergraduate/financial-support.html',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'nyuad-financial-aid-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'nyuad-financial-aid-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'nyuad-financial-aid-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== برنامج الطلاب الصيفي في سيرن (CERN) 2027 لطلاب البكالوريوس والماجستير =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'cern-summer-student-2027',
  'برنامج الطلاب الصيفي في سيرن (CERN) 2027 لطلاب البكالوريوس والماجستير',
  true,
  'مختبر سيرن بسويسرا بيستقبل طلاب بكالوريوس وماجستير فيزياء وحوسبة وهندسة ورياضيات من كل الجنسيات لشهرين صيف 2027، بمخصص 94 فرنك يوميًا وتذاكر سفر. آخر موعد 21 كانون الثاني 2027.',
  'برنامج الطلاب الصيفي في المنظمة الأوروبية للأبحاث النووية سيرن (CERN Summer Student Programme 2027)، للدول الأعضاء وغير الأعضاء.

مين بقدر يقدّم؟
- طالب بكالوريوس أو ماجستير (مش دكتوراه) بالفيزياء أو الحوسبة أو الهندسة أو الرياضيات.
- مخلّص 6 فصول (3 سنين) دراسة بدوام كامل على الأقل وقت بداية البرنامج، وبتضل طالب طول فترة الإقامة.
- إنجليزي منيح.
- ما اشتغلت بسيرن أكثر من 3 شهور قبل، وما شاركت بالبرنامج قبل.
- سيرن بتقول إن كل الجنسيات مرحّب فيها.

شو بتغطي؟
- مخصص 94 فرنك سويسري صافي باليوم (التأمين الصحي مخصوم منه).
- سيرن بتغطي السفر لجنيف حسب وضعك.
- المدة شهرين بالموقع، والبداية المثالية 14 حزيران 2027.

كيف تقدّم؟
- عن طريق موقع وظائف سيرن (حوالي 15 دقيقة).
- الأوراق: سيرة ذاتية (إنجليزي أو فرنسي)، رسالة توصية أكاديمية، إثبات تسجيل، وكشف علامات رسمي.

آخر موعد: 21 كانون الثاني 2027 الساعة 23:59 بتوقيت جنيف.',
  'زمالات',
  'المنظمة الأوروبية للأبحاث النووية (سيرن)',
  'سويسرا',
  'FULLY_FUNDED',
  '2027-01-21',
  null,
  false, true, true,
  'https://careers.cern/jobs/cern-summer-student-programme-2026-member-and-non-member-state/',
  'https://careers.cern/jobs/cern-summer-student-programme-2026-member-and-non-member-state/',
  'CERN', 'https://careers.cern/jobs/cern-summer-student-programme-2026-member-and-non-member-state/',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'cern-summer-student-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'cern-summer-student-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'cern-summer-student-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة يافله (Gävle) في السويد 2027 (خصم 75% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'gavle-scholarship-2027',
  'منحة جامعة يافله (Gävle) في السويد 2027 (خصم 75% من الرسوم)',
  true,
  'جامعة يافله السويدية بتخصم 75% من الرسوم للطلاب الدوليين المتفوقين ببرامج ماجستير محددة وبكالوريوس الخدمة الاجتماعية الدولية. دعوة المنحة بتنطلق 15 كانون الثاني 2027.',
  'منحة جامعة يافله (University of Gävle) للطلاب الدوليين اللي بيبدؤوا خريف 2027.

مين بقدر يقدّم؟
- طالب دولي متفوق ومطلوب منه يدفع رسوم.
- مقدّم على واحد من البرامج المؤهلة لخريف 2027:
  - ماجستير سنة: إدارة الأعمال (محاسبة)، الأعمال الدولية المستدامة، أنظمة الطاقة، إدارة سلاسل التوريد.
  - ماجستير سنتين: علوم المعلومات الجغرافية، تحليلات سلاسل التوريد.
  - بكالوريوس 3 سنين: الخدمة الاجتماعية الدولية.

شو بتغطي؟
- خصم 75% من الرسوم الدراسية.
- ما بتغطي المعيشة.

كيف تقدّم؟
- قدّم على البرنامج عن طريق University Admissions بالموعد الوطني (15 كانون الثاني 2027).
- دعوة المنحة بتنطلق 15 كانون الثاني 2027 على صفحة Scholarship for International Students بموقع الجامعة، وفيها تفاصيل الطلب وموعده.

آخر موعد: التقديم على البرنامج 15 كانون الثاني 2027، وتابع صفحة الجامعة لموعد إغلاق طلب المنحة.',
  'منح دراسية',
  'جامعة يافله',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-01-15',
  null,
  false, false, true,
  'https://www.hig.se/engelska/university-of-gavle/study/tuition-fees/scholarships',
  'https://www.hig.se/engelska/university-of-gavle/study/tuition-fees/scholarships',
  'University of Gävle', 'https://www.hig.se/engelska/university-of-gavle/study/tuition-fees/scholarships',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'gavle-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'gavle-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'gavle-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة سودرتورن في ستوكهولم للماجستير 2027-2028 (إعفاء 90% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'sodertorn-tuition-waiver-2027',
  'منحة جامعة سودرتورن في ستوكهولم للماجستير 2027-2028 (إعفاء 90% من الرسوم)',
  true,
  'جامعة سودرتورن السويدية بتعفي طلاب الماجستير من خارج أوروبا من 90% من الرسوم الدراسية. آخر موعد 1 شباط 2027.',
  'منحة الإعفاء من الرسوم (Tuition Fee Waiver) بجامعة سودرتورن (Södertörn University) بستوكهولم، للسنة الدراسية 2027/2028.

مين بقدر يقدّم؟
- طالب من خارج الاتحاد الأوروبي وسويسرا ومطلوب منه يدفع رسوم.
- مقدّم على ماجستير (سنة أو سنتين) بسودرتورن كاختيار أول عن طريق University Admissions.
- مش معك شهادة سويدية ومش مسجل حاليًا بجامعة سويدية.
- دوام كامل وحضوري.

شو بتغطي؟
- 90% من الرسوم الدراسية، وإنت بتدفع الـ 10% الباقية ومصاريف معيشتك.

كيف تقدّم؟
- قدّم على الماجستير أولًا.
- عبّي نموذج Tuition Fee Waiver Application Form 2027 وارفعه على University Admissions مع: صورة الجواز، رسالة دافع، ورسالة توصية من أستاذ أو مرشد أكاديمي.
- الطلبات الناقصة أو المتأخرة ما بتنراجع.

آخر موعد: التقديم مفتوح من 9 تشرين الثاني 2026 لحد 1 شباط 2027. النتائج بنيسان.',
  'منح دراسية',
  'جامعة سودرتورن',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-02-01',
  null,
  false, false, true,
  'https://www.sh.se/english/sodertorn-university/student/prospective-students/living-costs-and-scholarships',
  'https://www.sh.se/english/sodertorn-university/student/prospective-students/living-costs-and-scholarships',
  'Södertörn University', 'https://www.sh.se/english/sodertorn-university/student/prospective-students/living-costs-and-scholarships',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'sodertorn-tuition-waiver-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'sodertorn-tuition-waiver-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'sodertorn-tuition-waiver-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة Uddeholms من جامعة كارلستاد في السويد 2027 (خصم 100,000 كرونة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'karlstad-uddeholms-scholarship-2027',
  'منحة Uddeholms من جامعة كارلستاد في السويد 2027 (خصم 100,000 كرونة)',
  true,
  'جامعة كارلستاد السويدية بتخصم 100,000 كرونة من رسوم 10 برامج بالحوسبة والأمن السيبراني والهندسة والفيزياء والأحياء لخريف 2027. التقديم على المنحة من 1 لـ 15 آذار 2027.',
  'منحة Uddeholms للبرامج الدولية بجامعة كارلستاد (Karlstad University) لخريف 2027.

مين بقدر يقدّم؟
- مواطن من خارج الاتحاد الأوروبي وسويسرا.
- مقدّم على برنامج مؤهل بيبدأ خريف 2027 ودافع رسوم التقديم، والبرامج: بكالوريوس علوم الحاسوب (ذكاء اصطناعي)، ماجستير علوم الحاسوب، ماجستير الهندسة الميكانيكية المعتمدة على البيانات، ماجستير نظم المعلومات، ماجستير الأمن السيبراني، ماجستير أنظمة الاتصالات الذكية، ماجستير أنظمة البرمجيات الذكية، ماجستير الفيزياء (مواد نانوية أو فيزياء نظرية)، وماجستير الأحياء (البيئة وحماية الطبيعة).
- مش مستثنى (متل الإقامة بالسويد أكثر من سنتين، أو شهادة ماجستير سويدية، أو منحة سويدية ثانية).

شو بتغطي؟
- خصم ثابت 100,000 كرونة سويدية من الرسوم، موزع على فصول البرنامج.
- ما بتغطي المعيشة.

كيف تقدّم؟
- قدّم على البرنامج عن طريق universityadmissions.se وادفع رسوم التقديم.
- نموذج المنحة بينزل على صفحة المنحة 1 آذار 2027. الأوراق: كشف علامات، سيرة ذاتية (3 صفحات بالكثير)، رسالة دافع (500 كلمة بالكثير)، وصورة الجواز. رسالتين توصية اختياري.

آخر موعد: 15 آذار 2027 (التقديم من 1 لـ 15 آذار). النتائج آخر نيسان.',
  'منح دراسية',
  'جامعة كارلستاد',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-03-15',
  null,
  false, false, true,
  'https://www.kau.se/en/uddeholms-international-programme-scholarship',
  'https://www.kau.se/en/uddeholms-international-programme-scholarship',
  'Karlstad University', 'https://www.kau.se/en/uddeholms-international-programme-scholarship',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'karlstad-uddeholms-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'karlstad-uddeholms-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'karlstad-uddeholms-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة شوفده للماجستير في السويد 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'skovde-masters-scholarship-2027',
  'منحة جامعة شوفده للماجستير في السويد 2027',
  true,
  'جامعة شوفده السويدية بتعطي إعفاء جزئي من الرسوم (50%) لطلاب الماجستير من خارج أوروبا. آخر موعد لطلب المنحة 15 شباط 2027.',
  'منح الماجستير بجامعة شوفده (University of Skövde Master''s Scholarships) لخريف 2027.

مين بقدر يقدّم؟
- طالب من خارج الاتحاد الأوروبي ومطلوب منه يدفع رسوم.
- مقدّم على ماجستير بجامعة شوفده عن طريق universityadmissions.se.

شو بتغطي؟
- إعفاء جزئي من الرسوم (50% حسب صفحة المنح بالجامعة)، وإنت بتدفع الباقي وكل مصاريف المعيشة.
- ممولة من مجلس التعليم العالي السويدي.

كيف تقدّم؟
- عبّي نموذج المنحة على موقع الجامعة: اسمك وتاريخ ميلادك متل ما هم على University Admissions، جنسيتك، إيميلك، ورقم طلبك المكوّن من 8 أرقام.
- اختار البرنامج، وحط رابط فيديو تعريفي ونص دافع قصير.
- رقم طلب غلط يعني الطلب ما بينعالج، فدقّق.

آخر موعد: 15 شباط 2027 (والتقديم على البرنامج لحد 15 كانون الثاني 2027). النتائج 2 نيسان 2027.',
  'منح دراسية',
  'جامعة شوفده',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-02-15',
  null,
  false, false, true,
  'https://www.his.se/en/education/admission/bachelor-master-programme-students/scholarships/masters-scholarships/application-masters-scholarships/',
  'https://www.his.se/en/education/admission/bachelor-master-programme-students/scholarships/masters-scholarships/application-masters-scholarships/',
  'University of Skövde', 'https://www.his.se/en/education/admission/bachelor-master-programme-students/scholarships/masters-scholarships/application-masters-scholarships/',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'skovde-masters-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'skovde-masters-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'skovde-masters-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة كريستيانستاد في السويد 2027 (50% لـ 100% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'kristianstad-university-scholarship-2027',
  'منحة جامعة كريستيانستاد في السويد 2027 (50% لـ 100% من الرسوم)',
  true,
  'جامعة كريستيانستاد السويدية بتغطي من 50% لـ 100% من الرسوم لطلاب الماجستير من خارج أوروبا على أساس التفوق. لازم تدفع رسوم التقديم وترفع أوراقك قبل 1 شباط 2027.',
  'منحة جامعة كريستيانستاد (Kristianstad University Scholarship) لخريف 2027.

مين بقدر يقدّم؟
- طالب من خارج الاتحاد الأوروبي وسويسرا ومطلوب منه يدفع رسوم.
- مقدّم على برنامج بالجامعة عن طريق Universityadmissions.se ودافع رسوم التقديم. من غير الرسوم ما بتنحسب.
- لطلاب البكالوريوس: المنحة بس بعد ما تخلّص فصلين بالجامعة.
- الأولوية لبرامج الماجستير الحضورية بالإنجليزي، وللمقدّمين بكير بالوقت، وللمعدلات العالية.

شو بتغطي؟
- عادةً من 50% لـ 100% من الرسوم الدراسية، كخصم من الرسوم.
- ما بتغطي المعيشة ولا مصاريف العيلة.

كيف تقدّم؟
- ما في تقديم من الموقع: بعد موعد دفع الرسوم (1 شباط 2027)، المؤهلين بيوصلهم إيميل فيه رابط نموذج المنحة لفترة محدودة. تأكد من إيميلك على University Admissions وشوف مجلد السبام.
- الاختيار على أساس التفوق، مش الحاجة المادية.

آخر موعد: رفع الأوراق ودفع رسوم التقديم لحد 1 شباط 2027 (والتقديم على البرنامج لحد 15 كانون الثاني)، وبعدها نموذج المنحة بالإيميل.',
  'منح دراسية',
  'جامعة كريستيانستاد',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-02-01',
  null,
  false, false, true,
  'https://www.hkr.se/en/study-at-hkr/non-exchange-student/scholarship/',
  'https://www.hkr.se/en/study-at-hkr/non-exchange-student/scholarship/',
  'Kristianstad University', 'https://www.hkr.se/en/study-at-hkr/non-exchange-student/scholarship/',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'kristianstad-university-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'kristianstad-university-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'kristianstad-university-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== جائزة التميّز الدولية للبكالوريوس من جامعة وستمنستر 2027 (3,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'westminster-iea-ug-2027',
  'جائزة التميّز الدولية للبكالوريوس من جامعة وستمنستر 2027 (3,000 جنيه)',
  true,
  'جامعة وستمنستر بلندن بتعطي 3,000 جنيه للطلاب الدوليين المتفوقين اللي بيبدؤوا بكالوريوس أيلول 2027. آخر موعد 7 حزيران 2027.',
  'جائزة التميّز الدولية للبكالوريوس (International Undergraduate Excellence Award) من جامعة وستمنستر (University of Westminster)، لدخول أيلول 2027.

مين بقدر يقدّم؟
- طالب دولي (International) بيبدأ بكالوريوس بأيلول 2027.
- عندك تفوق أكاديمي وشغف واضح بتخصصك.
- الصفحة الرسمية ما بتحدد دول، يعني مفتوحة لكل الجنسيات.

شو بتغطي؟
- 3,000 جنيه إسترليني.

كيف تقدّم؟
- قدّم على البكالوريوس بالجامعة، وبعدين ادخل على رابط الجائزة من صفحة المنح وعبّي الطلب.
- لأي سؤال، تواصل مع فريق المنح بالجامعة.

آخر موعد: الإثنين 7 حزيران 2027 الساعة 5 مساءً بتوقيت بريطانيا.',
  'منح دراسية',
  'جامعة وستمنستر',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-06-07',
  null,
  false, false, true,
  'https://www.westminster.ac.uk/study/fees-and-funding/scholarships',
  'https://www.westminster.ac.uk/study/fees-and-funding/scholarships',
  'University of Westminster', 'https://www.westminster.ac.uk/study/fees-and-funding/scholarships',
  '2026-12-17 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'westminster-iea-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'westminster-iea-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'westminster-iea-ug-2027'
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

-- ===== منحة التميّز من جامعة لافبرا للبكالوريوس الدولي 2027 (لحد 9,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'loughborough-ug-excellence-2027',
  'منحة التميّز من جامعة لافبرا للبكالوريوس الدولي 2027 (لحد 9,000 جنيه)',
  true,
  'جامعة لافبرا البريطانية بتعطي طلاب البكالوريوس الدوليين الممولين ذاتيًا خصم لحد 3,000 جنيه بالسنة (لحد 9,000 على مدة الدراسة). تلقائية مع عرض القبول لدخول أيلول 2027.',
  'منحة التميّز (Excellence Scholarship) من جامعة لافبرا (Loughborough University) في بريطانيا، لطلاب البكالوريوس الدوليين اللي بيبدأوا أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية وممول نفسه (ما معك منحة ثانية من الجامعة أو كفالة خارجية).
- معك عرض قبول من لافبرا ومختارها خيار أول (Firm) على UCAS، أو قابل عرض عن طريق مركز OnCampus Loughborough.
- علاماتك عادة AAA بالـ A Level أو ما يعادلها (وA*AA لبعض تخصصات الهندسة والعلوم والرياضة)، من أول محاولة بدون إعادة.

شو بتغطي؟
- خصم لحد 3,000 جنيه إسترليني بالسنة من الرسوم، يعني لحد 9,000 على شهادة مدتها 3 سنين.
- ما بتنطبق على سنة التدريب العملي أو سنة الدراسة بالخارج أو سنة معادة.

كيف تقدّم؟
- ما في طلب منفصل: بتنعتبر تلقائيًا من طلبك على UCAS أو OnCampus، والجامعة بتبلّغك بعد عرض القبول بفترة قصيرة.
- المنحة ما بتتأجل إذا أجلت دخولك.

آخر موعد: ما في موعد خاص بالمنحة، بتنحسب مع طلب القبول لدخول أيلول 2027.',
  'منح دراسية',
  'جامعة لافبرا',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول أيلول 2027)',
  true, false, true,
  'https://lboro.ac.uk/study/undergraduate/fees-funding/scholarships/excellence-scholarships/',
  'https://lboro.ac.uk/study/undergraduate/fees-funding/scholarships/excellence-scholarships/',
  'Loughborough University', 'https://lboro.ac.uk/study/undergraduate/fees-funding/scholarships/excellence-scholarships/',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'loughborough-ug-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'loughborough-ug-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'loughborough-ug-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة المواهب العالمية من كوين ماري لندن للبكالوريوس 2027 (لحد 20,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'qmul-global-talent-ug-2027',
  'منحة المواهب العالمية من جامعة كوين ماري لندن للبكالوريوس 2027 (لحد 20,000 جنيه)',
  true,
  'جامعة كوين ماري في لندن بتعطي طلاب البكالوريوس الدوليين اللي بيتجاوزوا شروط القبول 5,000 جنيه بالسنة (لحد 20,000). عدد غير محدود وتلقائية بدون طلب.',
  'منحة المواهب العالمية (Global Talent Scholarship) من جامعة كوين ماري لندن (Queen Mary University of London) للبكالوريوس، دخول أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية (Overseas) طول مدة الدراسة، من أي دولة.
- معك عرض قبول لبرنامج بكالوريوس مؤهل لأيلول 2027، ودرجاتك أعلى من العرض العادي حسب جدول الجامعة (A Level أو IB أو ما يعادلها).
- دوام كامل، وما معك منحة أو خصم ثاني من الجامعة.
- الطب وطب الأسنان والتلمذة المهنية مش مشمولين.

شو بتغطي؟
- 5,000 جنيه إسترليني بالسنة من الرسوم، يعني لحد 20,000 على شهادة 4 سنين.
- لازم تحافظ على معدل 65% أو أكثر عشان تتجدد كل سنة.
- عدد المنح غير محدود.

كيف تقدّم؟
- ما في طلب ولا تسجيل: مكتب القبول بيعطيها تلقائيًا مع عرض القبول وبتظهر ببوابة المتقدّم.
- جهّز كشف علاماتك، والجامعة عندها ملف معادلات للشهادات غير البريطانية.

آخر موعد: ما في موعد للمنحة، بتنحسب مع طلب القبول لدخول أيلول 2027.',
  'منح دراسية',
  'جامعة كوين ماري لندن',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول أيلول 2027)',
  true, false, true,
  'https://www.qmul.ac.uk/scholarships/items/global-talent-scholarship---undergraduate-september-2027.html',
  'https://www.qmul.ac.uk/scholarships/items/global-talent-scholarship---undergraduate-september-2027.html',
  'Queen Mary University of London', 'https://www.qmul.ac.uk/scholarships/items/global-talent-scholarship---undergraduate-september-2027.html',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'qmul-global-talent-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'qmul-global-talent-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'qmul-global-talent-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة المواهب العالمية من كوين ماري لندن للماجستير 2027 (6,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'qmul-global-talent-pgt-2027',
  'منحة المواهب العالمية من جامعة كوين ماري لندن للماجستير 2027 (6,000 جنيه)',
  true,
  'خصم 6,000 جنيه من رسوم الماجستير بجامعة كوين ماري في لندن للطلاب الدوليين، بتتوزع أول بأول لحد نيسان 2027 لدخول أيلول 2027.',
  'منحة المواهب العالمية (Global Talent Scholarship) للماجستير من جامعة كوين ماري لندن (Queen Mary University of London)، دخول أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية (Overseas)، من أي دولة.
- معك بكالوريوس بتقدير جيد جدًا (2:1 بريطاني) أو ما يعادله.
- مقبول ببرنامج ماجستير بدوام كامل. الـ MRes والدبلوم والتعليم عن بعد وبعض برامج الـ MSc الطبية مش مشمولة.
- ما معك منحة ثانية من الجامعة أو منحة بتغطي كامل الرسوم.

شو بتغطي؟
- 6,000 جنيه إسترليني بتنخصم من الرسوم عند التسجيل.

كيف تقدّم؟
- قدّم على الماجستير وخذ عرض قبول، والجامعة بتبعتلك نموذج المنحة بالإيميل لما يفتح التقديم (نفس النموذج بيغطي منح Global Merit وGlobal Excellence).
- المنحة بتتأكد لما يصير قبولك نهائي (Unconditional Firm) وتسجّل.

آخر موعد: المنح بتتوزع أول بأول (Rolling) لحد نيسان 2027 أو لما تخلص، فقدّم بكير.',
  'منح دراسية',
  'جامعة كوين ماري لندن',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'أول بأول لحد نيسان 2027 تقريبًا',
  false, false, true,
  'https://www.qmul.ac.uk/scholarships/items/global-talent-scholarship--postgraduate-taught-september-2027.html',
  'https://www.qmul.ac.uk/scholarships/items/global-talent-scholarship--postgraduate-taught-september-2027.html',
  'Queen Mary University of London', 'https://www.qmul.ac.uk/scholarships/items/global-talent-scholarship--postgraduate-taught-september-2027.html',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'qmul-global-talent-pgt-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'qmul-global-talent-pgt-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'qmul-global-talent-pgt-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التميّز العالمي من جامعة داندي للبكالوريوس 2027 (3,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'dundee-global-excellence-ug-2027',
  'منحة التميّز العالمي من جامعة داندي للبكالوريوس 2027 (3,000 جنيه)',
  true,
  'جامعة داندي في اسكتلندا بتعطي طلاب البكالوريوس الدوليين اللي معهم AAB أو ما يعادلها خصم 3,000 جنيه. تلقائية بدون طلب لدخول أيلول 2027.',
  'منحة التميّز العالمي (Global Excellence Scholarship) للبكالوريوس من جامعة داندي (University of Dundee) في اسكتلندا، دخول أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية (مكتوبة بعرض القبول)، والجامعة بتشمل دول الشرق الأوسط وأفريقيا وغيرها.
- معك عرض لبرنامج بكالوريوس بدوام كامل بالحرم الجامعي (ما عدا الطب وطب الأسنان)، ورسومه 19,450 جنيه أو أكثر.
- علاماتك AAB بالـ A Level أو ما يعادلها. المنحة ما بتنعطى على العلامات المتوقعة.

شو بتغطي؟
- 3,000 جنيه إسترليني خصم من الرسوم.

كيف تقدّم؟
- ما في طلب منفصل: فريق القبول بيراجع مؤهلاتك النهائية وبيأكد المنحة.
- جهّز شهادتك النهائية وكشف العلامات.

آخر موعد: 14 تشرين الأول 2027 (آخر موعد للمنحة حسب صفحة الجامعة)، والدراسة بتبدأ 11 أيلول 2027.',
  'منح دراسية',
  'جامعة داندي',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-10-14',
  null,
  false, false, true,
  'https://www.dundee.ac.uk/scholarships/global-excellence-scholarship-undergraduate-september-2027',
  'https://www.dundee.ac.uk/scholarships/global-excellence-scholarship-undergraduate-september-2027',
  'University of Dundee', 'https://www.dundee.ac.uk/scholarships/global-excellence-scholarship-undergraduate-september-2027',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'dundee-global-excellence-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'dundee-global-excellence-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'dundee-global-excellence-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الجدارة من جامعة إيست أنجليا للبكالوريوس الدولي 2027 (لحد 10,000 جنيه بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'uea-international-ug-merit-2027',
  'منحة الجدارة من جامعة إيست أنجليا للبكالوريوس الدولي 2027 (لحد 10,000 جنيه بالسنة)',
  true,
  'جامعة إيست أنجليا (UEA) بتعطي طلاب البكالوريوس الدوليين خصم سنوي بين 5,000 و10,000 جنيه حسب التخصص. تلقائية مع عرض القبول لدخول أيلول 2027.',
  'منحة الجدارة للبكالوريوس الدولي (International Undergraduate Merit Scholarship) من جامعة إيست أنجليا (UEA) في نورويتش، بريطانيا، دخول أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية، من أي دولة.
- ببرنامج بكالوريوس مؤهل. الطب والعلاج الطبيعي والوظيفي وطب الأسنان والتلمذة المهنية مش مشمولين.
- إذا جهة حكومية أو خارجية بتدفع كامل رسومك ما بتنطبق عليك (القروض التعليمية ما بتأثر).

شو بتغطي؟ خصم سنوي من الرسوم:
- 10,000 جنيه بالسنة لتخصصات العلوم المخبرية (أحياء، كيمياء وصيدلة، هندسة ورياضيات وفيزياء، علوم بيئية، حاسوب).
- 7,000 جنيه بالسنة للاقتصاد وكلية نورويتش للأعمال وعلم النفس والقانون.
- 5,000 جنيه بالسنة لباقي التخصصات أو للي بيدخل من السنة الثانية.
- ما بتنجمع مع منح ثانية من UEA (إلا خصم الدفع المبكر).

كيف تقدّم؟
- ما في طلب منفصل: المنحة بتتأكد تلقائيًا بعد عرض القبول بفترة قصيرة.

آخر موعد: ما في موعد خاص بالمنحة، بتنحسب مع طلب القبول لدخول أيلول 2027.',
  'منح دراسية',
  'جامعة إيست أنجليا',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول أيلول 2027)',
  true, false, true,
  'https://www.uea.ac.uk/study/fees-and-funding/scholarships/international-ug-merit-scholarship',
  'https://www.uea.ac.uk/study/fees-and-funding/scholarships/international-ug-merit-scholarship',
  'University of East Anglia', 'https://www.uea.ac.uk/study/fees-and-funding/scholarships/international-ug-merit-scholarship',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'uea-international-ug-merit-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'uea-international-ug-merit-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'uea-international-ug-merit-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة د. مي يماني من SOAS لندن للماجستير 2027/28 (ممولة بالكامل) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'soas-mai-yamani-2027',
  'منحة د. مي يماني للماجستير في SOAS لندن 2027/28 (ممولة بالكامل، أولوية لفلسطين والعراق واليمن)',
  true,
  'منحة ماجستير ممولة بالكامل بجامعة SOAS في لندن: رسوم كاملة وراتب لا يقل عن 20,300 جنيه. مفتوحة لكل الجنسيات مع أولوية لفلسطين والعراق واليمن. آخر موعد 12 شباط 2027.',
  'منحة د. مي يماني (Dr Mai Yamani Scholarship) من كلية الدراسات الشرقية والأفريقية SOAS بجامعة لندن، للسنة الدراسية 2027/28.

مين بقدر يقدّم؟
- طلاب دوليين جدد من كل الجنسيات، والأولوية للمقيمين عادة بفلسطين أو العراق أو اليمن.
- برسوم دولية، ومحتاج ماليًا.
- مقبول (أو مقدّم) على ماجستير بدوام كامل مدته سنة واحدة. الدوام الجزئي وبرامج السنتين والكورسات التحضيرية مش مشمولة.

شو بتغطي؟
- الرسوم الدراسية كاملة.
- راتب معيشة لا يقل عن 20,300 جنيه إسترليني.
- في على الأقل منحة وحدة بتشمل سكن بكلية GoodEnough (بقيمة أكثر من 15,000 جنيه) مع رسوم كاملة وراتب لا يقل عن 7,000 جنيه.

كيف تقدّم؟
- أولًا قدّم على برنامج الماجستير بـ SOAS.
- بعدها قدّم على المنحة من بوابة القبول (بتاخد بيانات الدخول بعد طلب البرنامج).
- اللجنة بتقيّم التفوق الأكاديمي والحاجة المالية، ولازم يكون معك عرض قبول نهائي وقت اجتماعها (عادة بعد الموعد بأسبوع أو اثنين).

آخر موعد: 12 شباط 2027، الساعة 11:59 الصبح بتوقيت بريطانيا.',
  'منح دراسية',
  'SOAS جامعة لندن',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-02-12',
  null,
  false, true, true,
  'https://www.soas.ac.uk/study/student-life/finance/scholarships/dr-mai-yamani-scholarship',
  'https://www.soas.ac.uk/study/student-life/finance/scholarships/dr-mai-yamani-scholarship',
  'SOAS University of London', 'https://www.soas.ac.uk/study/student-life/finance/scholarships/dr-mai-yamani-scholarship',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'soas-mai-yamani-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'soas-mai-yamani-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'soas-mai-yamani-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح SOAS لندن للماجستير للطلاب الدوليين 2027/28 (8,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'soas-masters-international-2027',
  'منح SOAS لندن للماجستير للطلاب الدوليين 2027/28 (8,000 جنيه، أكثر من 150 منحة)',
  true,
  'أكثر من 150 منحة بقيمة 8,000 جنيه خصم من رسوم الماجستير بـ SOAS جامعة لندن للطلاب الدوليين الجدد بسنة 2027/28. الجولة الأولى بنيسان 2027 والثانية 11 حزيران 2027.',
  'منح SOAS للماجستير للطلاب الدوليين (SOAS Master''''s Scholarships: International) من كلية الدراسات الشرقية والأفريقية بجامعة لندن، للسنة 2027/28.

مين بقدر يقدّم؟
- طالب برسوم دولية (Overseas)، والصفحة ما بتحدد جنسيات.
- معك عرض قبول لماجستير بدوام كامل بالحرم الجامعي.
- معك بكالوريوس بتقدير جيد جدًا (2:1 بريطاني) أو ما يعادله.
- ما معك منحة ثانية من SOAS أو كفالة بتغطي كامل الرسوم، ومش جاي عن طريق برنامج شراكة برسوم مخفّضة.

شو بتغطي؟
- خصم 8,000 جنيه إسترليني من الرسوم (للبرامج اللي مدتها سنتين، بس السنة الأولى).
- أكثر من 150 منحة.
- لازم تدفع عربون CAS قيمته 4,000 جنيه لتقبل المنحة.

كيف تقدّم؟
1. قدّم طلب قبول كامل على الماجستير وخذ عرض.
2. قدّم على المنحة من بوابة القبول evision.soas.ac.uk.
- النتيجة بتوصل خلال 10 أيام عمل من كل موعد.

آخر موعد: الجولة الأولى بنيسان 2027 (الصفحة بتذكر 9 نيسان و30 نيسان، فاعتمد الأبكر)، والجولة الثانية 11 حزيران 2027.',
  'منح دراسية',
  'SOAS جامعة لندن',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-09',
  null,
  false, false, true,
  'https://www.soas.ac.uk/study/student-life/finance/scholarships/soas-masters-scholarships-international',
  'https://www.soas.ac.uk/study/student-life/finance/scholarships/soas-masters-scholarships-international',
  'SOAS University of London', 'https://www.soas.ac.uk/study/student-life/finance/scholarships/soas-masters-scholarships-international',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'soas-masters-international-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'soas-masters-international-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'soas-masters-international-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة SABIS من جامعة شيفيلد لطلاب مدارس سابيس بالخليج 2027 (لحد 17,500 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'sheffield-sabis-merit-2027',
  'منحة SABIS من جامعة شيفيلد لطلاب مدارس سابيس بالإمارات وقطر وعُمان والبحرين 2027 (لحد 17,500 جنيه)',
  true,
  'جامعة شيفيلد بتعطي طلاب مدارس SABIS بالإمارات وقطر وعُمان والبحرين خصم 10,000 جنيه بأول سنة بكالوريوس و2,500 بكل سنة بعدها. لازم تختار شيفيلد خيار أول قبل 2 حزيران 2027.',
  'منحة SABIS للجدارة (The SABIS Merit Scholarship) من جامعة شيفيلد (University of Sheffield) البريطانية، دخول أيلول 2027.

مين بقدر يقدّم؟
- طالب حاليًا بمدرسة من مدارس SABIS بالإمارات أو قطر أو عُمان أو البحرين وقت التقديم.
- برسوم دولية، وممول نفسه (مش مبتعث).
- بيبدأ بكالوريوس بشيفيلد بأيلول 2027. الطب وطب الأسنان والـ MArch مش مشمولين.

شو بتغطي؟
- خصم 10,000 جنيه إسترليني من رسوم السنة الأولى.
- بعدها 2,500 جنيه بكل سنة إذا حققت شروط النجاح، يعني لحد 17,500 جنيه.
- ما في بديل نقدي.

كيف تقدّم؟
- تواصل مع المرشد الجامعي بمدرستك (SABIS) وعبّر عن اهتمامك بالمنحة.
- قدّم على البكالوريوس بشيفيلد عن طريق UCAS واختارها خيار أول (Firm).
- النتائج بتطلع بحدود 28 أيار 2027.

آخر موعد: لازم تختار شيفيلد خيار أول قبل الساعة 4 العصر (بتوقيت بريطانيا) يوم 2 حزيران 2027.',
  'منح دراسية',
  'جامعة شيفيلد',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-06-02',
  null,
  false, false, true,
  'https://sheffield.ac.uk/international/fees-and-funding/scholarships/undergraduate/sabis-merit-scholarship-2027',
  'https://sheffield.ac.uk/international/fees-and-funding/scholarships/undergraduate/sabis-merit-scholarship-2027',
  'University of Sheffield', 'https://sheffield.ac.uk/international/fees-and-funding/scholarships/undergraduate/sabis-merit-scholarship-2027',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'sheffield-sabis-merit-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'sheffield-sabis-merit-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الإمارات' as nat union all select 'قطر' union all select 'عُمان' union all select 'البحرين') n
where o.slug = 'sheffield-sabis-merit-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة إكستر للبكالوريوس للطلاب الأردنيين 2027 (3,000 جنيه بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'exeter-ug-jordan-2027',
  'منحة جامعة إكستر للبكالوريوس للطلاب الأردنيين 2027 (3,000 جنيه بالسنة)',
  true,
  'جامعة إكستر البريطانية بتعطي الطلاب الأردنيين خصم 3,000 جنيه بكل سنة من البكالوريوس، تلقائيًا بدون طلب منفصل. قدّم على البرنامج قبل 30 حزيران 2027.',
  'منح جامعة إكستر للبكالوريوس حسب الدولة 2027/28 (University of Exeter Undergraduate Scholarships)، والأردن من الدول العشرة المشمولة.

مين بقدر يقدّم؟
- مواطن أو حامل جواز أردني، برسوم دولية.
- معك عرض لبرنامج بكالوريوس مؤهل بالحرم الجامعي، وبتدخل السنة الأولى مباشرة (أو الثانية) بأيلول 2027.
- ممول نفسه. طلاب السنة التحضيرية بمركز الدراسات الدولية (ISC) والطب والتلمذة المهنية مش مشمولين.

شو بتغطي؟
- خصم 3,000 جنيه إسترليني من الرسوم بكل سنة دراسية مؤهلة (ما بتنطبق على سنة التدريب أو الدراسة بالخارج أو السنة المعادة).
- ما بتنجمع مع منح ثانية من إكستر.

كيف تقدّم؟
- ما في طلب منفصل: المنحة بتنعطى تلقائيًا للمؤهلين.
- قدّم على البكالوريوس واختار إكستر خيار أول (Firm) قبل موعد UCAS تبعك.

آخر موعد: 30 حزيران 2027 لتقديم طلب البرنامج.',
  'منح دراسية',
  'جامعة إكستر',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-06-30',
  null,
  false, false, true,
  'https://www.exeter.ac.uk/study/funding/award/?id=5984',
  'https://www.exeter.ac.uk/study/funding/award/?id=5984',
  'University of Exeter', 'https://www.exeter.ac.uk/study/funding/award/?id=5984',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'exeter-ug-jordan-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'exeter-ug-jordan-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat) n
where o.slug = 'exeter-ug-jordan-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح القبول من جامعة ماكماستر الكندية للطلاب الدوليين 2027 (من 7,500 لـ 200,000 دولار كندي) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'mcmaster-international-entrance-2027',
  'منح القبول من جامعة ماكماستر الكندية للطلاب الدوليين 2027 (من 7,500 لـ 200,000 دولار كندي)',
  true,
  'جامعة ماكماستر بكندا عندها أكثر من 20 مليون دولار منح لطلاب البكالوريوس الدوليين الجدد، قيمتها بين 7,500 و200,000 دولار كندي وبعضها متجدد. آخر موعد 19 شباط 2027.',
  'منح القبول للطلاب الدوليين (International Entrance Awards) من جامعة ماكماستر (McMaster University) في أونتاريو، كندا، لدخول خريف 2027.

مين بقدر يقدّم؟
- طالب ثانوي بيدخل السنة الأولى من أول بكالوريوس، ومقبول على أساس شروط الثانوية.
- برسوم دولية وبدوام كامل بالفصلين.
- لازم تستوفي شروط عرض القبول وتأكده.
- ما بتحتاج عرض قبول عشان تقدّم على المنح.

شو بتغطي؟
- أكثر من 20 مليون دولار كندي منح للطلاب الدوليين، قيمة المنحة بين 7,500 و200,000 دولار كندي، وبعضها بيتجدد كل سنة.
- المنح بتندفع على دفعتين: نص بعد فترة التسجيل بالخريف ونص بالشتاء.

كيف تقدّم؟
1. فعّل حساب MacID وادخل على منصة AwardSpring.
2. عبّي الطلب العام (General Application).
3. كمّل أي متطلبات إضافية لكل منحة (مقالات أو توصيات).

آخر موعد: 19 شباط 2027 الساعة 11:59 بالليل (بتوقيت شرق كندا). المراجعة من منتصف آذار لمنتصف نيسان.',
  'منح دراسية',
  'جامعة ماكماستر',
  'كندا',
  'PARTIALLY_FUNDED',
  '2027-02-19',
  null,
  false, false, true,
  'https://registrar.mcmaster.ca/entrance-awards/',
  'https://registrar.mcmaster.ca/entrance-awards/',
  'McMaster University', 'https://registrar.mcmaster.ca/entrance-awards/',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'mcmaster-international-entrance-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'mcmaster-international-entrance-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'mcmaster-international-entrance-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة العميد للتميّز الدولي من جامعة ستراثكلايد للعلوم الإنسانية والاجتماعية 2027 (10,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'strathclyde-hass-deans-intl-excellence-2027',
  'منحة العميد للتميّز الدولي للماجستير بجامعة ستراثكلايد 2027 (10,000 جنيه، علوم إنسانية واجتماعية)',
  true,
  'جامعة ستراثكلايد في غلاسكو بتعطي طلاب الماجستير الدوليين بكلية العلوم الإنسانية والاجتماعية خصم 10,000 جنيه، تلقائيًا بعد دفع العربون. آخر موعد 31 آب 2027.',
  'منحة العميد للتميّز الدولي (Dean''''s International Excellence Scholarship) من كلية العلوم الإنسانية والاجتماعية بجامعة ستراثكلايد (University of Strathclyde) في غلاسكو، اسكتلندا، دخول أيلول 2027.

مين بقدر يقدّم؟
- طالب دولي (من خارج أوروبا)، ممول نفسه وبيدفع الرسوم.
- معك عرض لماجستير تعليمي بدوام كامل بالكلية: تربية، أدب إنجليزي، تاريخ، علاقات دولية، صحافة، لغات، قانون، سياسة، علم نفس، سياسات اجتماعية وغيرها.
- البرامج الأونلاين والدبلومات وPGDE وMSW مش مشمولة.
- الاختيار على أساس التفوق الأكاديمي والخبرة، مش الحاجة المالية.

شو بتغطي؟
- 10,000 جنيه إسترليني من الرسوم لسنة وحدة.
- العدد محدود، وبيتوقع منك تشارك بأنشطة سفراء الطلاب.

كيف تقدّم؟
- ما في طلب منفصل: بتنعتبر تلقائيًا لما تدفع العربون بعد عرض القبول.
- المنحة بتسقط إذا أجلت أو غيّرت البرنامج.

آخر موعد: 31 آب 2027 (لازم يكون العربون مدفوع قبلها)، والعدد محدود فالأبكر أحسن.',
  'منح دراسية',
  'جامعة ستراثكلايد',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-08-31',
  null,
  false, false, true,
  'https://www.strath.ac.uk/studywithus/scholarships/humanitiessocialsciencesdeansinternationalexcellencescholarshipseptember/',
  'https://www.strath.ac.uk/studywithus/scholarships/humanitiessocialsciencesdeansinternationalexcellencescholarshipseptember/',
  'University of Strathclyde', 'https://www.strath.ac.uk/studywithus/scholarships/humanitiessocialsciencesdeansinternationalexcellencescholarshipseptember/',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'strathclyde-hass-deans-intl-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'strathclyde-hass-deans-intl-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'strathclyde-hass-deans-intl-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح التميّز من جامعة نوتنغهام ترنت للطلاب الدوليين 2027 (لحد 50% من رسوم السنة الأولى) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ntu-international-excellence-2027',
  'منح التميّز من جامعة نوتنغهام ترنت للطلاب الدوليين 2027 (لحد 50% من رسوم السنة الأولى)',
  true,
  'جامعة نوتنغهام ترنت (NTU) بتعطي طلاب البكالوريوس والماجستير الدوليين خصم لحد نص رسوم السنة الأولى، وطلاب البكالوريوس 3,000 جنيه بكل سنة بعدها. آخر موعد 26 أيار 2027.',
  'منح التميّز (NTU Excellence Scholarships) من جامعة نوتنغهام ترنت (Nottingham Trent University) في بريطانيا، لدخول كانون الثاني أو أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية (Overseas)، معك عرض لبرنامج بكالوريوس أو ماجستير مؤهل.
- مش مبتعث من جهة ثانية.

شو بتغطي؟
- خصم 50% من رسوم السنة الأولى، أو بين 9,200 و10,800 جنيه حسب البرنامج.
- طلاب البكالوريوس بياخدوا كمان 3,000 جنيه خصم بكل سنة بعد الأولى.
- الجامعة عندها كمان منح أصغر تلقائية (3,000 و2,000 جنيه) ومنح إقليمية للماجستير بـ 4,000 أو 5,000 جنيه لكل الدول.

كيف تقدّم؟
- بعد ما تاخد عرض القبول، عبّي نموذج التقديم الموحد على صفحة المنح.
- الطلب فيه مقال 500 كلمة.
- النتيجة بتوصل خلال 3 لـ 5 أسابيع.

آخر موعد: في مواعيد على مراحل (13 كانون الثاني و31 كانون الثاني 2027)، والموعد النهائي 26 أيار 2027 الساعة 4 العصر بتوقيت بريطانيا.',
  'منح دراسية',
  'جامعة نوتنغهام ترنت',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-05-26',
  null,
  false, false, true,
  'https://www.ntu.ac.uk/study-and-courses/international/fees-and-scholarships/scholarships',
  'https://www.ntu.ac.uk/study-and-courses/international/fees-and-scholarships/scholarships',
  'Nottingham Trent University', 'https://www.ntu.ac.uk/study-and-courses/international/fees-and-scholarships/scholarships',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ntu-international-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'ntu-international-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ntu-international-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة نائب الرئيس للجدارة الأكاديمية من جامعة نيوكاسل الأسترالية 2027 (30% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'newcastle-au-vc-academic-merit-2027',
  'منحة نائب الرئيس للجدارة الأكاديمية من جامعة نيوكاسل الأسترالية 2027 (خصم 30% من الرسوم)',
  true,
  'جامعة نيوكاسل بأستراليا بتعطي الطلاب الدوليين خصم 30% من الرسوم السنوية للبكالوريوس والماجستير، 270 منحة لسنة 2027، تلقائيًا مع طلب القبول.',
  'منحة نائب الرئيس الدولية للجدارة الأكاديمية (Vice-Chancellor''''s International Academic Merit Scholarship) من جامعة نيوكاسل (University of Newcastle) في أستراليا، للدراسة من الفصل الأول 2027 وبعده.

مين بقدر يقدّم؟
- طالب دولي بيدفع الرسوم كاملة، بيبدأ برنامج دراسي مسجّل (CRICOS) بأستراليا.
- الحد الأدنى: ترتيب قبول (Selection Rank) 85 للبكالوريوس، أو معدل 4.5 من 7 للماجستير.
- المبتعثين (مثل Australia Awards) واللي معهم منحة ثانية من الجامعة مش مشمولين إلا بموافقة خاصة.

شو بتغطي؟
- خصم 30% من الرسوم الدراسية السنوية، بينخصم كل فصل.
- 270 منحة لسنة 2027، وبعدها في قائمة انتظار.
- المؤهلين كمان ممكن ياخدوا منحة Global Access Grant (دفعة وحدة 1,500 دولار أسترالي).

كيف تقدّم؟
- ما في طلب منفصل ولا أوراق إضافية: بتنقيّم تلقائيًا لما تقدّم على القبول، والقيمة بتنكتب بعرض القبول.

آخر موعد: ما في موعد محدد، بس العدد 270 منحة لسنة 2027 فقدّم بكير.',
  'منح دراسية',
  'جامعة نيوكاسل (أستراليا)',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع طلب القبول (270 منحة لسنة 2027)',
  true, false, true,
  'https://www.newcastle.edu.au/scholarships/UNI_059',
  'https://www.newcastle.edu.au/scholarships/UNI_059',
  'University of Newcastle', 'https://www.newcastle.edu.au/scholarships/UNI_059',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'newcastle-au-vc-academic-merit-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'newcastle-au-vc-academic-merit-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'newcastle-au-vc-academic-merit-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة بسيسو من إمبريال كوليدج لندن للماجستير 2027/28 (رسوم كاملة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bseisu-imperial-2027',
  'منحة بسيسو للماجستير في إمبريال كوليدج لندن 2027/28 لفلسطين وسوريا ولبنان والأردن (رسوم كاملة)',
  true,
  'إمبريال كوليدج لندن بتغطي كامل رسوم ماجستير MSc لسنة لحد طالبين من فلسطين أو سوريا أو لبنان أو الأردن من خلفيات محتاجة. لازم يكون معك عرض قبول قبل 12 آذار، والمنحة بتسكّر 2 نيسان 2027.',
  'منحة بسيسو - إمبريال كوليدج لندن (Bseisu - Imperial College London Scholarship) للسنة 2027/28.

مين بقدر يقدّم؟
- مواطن أو مقيم عادة بفلسطين أو سوريا أو لبنان أو الأردن.
- من خلفية محتاجة (Disadvantaged).
- مقدّم على ماجستير MSc مدته سنة بدوام كامل بقسم مؤهل. الـ MRes والـ MBA والدوام الجزئي مش مشمولين.
- قادر تبدأ الدراسة ببريطانيا أيلول/تشرين الأول 2027، وتحقق شرط اللغة الإنجليزية قبل 23 تموز 2027 (بدون كورس لغة تحضيري).

شو بتغطي؟
- الرسوم الدراسية كاملة (100%). المعيشة على حسابك.
- لحد منحتين.

كيف تقدّم؟
1. قدّم على الماجستير بإمبريال وخذ عرض قبول قبل 12 آذار 2027 الساعة 11:59 بالليل.
2. من أسبوع 15 آذار 2027 الجامعة بتبعت لحاملي العروض نموذج المنحة بالإيميل.
- النتيجة قبل 31 تموز 2027.

آخر موعد: 2 نيسان 2027 لنموذج المنحة (وعرض القبول لازم يكون معك قبل 12 آذار 2027).',
  'منح دراسية',
  'إمبريال كوليدج لندن',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-02',
  null,
  false, false, true,
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/bseisu---imperial-college-london-scholarshipschevening-bseisu-scholarship-20272028.php',
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/bseisu---imperial-college-london-scholarshipschevening-bseisu-scholarship-20272028.php',
  'Imperial College London', 'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/bseisu---imperial-college-london-scholarshipschevening-bseisu-scholarship-20272028.php',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bseisu-imperial-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'bseisu-imperial-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'فلسطين' as nat union all select 'سوريا' union all select 'لبنان' union all select 'الأردن') n
where o.slug = 'bseisu-imperial-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح إمبريال إنسبايرز للماجستير للطلاب الدوليين 2027/28 (15,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'imperial-inspires-pgt-2027',
  'منح إمبريال إنسبايرز للماجستير في إمبريال كوليدج لندن 2027/28 (15,000 جنيه، 200 منحة)',
  true,
  'إمبريال كوليدج لندن بتقدّم 200 منحة بقيمة 15,000 جنيه لطلاب الماجستير الدوليين الجدد بكليات الهندسة والعلوم الطبيعية والطب وإدارة الأعمال. الموعد حسب القسم وجولة القبول.',
  'منح إمبريال إنسبايرز (Imperial Inspires Scholarships) للماجستير التعليمي في إمبريال كوليدج لندن، للسنة 2027/28.

مين بقدر يقدّم؟
- طالب دولي برسوم Overseas، من أي دولة.
- مقدّم على ماجستير بدوام كامل بكلية الهندسة أو العلوم الطبيعية أو الطب أو كلية إدارة الأعمال.
- للطلاب الجدد بس.

شو بتغطي؟
- 15,000 جنيه إسترليني لكل منحة.
- 200 منحة.

كيف تقدّم؟
1. قدّم على الماجستير من بوابة My Imperial قبل موعد القسم.
2. إذا في منحة لبرنامجك وأنت مستوفي الشروط، الجامعة بتدعيك تقدّم، بدون مهمة كتابية إضافية.
3. عندك أسبوعين من تاريخ الدعوة تكمّل طلب المنحة، والنتيجة بآخر جولة القبول.

آخر موعد: بيختلف حسب القسم وجولة القبول، فقدّم على البرنامج بأبكر جولة.',
  'منح دراسية',
  'إمبريال كوليدج لندن',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'حسب القسم وجولة القبول (2027/28)',
  false, false, true,
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/imperial-inspires-scholarships-postgraduate-taught-20272028.php',
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/imperial-inspires-scholarships-postgraduate-taught-20272028.php',
  'Imperial College London', 'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/imperial-inspires-scholarships-postgraduate-taught-20272028.php',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'imperial-inspires-pgt-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'imperial-inspires-pgt-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'imperial-inspires-pgt-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة غولدسميثس لندن للطلاب الفلسطينيين 2027 (ممولة بالكامل) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'goldsmiths-palestinian-scholarship-2027',
  'منحة غولدسميثس لندن للطلاب الفلسطينيين 2027 (ممولة بالكامل، بكالوريوس وماجستير)',
  true,
  'جامعة غولدسميثس في لندن بتقدّم 5 منح ممولة بالكامل للطلاب الفلسطينيين (2 بكالوريوس و3 ماجستير): رسوم كاملة و20,500 جنيه بالسنة وفيزا وطيران. التقديم من 29 كانون الثاني لـ 31 آذار 2027.',
  'المنحة الفلسطينية (Palestinian Scholarship) من غولدسميثس، جامعة لندن (Goldsmiths, University of London)، لدخول أيلول 2027.

مين بقدر يقدّم؟
- فلسطيني، ساكن بفلسطين أو الأراضي الفلسطينية، أو معك وثيقة سفر فلسطينية.
- محتاج فيزا طالب بريطانية.
- معك عرض لبرنامج بكالوريوس (أو بكالوريوس متكامل مع سنة تأسيسية) أو ماجستير تعليمي لأيلول 2027، بالحضور مش أونلاين.
- الأولوية للساكنين بالضفة الغربية أو غزة أو مخيمات اللاجئين، وللي ما درسوا نفس المستوى قبل.

شو بتغطي؟
- إعفاء كامل من الرسوم.
- مصروف معيشة 20,500 جنيه إسترليني بالسنة.
- رسوم الفيزا ورسوم التأمين الصحي (IHS) وتذكرة ذهاب وإياب لبريطانيا.
- 5 منح: 2 للبكالوريوس و3 للماجستير (برامج السنتين: سنة وحدة بس).

كيف تقدّم؟
- قدّم على البرنامج بغولدسميثس وخذ عرض قبول.
- عبّي نموذج المنحة على صفحتها من 29 كانون الثاني 2027.
- منسّق المنح بيعمل قائمة مختصرة، وبعدين لجنة بتقرر.

آخر موعد: 31 آذار 2027 (التقديم بيفتح 29 كانون الثاني 2027).',
  'منح دراسية',
  'غولدسميثس، جامعة لندن',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-03-31',
  null,
  false, true, true,
  'https://www.gold.ac.uk/fees-funding/scholarships/palestinian-scholarship/',
  'https://www.gold.ac.uk/fees-funding/scholarships/palestinian-scholarship/',
  'Goldsmiths, University of London', 'https://www.gold.ac.uk/fees-funding/scholarships/palestinian-scholarship/',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'goldsmiths-palestinian-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'goldsmiths-palestinian-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'فلسطين' as nat) n
where o.slug = 'goldsmiths-palestinian-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة بسيسو من جامعة غلاسكو للماجستير 2027/28 (ممولة بالكامل) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bseisu-glasgow-2027',
  'منحة بسيسو للماجستير في جامعة غلاسكو 2027/28 للبنان والأردن وفلسطين وسوريا (ممولة بالكامل)',
  true,
  'جامعة غلاسكو بتقدّم منحتين ممولتين بالكامل لماجستير العلوم والهندسة لمواطني لبنان والأردن وفلسطين وسوريا: رسوم كاملة و17,424 جنيه بالسنة وفيزا وطيران. آخر موعد 7 أيار 2027.',
  'منحة بسيسو - جامعة غلاسكو (The Bseisu - University of Glasgow Scholarship) لدخول أيلول 2027/28.

مين بقدر يقدّم؟
- مواطن لبناني أو أردني أو فلسطيني أو سوري (مكان الإقامة ما بيهم).
- معك عرض قبول (مشروط أو نهائي) مؤكد لماجستير تعليمي بدوام كامل بكلية العلوم والهندسة، ضمن برامج STEM المحددة.
- الدبلوم والشهادات القصيرة والتعليم عن بعد مش مشمولين.

شو بتغطي؟
- إعفاء كامل من الرسوم طول مدة الدراسة.
- 17,424 جنيه إسترليني بالسنة لمصاريف الدراسة والمعيشة.
- رسوم الفيزا والتأمين الصحي (IHS) والطيران.
- منحتين.

كيف تقدّم؟
- قدّم من رابط "Apply now" على بوابة المنح بالجامعة.
- البوابة بتسكّر من 23 كانون الأول لـ 5 كانون الثاني، والجامعة بتقول ما حدا بيتضرر من هالإغلاق.
- القرار بيوصل قبل 25 حزيران 2027.

آخر موعد: 7 أيار 2027 الساعة 11:59 بالليل بتوقيت بريطانيا.',
  'منح دراسية',
  'جامعة غلاسكو',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-05-07',
  null,
  false, false, true,
  'https://www.gla.ac.uk/scholarships/thebseisu-universityofglasgowscholarship/',
  'https://www.gla.ac.uk/scholarships/thebseisu-universityofglasgowscholarship/',
  'University of Glasgow', 'https://www.gla.ac.uk/scholarships/thebseisu-universityofglasgowscholarship/',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bseisu-glasgow-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'bseisu-glasgow-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'لبنان' as nat union all select 'الأردن' union all select 'فلسطين' union all select 'سوريا') n
where o.slug = 'bseisu-glasgow-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح كلية الصحة العامة في إمبريال كوليدج لندن للماجستير 2027/28 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'imperial-sph-masters-2027',
  'منح كلية الصحة العامة في إمبريال كوليدج لندن للماجستير 2027/28 (الصحة العامة وعلم الأوبئة وتحليل البيانات الصحية)',
  true,
  'كلية الصحة العامة بإمبريال كوليدج لندن بتقدّم 5 منح لماجستير الصحة العامة وعلم الأوبئة وتحليل البيانات الصحية والتعلم الآلي، مفتوحة لكل الدول. آخر موعد 30 نيسان 2027.',
  'منح ماجستير كلية الصحة العامة (School of Public Health Masters Scholarships) في إمبريال كوليدج لندن، للسنة 2027/28 (الدراسة بتبدأ تشرين الأول 2027).

مين بقدر يقدّم؟
- طلاب من بريطانيا وأوروبا وباقي الدول، بدون قيود على الجنسية.
- مقدّم على واحد من البرامج: ماجستير الصحة العامة MPH (بالحرم أو أونلاين)، MSc Epidemiology، أو MSc Health Data Analytics and Machine Learning.
- للطلاب الجدد، والمنحة ما بتتأجل لـ 2028/29.

شو بتغطي؟
- 5 منح: 2 لـ MPH بالحرم، 1 لعلم الأوبئة، 1 لتحليل البيانات الصحية، و1 لـ MPH أونلاين.
- منح الحرم الجامعي بتغطي الرسوم لحد قيمة رسوم الطالب البريطاني (Home)، والطالب الدولي بيدفع الفرق.
- منحة الـ MPH الأونلاين بتغطي الرسوم كاملة سواء دولي أو بريطاني.

كيف تقدّم؟
1. قدّم على برنامج الماجستير (ما بتحتاج عرض قبول عشان تقدّم على المنحة، بس لازم يكون معك قبل ما تنعطى).
2. عبّي نموذج منحة كلية الصحة العامة أونلاين: وضعك المادي، اهتمامك ودافعك، إنجازاتك، وكيف المنحة رح تفيدك.
- النتيجة بحزيران 2027.

آخر موعد: 30 نيسان 2027 الساعة 11:59 بالليل بتوقيت بريطانيا.',
  'منح دراسية',
  'إمبريال كوليدج لندن',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-30',
  null,
  false, false, true,
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/school-of-public-health-masters-scholarships-20272028.php',
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/school-of-public-health-masters-scholarships-20272028.php',
  'Imperial College London', 'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/school-of-public-health-masters-scholarships-20272028.php',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'imperial-sph-masters-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'imperial-sph-masters-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'imperial-sph-masters-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التميّز من كلية إمبريال لإدارة الأعمال 2027/28 (لحد 15,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'imperial-business-excellence-2027',
  'منحة التميّز من كلية إمبريال لإدارة الأعمال 2027/28 (لحد 15,000 جنيه للماجستير أو 30% للـ MBA)',
  true,
  'كلية إدارة الأعمال بإمبريال كوليدج لندن بتعطي طلاب الماجستير المتميزين لحد 15,000 جنيه، وطلاب الـ MBA لحد 30% من الرسوم. تلقائية مع عرض القبول لسنة 2027/28.',
  'منحة التميّز (Imperial Excellence Scholarship) من كلية إمبريال لإدارة الأعمال (Imperial College Business School) في لندن، للسنة 2027/28.

مين بقدر يقدّم؟
- طلاب جدد برسوم بريطانية أو دولية (Home وOverseas)، دوام كامل أو جزئي.
- طلاب الماجستير MSc: إمكانات أكاديمية أو مهنية أو قيادية استثنائية.
- طلاب الـ MBA (Full-Time وExecutive وWeekend وGlobal Online): سجل أكاديمي قوي، إنجازات مهنية، قدرات قيادية وتوصيات جيدة.

شو بتغطي؟
- لحد 15,000 جنيه إسترليني لطلاب الماجستير MSc.
- لحد 30% من رسوم برامج الـ MBA.

كيف تقدّم؟
- ما في طلب منفصل: المؤهلين اللي معهم عرض قبول بيتقيّموا تلقائيًا.

آخر موعد: ما في موعد خاص بالمنحة. الكلية بتقبل على جولات، فقدّم بأبكر جولة لبرنامجك.',
  'منح دراسية',
  'إمبريال كوليدج لندن',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (جولات 2027/28)',
  true, false, true,
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/imperial-excellence-scholarship-20272028.php',
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/imperial-excellence-scholarship-20272028.php',
  'Imperial College London', 'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/imperial-excellence-scholarship-20272028.php',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'imperial-business-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'imperial-business-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'imperial-business-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة العميد للأثر من كلية إمبريال لإدارة الأعمال 2027/28 (25,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'imperial-business-deans-impact-2027',
  'منحة العميد للأثر من كلية إمبريال لإدارة الأعمال 2027/28 (25,000 جنيه للماجستير أو لحد 50% للـ MBA)',
  true,
  'كلية إدارة الأعمال بإمبريال كوليدج لندن بتعطي أصحاب القدرات القيادية المميزة 25,000 جنيه لطلاب الماجستير أو لحد 50% من رسوم الـ MBA. التقديم بتقييم كتابي أو فيديو بعد طلب البرنامج.',
  'منحة العميد للأثر (Dean''''s Impact Scholarship) من كلية إمبريال لإدارة الأعمال (Imperial College Business School) في لندن، للسنة 2027/28.

مين بقدر يقدّم؟
- طلاب جدد برسوم بريطانية أو دولية، بدوام كامل.
- عندك قدرات قيادية مميزة جدًا.
- الصفحة ما بتحدد جنسيات.

شو بتغطي؟
- 25,000 جنيه إسترليني لطلاب الماجستير MSc.
- لحد 50% من رسوم برامج الـ MBA (Full-Time وExecutive وWeekend وGlobal Online).

كيف تقدّم؟
1. قدّم على البرنامج بكلية إدارة الأعمال.
2. طلاب الماجستير بتوصلهم دعوة لتقييم كتابي، وطلاب الـ MBA لتقييم بالفيديو.

آخر موعد: الصفحة ما بتذكر تاريخ. الكلية بتقبل على جولات، فقدّم بأبكر جولة لبرنامجك عشان تلحق المنحة.',
  'منح دراسية',
  'إمبريال كوليدج لندن',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'حسب جولات القبول بكلية إدارة الأعمال (2027/28)',
  false, false, true,
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/deans-impact-scholarship-20272028.php',
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/deans-impact-scholarship-20272028.php',
  'Imperial College London', 'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/deans-impact-scholarship-20272028.php',
  '2026-12-22 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'imperial-business-deans-impact-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'imperial-business-deans-impact-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'imperial-business-deans-impact-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة أوبسالا العالمية للماجستير في السويد 2027 (إعفاء كامل من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'uppsala-global-scholarship-2027',
  'منحة جامعة أوبسالا العالمية للماجستير في السويد 2027 (إعفاء كامل من الرسوم)',
  true,
  'جامعة أوبسالا السويدية بتعطي منحة بتغطي رسوم الماجستير كاملة للطلاب من خارج أوروبا. لازم تقدّم على البرنامج لحد 15 كانون الثاني 2027، وطلب المنحة من 16 كانون الثاني لحد 1 شباط 2027.',
  'منحة جامعة أوبسالا العالمية (Uppsala University Global Scholarship) من أقدم وأقوى جامعات السويد، وبتغطي رسوم برنامج الماجستير كاملة.

مين بقدر يقدّم؟
- مواطن دولة من خارج الاتحاد الأوروبي/EEA وسويسرا، يعني لازم تدفع رسوم دراسية بالسويد.
- تكون مقدّم على برنامج ماجستير بأوبسالا وحاطه أولوية أولى على موقع University Admissions، ومستوفي شروط القبول.
- في برامج مستثناة (زي IMIM وNOHA وغيرها)، فشيك على قائمة الاستثناءات بصفحة المنحة.

شو بتغطي؟
- الرسوم الدراسية كاملة لبرنامج ماجستير واحد.
- ما بتغطي مصاريف المعيشة، فلازم تثبت إنك قادر تصرف على حالك عشان الإقامة.

كيف تقدّم؟
- قدّم أولًا على البرنامج بـ universityadmissions.se وادفع رسوم الطلب وارفع أوراقك كاملة.
- بعدين قدّم على المنحة من بوابة أوبسالا خلال فترة التقديم (في دليل تقديم على صفحة المنحة).

آخر موعد: طلب المنحة من 16 كانون الثاني لحد 1 شباط 2027. وطلب القبول على البرنامج لازم يكون قبل 15 كانون الثاني 2027 (موعد الجولة الدولية).',
  'منح دراسية',
  'جامعة أوبسالا',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-02-01',
  null,
  false, false, true,
  'https://www.uu.se/en/study/masters-studies/scholarships/uppsala-university-scholarships',
  'https://www.uu.se/en/study/masters-studies/scholarships/uppsala-university-scholarships',
  'Uppsala University', 'https://www.uu.se/en/study/masters-studies/scholarships/uppsala-university-scholarships',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'uppsala-global-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'uppsala-global-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'uppsala-global-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة أندرس وول لطلاب الدول الأفريقية في جامعة أوبسالا 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'anders-wall-uppsala-africa-2027',
  'منحة أندرس وول لطلاب الدول الأفريقية في جامعة أوبسالا 2027',
  true,
  'منحة بتغطي الرسوم الدراسية كاملة للبكالوريوس أو الماجستير بجامعة أوبسالا، مخصصة لمواطني الدول الأفريقية (منها مصر وتونس والمغرب والجزائر والسودان وليبيا). طلب المنحة لحد 1 شباط 2027.',
  'منحة أندرس وول (Anders Wall Scholarship) بتقدمها جامعة أوبسالا السويدية لطلاب من الدول الأفريقية.

مين بقدر يقدّم؟
- مواطن دولة أفريقية، والدول العربية الأفريقية داخلة (مصر، ليبيا، تونس، الجزائر، المغرب، موريتانيا، السودان، الصومال، جيبوتي، جزر القمر).
- مقدّم على برنامج بكالوريوس أو ماجستير بأوبسالا وحاطه أولوية أولى على University Admissions.

شو بتغطي؟
- الرسوم الدراسية كاملة للبرنامج.
- ما بتغطي المعيشة، فلازم يكون معك مصروفك.

كيف تقدّم؟
- قدّم على البرنامج أولًا بـ universityadmissions.se.
- بعدها قدّم على المنحة من نظام منح أوبسالا (نفس فترة منحة أوبسالا العالمية).

آخر موعد: طلب المنحة من 16 كانون الثاني لحد 1 شباط 2027، وطلب البرنامج قبل 15 كانون الثاني 2027.',
  'منح دراسية',
  'جامعة أوبسالا',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-02-01',
  null,
  false, false, true,
  'https://www.uu.se/en/study/masters-studies/scholarships/uppsala-university-scholarships',
  'https://www.uu.se/en/study/masters-studies/scholarships/uppsala-university-scholarships',
  'Uppsala University', 'https://www.uu.se/en/study/masters-studies/scholarships/uppsala-university-scholarships',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'anders-wall-uppsala-africa-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'anders-wall-uppsala-africa-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'anders-wall-uppsala-africa-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة KTH للماجستير في السويد 2027 (إعفاء من الرسوم لسنتين) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'kth-scholarship-2027',
  'منحة KTH للماجستير في السويد 2027 (إعفاء من الرسوم لسنتين)',
  true,
  'المعهد الملكي للتكنولوجيا KTH بستوكهولم بيعطي منحة بتغطي رسوم الماجستير للسنة الأولى والثانية للطلاب الدافعين للرسوم. التقديم من 1 كانون الأول 2026 لحد 15 كانون الثاني 2027.',
  'منحة KTH (KTH Scholarship) من المعهد الملكي للتكنولوجيا بستوكهولم، من أقوى جامعات الهندسة بأوروبا.

مين بقدر يقدّم؟
- طالب بيدفع رسوم دراسية بالسويد (من خارج أوروبا).
- مقدّم على برنامج ماجستير بـ KTH وحاطه أولوية أولى، ودافع رسوم الطلب ومستوفي الشروط.
- أغلب برامج الماجستير لسنتين مشمولة. برامج Erasmus+ وEIT المشتركة مش مشمولة.

شو بتغطي؟
- رسوم السنة الأولى والثانية (السنة الثانية بشرط نتائج كويسة بالأولى).
- ما بتغطي المعيشة.

على شو بيختاروا؟
- التفوق الأكاديمي (العلامات وتصنيف جامعتك) والخبرات البحثية والعملية والجوائز.
- لازم توضح كيف رح تساهم بالتنمية المستدامة بشهادتك من KTH.

كيف تقدّم؟
- قدّم على البرنامج بـ universityadmissions.se.
- عبّي نموذج المنحة على صفحة KTH، وما في أوراق إضافية.
- لازم أوراقك على University Admissions تكون كاملة لحد 1 شباط 2027.

آخر موعد: 15 كانون الثاني 2027. النتائج بـ 1 نيسان 2027.',
  'منح دراسية',
  'المعهد الملكي للتكنولوجيا KTH',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-01-15',
  null,
  false, false, true,
  'https://www.kth.se/en/studies/master/kth-scholarship-1.72827',
  'https://www.kth.se/en/studies/master/kth-scholarship-1.72827',
  'KTH Royal Institute of Technology', 'https://www.kth.se/en/studies/master/kth-scholarship-1.72827',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'kth-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'kth-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'kth-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة مؤسسة هاينريش بُل للماجستير والدكتوراه في ألمانيا 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'heinrich-boell-scholarship-2027',
  'منحة مؤسسة هاينريش بُل للماجستير والدكتوراه في ألمانيا 2027',
  true,
  'مؤسسة هاينريش بُل الألمانية بتعطي منح شهرية للطلاب الدوليين اللي بدهم يدرسوا ماجستير أو دكتوراه بجامعة ألمانية، مع أولوية للدول النامية. التقديم من 15 كانون الثاني لحد 1 آذار 2027.',
  'مؤسسة هاينريش بُل (Heinrich Böll Stiftung) مؤسسة ألمانية بتدعم طلاب متفوقين وعندهم نشاط مجتمعي ومهتمين بقيم المؤسسة (البيئة، الديمقراطية، حقوق الإنسان، العدالة).

مين بقدر يقدّم؟
- ماجستير: طالب دولي خلّص شهادته الأولى برا ألمانيا، ومقدّم على ماجستير بدوام كامل (4 فصول أو أكثر) بجامعة ألمانية معترف فيها.
- دكتوراه: طالب دولي خلّص الماجستير برا ألمانيا، ومقدّم على دكتوراه بألمانيا.
- الأولوية للي من دول نامية (قائمة DAC) ومش ساكنين بألمانيا، والدول العربية النامية داخلة.

شو بتغطي؟
- منحة شهرية للمعيشة بالإضافة لبرنامج تدريب وندوات من المؤسسة. المبلغ حسب أنظمة الوزارة الألمانية ومذكور بقوائم المؤسسة.
- الجامعات الحكومية الألمانية أغلبها بلا رسوم دراسية.

الأوراق المطلوبة:
- قبول أو تسجيل بالجامعة (بقدر يجي لاحقًا، بس قبل مقابلة المرحلة الثالثة).
- تقارير توصية من أساتذة (Expert opinions).
- توصية عن نشاطك المجتمعي أو التطوعي.
- كل شي بينعبّى ببوابة المؤسسة الإلكترونية.

آخر موعد: البوابة بتفتح 15 كانون الثاني 2027 وبتسكّر 1 آذار 2027. المؤسسة كاتبة ملاحظة عن تغيير بنوع البرامج المقبولة من آذار 2027، فاقرأ الشروط بالصفحة الرسمية قبل ما تقدّم.',
  'منح دراسية',
  'مؤسسة هاينريش بُل',
  'ألمانيا',
  'FULLY_FUNDED',
  '2027-03-01',
  null,
  false, true, true,
  'https://www.boell.de/en/applying-scholarship',
  'https://www.boell.de/en/applying-scholarship',
  'Heinrich Böll Stiftung', 'https://www.boell.de/en/applying-scholarship',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'heinrich-boell-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'heinrich-boell-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'heinrich-boell-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة توينتي UTS للماجستير في هولندا 2027-2028 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'twente-uts-scholarship-2027',
  'منحة جامعة توينتي UTS للماجستير في هولندا 2027-2028',
  true,
  'جامعة توينتي الهولندية بتعطي منحة جزئية من 3,000 لـ 22,000 يورو بالسنة لطلاب الماجستير من خارج أوروبا الأوائل بدفعتهم. التقديم مفتوح لحد 1 نيسان 2027.',
  'منحة جامعة توينتي (University of Twente Scholarship - UTS) لطلاب الماجستير المتفوقين من خارج الاتحاد الأوروبي.

مين بقدر يقدّم؟
- طالب من خارج EU/EEA، عنده قبول (ولو مشروط) ببرنامج ماجستير بتوينتي بيبدأ أيلول 2027.
- من أول 5 لـ 10% بدفعتك بجامعتك.
- مستوفي شرط اللغة الإنجليزية وشروط الفيزا.
- برامج كلية ITC وطلاب الـ pre-master مش مشمولين.

شو بتغطي؟
- مبلغ من 3,000 لـ 22,000 يورو للسنة الأولى، كمساهمة بتكاليف الدراسة (منحة جزئية).
- للبرامج اللي مدتها سنتين، ممكن تاخد نفس المبلغ بالسنة الثانية إذا معدلك 7 من 10 على الأقل.

كيف تقدّم؟
- قدّم على الماجستير أولًا وخذ رقم طالب (رد القبول ممكن ياخد لحد 8 أسابيع).
- بعدين عبّي نموذج المنحة على موقع الجامعة برقم الطالب.

آخر موعد: 1 نيسان 2027 الساعة 4 العصر بتوقيت وسط أوروبا. النتائج بأول أسبوع من أيار 2027. نصيحة: قدّم على البرنامج بدري عشان يلحق يوصلك القبول.',
  'منح دراسية',
  'جامعة توينتي',
  'هولندا',
  'PARTIALLY_FUNDED',
  '2027-04-01',
  null,
  false, false, true,
  'https://www.utwente.nl/en/education/scholarship-finder/university-of-twente-scholarship',
  'https://www.utwente.nl/en/education/scholarship-finder/university-of-twente-scholarship',
  'University of Twente', 'https://www.utwente.nl/en/education/scholarship-finder/university-of-twente-scholarship',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'twente-uts-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'twente-uts-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'twente-uts-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التميّز من جامعة آلتو في فنلندا لماجستير 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'aalto-excellence-scholarship-2027',
  'منحة التميّز من جامعة آلتو في فنلندا لماجستير 2027',
  true,
  'جامعة آلتو الفنلندية بتعطي إعفاء من الرسوم الدراسية لأفضل المتقدمين من خارج أوروبا على برامج الماجستير. التقديم من خلال طلب القبول نفسه لحد 5 كانون الثاني 2027.',
  'منحة التميّز من جامعة آلتو (Aalto University Excellence Scholarship) بفنلندا، جامعة قوية بالهندسة والأعمال والفنون والتصميم.

مين بقدر يقدّم؟
- طالب من خارج الاتحاد الأوروبي/EEA وسويسرا، وبيدفع رسوم دراسية.
- مقدّم على برنامج ماجستير بآلتو للدراسة بخريف 2027.

شو بتغطي؟
- إعفاء من الرسوم الدراسية (الرسوم حوالي 15,000 لـ 20,000 يورو بالسنة حسب البرنامج).
- ما بتغطي المعيشة، ولازم يكون معك 800 يورو بالشهر على الأقل من مصادرك.
- عدد المنح محدود جدًا وبتروح لأعلى المتقدمين تقييمًا.

كيف تقدّم؟
- بنموذج طلب القبول، جاوب "نعم" على سؤال التقديم للمنحة. ما في طلب منفصل، وما بتقدر تقدّم قبل أو بعد فترة التقديم.
- قرار المنحة بيطلع مع قرار القبول.

آخر موعد: نموذج التقديم بيسكّر 5 كانون الثاني 2027 الساعة 23:59 بتوقيت فنلندا، وآخر موعد للأوراق 12 كانون الثاني 2027.',
  'منح دراسية',
  'جامعة آلتو',
  'فنلندا',
  'PARTIALLY_FUNDED',
  '2027-01-05',
  null,
  false, false, true,
  'https://www.aalto.fi/en/study-at-aalto/apply-to-masters-programmes',
  'https://www.aalto.fi/en/study-at-aalto/apply-to-masters-programmes',
  'Aalto University', 'https://www.aalto.fi/en/study-at-aalto/apply-to-masters-programmes',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'aalto-excellence-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'aalto-excellence-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'aalto-excellence-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة زمالة جامعة VU أمستردام للماجستير 2027-2028 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'vu-amsterdam-fellowship-2027',
  'منحة زمالة جامعة VU أمستردام للماجستير 2027-2028',
  true,
  'جامعة VU أمستردام بتغطي الرسوم الدراسية كاملة لطلاب ماجستير متفوقين من خارج أوروبا، وممكن تنضاف عليها NL Scholarship. آخر موعد 1 شباط 2027.',
  'برنامج زمالة جامعة VU أمستردام (VU Fellowship Programme) لطلاب الماجستير المتفوقين من خارج أوروبا.

مين بقدر يقدّم؟
- حامل جواز من خارج الاتحاد الأوروبي/EEA، ومش مؤهل للرسوم المخفضة.
- معدل بيعادل 8 من 10 بالنظام الهولندي.
- عندك قبول (مشروط أو نهائي) بماجستير بدوام كامل بالإنجليزي بـ VU بيبدأ أيلول 2027.
- ما عندك شهادة هولندية ومش مسجّل ببرنامج هولندي.

شو بتغطي؟
- الرسوم الدراسية كاملة (سنة أو سنتين حسب البرنامج، والسنة الثانية بشرط تنجح بكل ساعات السنة الأولى).
- ما بتغطي السكن والأكل والتأمين، بس ممكن تنجمع مع NL Scholarship (5,000 يورو للسنة الأولى).
- الفائزين بيصيروا سفراء للجامعة خلال دراستهم.

كيف تقدّم؟
- قدّم على الماجستير عن طريق Studielink والحساب الخاص فيك بـ VU (الجامعة بتنصح تقدّم على البرنامج قبل 1 كانون الأول).
- بعد القبول المشروط، ارفع نموذج VUFP-NLS مع كشف العلامات بملف PDF واحد من حسابك. مسموح طلب واحد لبرنامج واحد.

آخر موعد: 1 شباط 2027 الساعة 23:59 بتوقيت وسط أوروبا. النتائج بنص آذار 2027.',
  'منح دراسية',
  'جامعة VU أمستردام',
  'هولندا',
  'PARTIALLY_FUNDED',
  '2027-02-01',
  null,
  false, false, true,
  'https://vu.nl/en/education/more-about/incoming-master-scholarships?slug=vufellowship',
  'https://vu.nl/en/education/more-about/incoming-master-scholarships?slug=vufellowship',
  'Vrije Universiteit Amsterdam', 'https://vu.nl/en/education/more-about/incoming-master-scholarships?slug=vufellowship',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'vu-amsterdam-fellowship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'vu-amsterdam-fellowship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'vu-amsterdam-fellowship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة البنك الدولي واليابان (JJ/WBGSP) لماجستير التنمية 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'jj-wbgsp-world-bank-2027',
  'منحة البنك الدولي واليابان (JJ/WBGSP) لماجستير التنمية 2027',
  true,
  'منحة ممولة بالكامل من البنك الدولي والحكومة اليابانية للمهنيين من الدول النامية لدراسة ماجستير مرتبط بالتنمية برا بلدهم. الجولة الأولى من 18 كانون الثاني لحد 26 شباط 2027.',
  'برنامج منح البنك الدولي واليابان للدراسات العليا (Joint Japan/World Bank Graduate Scholarship Program) للمهنيين العاملين بمجال التنمية.

مين بقدر يقدّم؟
- مواطن دولة نامية عضو بالبنك الدولي (الدول العربية النامية داخلة، ودول الخليج عالية الدخل مش داخلة). شيك على قائمة الدول بالدليل الرسمي.
- معك بكالوريوس من 3 سنين على الأقل قبل الموعد.
- شغّال حاليًا بدوام كامل بوظيفة مدفوعة بمجال التنمية، وعندك 3 سنين خبرة تنموية على الأقل خلال آخر 6 سنين.
- عندك قبول غير مشروط (إلا بالتمويل) ببرنامج ماجستير مشارك برا بلدك.

شو بتغطي؟
- تذكرة طيران ذهاب وإياب، ومبلغ 600 دولار مع كل سفرة.
- الرسوم الدراسية والتأمين الصحي.
- راتب شهري للمعيشة حسب البلد.
- لمدة البرنامج أو سنتين، أيهما أقل.

كيف تقدّم؟
- أونلاين من صفحة البرنامج على موقع البنك الدولي خلال فترة التقديم.

آخر موعد: الجولة الأولى من 18 كانون الثاني لحد 26 شباط 2027، والجولة الثانية من 29 آذار لحد 21 أيار 2027.',
  'منح دراسية',
  'البنك الدولي وحكومة اليابان',
  'دول متعددة',
  'FULLY_FUNDED',
  '2027-02-26',
  null,
  false, true, true,
  'https://www.worldbank.org/en/programs/scholarships/jj-wbgsp',
  'https://www.worldbank.org/en/programs/scholarships/jj-wbgsp',
  'World Bank', 'https://www.worldbank.org/en/programs/scholarships/jj-wbgsp',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'jj-wbgsp-world-bank-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'jj-wbgsp-world-bank-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'jj-wbgsp-world-bank-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== زمالة فيشر الصيفية للديمقراطية والتنمية في جامعة ستانفورد 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'stanford-fisher-summer-fellows-2027',
  'زمالة فيشر الصيفية للديمقراطية والتنمية في جامعة ستانفورد 2027',
  true,
  'برنامج صيفي لمدة 3 أسابيع بجامعة ستانفورد لقادة المجتمع المدني والإصلاح من الدول اللي فيها تحوّل سياسي. ستانفورد بتغطي السكن والأكل، والطيران على المشارك. آخر موعد 12 كانون الثاني 2027.',
  'زمالة فيشر الصيفية (Fisher Family Summer Fellows Program) من مركز الديمقراطية والتنمية وسيادة القانون (CDDRL) بجامعة ستانفورد، وكان اسمها سابقًا Draper Hills.

مين بقدر يقدّم؟
- مهنيين بمنتصف مسيرتهم، عندهم 10 لـ 12 سنة خبرة بمناصب قيادية بمجالات الديمقراطية أو التنمية أو سيادة القانون.
- من دولة الديمقراطية فيها مش راسخة وساكن فيها (الدول العربية داخلة)؛ أمريكا وكندا وأستراليا واليابان ودول الاتحاد الأوروبي مش مقبولة.
- عمرك 28 سنة أو أكثر بتموز 2027، ومش مسجّل بدراسة جامعية بدوام كامل.
- إنجليزي قوي كتابة ومحادثة.

شو بتغطي؟
- ستانفورد بتغطي السكن والأكل والمواصلات المحلية خلال البرنامج.
- تذكرة الطيران عادة على المشارك، وفي صندوق سفر صغير حسب الحاجة.

الأوراق المطلوبة:
- طلب أونلاين على SlideRoom، وسيرة ذاتية (1 لـ 3 صفحات).
- 9 أجوبة قصيرة (حوالي 150 كلمة لكل وحدة)، وفيديو لحد دقيقتين.
- 2 أو 3 رسائل توصية (وحدة على الأقل من مديرك الحالي).
- عنوان وفقرة لمحاضرة قصيرة على طريقة TED.

موعد البرنامج: من 18 تموز لحد 6 آب 2027.
آخر موعد: 12 كانون الثاني 2027 الساعة 11:59 بالليل بتوقيت المحيط الهادئ (مع رسائل التوصية).',
  'زمالات',
  'جامعة ستانفورد (CDDRL)',
  'أمريكا',
  'PARTIALLY_FUNDED',
  '2027-01-12',
  null,
  false, false, true,
  'https://cddrl.fsi.stanford.edu/content/dhsfapply',
  'https://cddrl.fsi.stanford.edu/content/dhsfapply',
  'Stanford CDDRL', 'https://cddrl.fsi.stanford.edu/content/dhsfapply',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'stanford-fisher-summer-fellows-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بحث وما بعد الدكتوراه' as lvl) d
where o.slug = 'stanford-fisher-summer-fellows-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'stanford-fisher-summer-fellows-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة لينشوبينغ الدولية للماجستير في السويد 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'liu-international-scholarship-2027',
  'منحة جامعة لينشوبينغ الدولية للماجستير في السويد 2027',
  true,
  'جامعة لينشوبينغ السويدية بتخفّض الرسوم بالعادة 50% لطلاب الماجستير من خارج أوروبا المتفوقين. لازم تقدّم على البرنامج بالجولة الدولية (لحد 15 كانون الثاني 2027)، وطلب المنحة من 1 لـ 5 نيسان 2027.',
  'منحة جامعة لينشوبينغ الدولية (LiU International Scholarship) لطلاب الماجستير الدافعين للرسوم.

مين بقدر يقدّم؟
- طالب من خارج الاتحاد الأوروبي/EEA وسويسرا وبيدفع رسوم.
- مقدّم بالجولة الدولية الأولى وأوراقه كاملة بالوقت، وحاطط برنامج ماجستير دولي بلينشوبينغ أولوية أولى.
- مقبول بالبرنامج بأول إعلان نتائج (عادة آخر آذار).
- معدلك 3.5 من 4 أو ما يعادله (مثلًا 8 من 10، أو تقدير عالي).

شو بتغطي؟
- بالعادة تخفيض 50% من الرسوم، والجامعة بتقرر العدد والنسبة.
- لازم تنجح بـ 75% من مواد السنة الأولى عشان تستمر.

كيف تقدّم؟
- قدّم على البرنامج بـ universityadmissions.se قبل 15 كانون الثاني 2027 (موعد الجولة الدولية).
- بعد ما تنقبل، قدّم على المنحة من صفحتها خلال الفترة القصيرة المحددة. ما في أوراق إضافية.

آخر موعد: طلب المنحة من 1 لـ 5 نيسان 2027 الساعة 23:59 بتوقيت وسط أوروبا. المهم ما يفوتك موعد التقديم على البرنامج.',
  'منح دراسية',
  'جامعة لينشوبينغ',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-04-05',
  null,
  false, false, true,
  'https://liu.se/en/article/scholarships',
  'https://liu.se/en/article/scholarships',
  'Linköping University', 'https://liu.se/en/article/scholarships',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'liu-international-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'liu-international-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'liu-international-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة Master Mind من حكومة فلاندرز في جامعة أنتويرب ببلجيكا 2027-2028 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'antwerp-master-mind-2027',
  'منحة Master Mind من حكومة فلاندرز في جامعة أنتويرب ببلجيكا 2027-2028',
  true,
  'منحة من حكومة فلاندرز البلجيكية لطلاب ماجستير متفوقين: مبلغ 5,375 يورو ورسوم مخفضة بقيمة رسوم الطلاب الأوروبيين. آخر موعد بجامعة أنتويرب 1 شباط 2027.',
  'منح Master Mind من حكومة فلاندرز (بلجيكا)، وجامعة أنتويرب بتوزعها على 15 برنامج ماجستير عندها.

مين بقدر يقدّم؟
- كل الجنسيات (ما عدا الروسية)، بشرط شهادتك السابقة من جامعة برا منطقة فلاندرز.
- مقدّم على واحد من برامج الماجستير المشمولة بأنتويرب (منها السياسات الاقتصادية والكيمياء والفيزياء)، ومستوفي شروط القبول واللغة.
- أول ماجستير إلك، مش ماجستير ثاني بنفس المجال.

شو بتغطي؟
- مبلغ لمرة وحدة 5,375 يورو.
- بتدفع رسوم الطلاب الأوروبيين بس (حوالي 1,181 يورو بالسنة) بدل رسوم الطلاب الدوليين.
- 5 منح بالسنة بأنتويرب.

كيف تقدّم؟
- قدّم على الماجستير وارفع كل الأوراق قبل الموعد، وعلّم على خانة Master Mind بالطلب.
- لازم ترفع رسالة دافع بتشرح ليش بتستاهل المنحة، وبدونها الطلب ما بينقبل.

ملاحظة: الجامعة كاتبة إن نظام المنحة تحت مراجعة وممكن تطلع شروط جديدة بكانون الأول 2026، فشيك على الصفحة قبل ما تقدّم.

آخر موعد: 1 شباط 2027. المرشحين الأوائل بيتواصلوا معهم بأول نيسان، والنتائج بأيار.',
  'منح دراسية',
  'جامعة أنتويرب / حكومة فلاندرز',
  'بلجيكا',
  'PARTIALLY_FUNDED',
  '2027-02-01',
  null,
  false, false, true,
  'https://www.uantwerpen.be/en/study/scholarships/master-mind/',
  'https://www.uantwerpen.be/en/study/scholarships/master-mind/',
  'University of Antwerp', 'https://www.uantwerpen.be/en/study/scholarships/master-mind/',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'antwerp-master-mind-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'antwerp-master-mind-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'antwerp-master-mind-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة أماندوس لوندكفيست من جامعة آيندهوفن التقنية للماجستير 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'tue-amandus-lundqvist-2027',
  'منحة أماندوس لوندكفيست من جامعة آيندهوفن التقنية للماجستير 2027',
  true,
  'جامعة آيندهوفن التقنية TU/e بهولندا بتعطي إعفاء من الرسوم بقيمة 16,000 يورو و5,000 يورو بالسنة للمعيشة لطلاب ماجستير متفوقين. لازم طلبك يكون كامل قبل 1 شباط 2027.',
  'برنامج منح أماندوس لوندكفيست (Amandus H. Lundqvist Scholarship Program - ALSP) من جامعة آيندهوفن التقنية TU/e.

مين بقدر يقدّم؟
- أي جنسية غير هولندية، ومش مؤهل لقروض الطلاب الهولندية.
- معدلك التراكمي فوق 80% من أعلى علامة، من جامعة بكالوريوس معروفة دوليًا.
- مقبول ببرنامج ماجستير بـ TU/e وطلبك كامل قبل 1 شباط.
- مش واخد منحة كاملة من جهة ثانية، ومش طالب حالي بـ TU/e.

شو بتغطي؟
- إعفاء من الرسوم بقيمة 16,000 يورو.
- 5,000 يورو بالسنة للمعيشة (10,000 يورو على مدة الماجستير).
- الاستمرار بالسنة الثانية حسب نتائجك.

كيف تقدّم؟
- قدّم طلب كامل على برنامج الماجستير مع رسالة دافع عن خططك المهنية.
- لما تنقبل بتدخل تلقائيًا بالمنافسة على المنحة، وما في طلب منفصل.
- الجامعة بتنصح تقدّم قبل 1 كانون الثاني عشان تلحق تصلّح أي نقص.

آخر موعد: 1 شباط 2027. النتائج بين شباط وآخر أيار.',
  'منح دراسية',
  'جامعة آيندهوفن التقنية TU/e',
  'هولندا',
  'PARTIALLY_FUNDED',
  '2027-02-01',
  null,
  false, false, true,
  'https://www.tue.nl/en/education/become-a-tue-student/scholarships-and-grants/amandus-h-lundqvist-scholarship-program/',
  'https://www.tue.nl/en/education/become-a-tue-student/scholarships-and-grants/amandus-h-lundqvist-scholarship-program/',
  'Eindhoven University of Technology', 'https://www.tue.nl/en/education/become-a-tue-student/scholarships-and-grants/amandus-h-lundqvist-scholarship-program/',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'tue-amandus-lundqvist-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'tue-amandus-lundqvist-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'tue-amandus-lundqvist-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح Think Big من جامعة بريستول للماجستير للطلاب الدوليين 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bristol-think-big-pg-2027',
  'منح Think Big من جامعة بريستول للماجستير للطلاب الدوليين 2027',
  true,
  'جامعة بريستول البريطانية بتعطي منح Think Big كمساهمة بالرسوم الدراسية للطلاب الدوليين بماجستير السنة الوحدة. ما بتحتاج قبول قبل ما تقدّم. آخر موعد 19 آذار 2027.',
  'منح Think Big من جامعة بريستول (University of Bristol) للطلاب الدوليين اللي بدهم يبدأوا ماجستير بأيلول 2027.

مين بقدر يقدّم؟
- مصنّف كطالب دولي (Overseas) بالرسوم.
- مقدّم على برنامج ماجستير مؤهل لسنة وحدة (تدريسي أو بحثي) حضوري بيبدأ أيلول 2027.
- ما بتحتاج يكون معك قبول قبل ما تقدّم على المنحة.
- برامج التعليم عن بعد والدوام الجزئي مش مشمولة.

شو بتغطي؟
- مبلغ كمساهمة بالرسوم الدراسية (منحة جزئية، والمبلغ بيختلف حسب المنحة).
- نفس الطلب بيدخلك كمان على منح GREAT ومنح ثانية بالجامعة إذا كنت مؤهل.

كيف تقدّم؟
- عبّي نموذج التقديم الإلكتروني المربوط بصفحة المنحة على موقع الجامعة.

آخر موعد: 19 آذار 2027 الساعة 1 الظهر بتوقيت بريطانيا. النتائج لحد آخر أيار 2027.',
  'منح دراسية',
  'جامعة بريستول',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-03-19',
  null,
  false, false, true,
  'https://www.bristol.ac.uk/fees-funding/awards/think-big-postgraduate',
  'https://www.bristol.ac.uk/fees-funding/awards/think-big-postgraduate',
  'University of Bristol', 'https://www.bristol.ac.uk/fees-funding/awards/think-big-postgraduate',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bristol-think-big-pg-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'bristol-think-big-pg-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'bristol-think-big-pg-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة رادبود للماجستير في هولندا 2027-2028 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'radboud-scholarship-2027',
  'منحة جامعة رادبود للماجستير في هولندا 2027-2028',
  true,
  'جامعة رادبود الهولندية بتخفّض رسوم الماجستير لحوالي 2,771 يورو بس وبتغطي الفيزا والتأمين الصحي، للطلاب المتفوقين من خارج أوروبا. آخر موعد 31 كانون الثاني 2027.',
  'برنامج منح جامعة رادبود (Radboud Scholarship Programme) بمدينة نايميخن بهولندا، لطلاب الماجستير من خارج أوروبا.

مين بقدر يقدّم؟
- حامل جواز من خارج الاتحاد الأوروبي/EEA، ومش مؤهل للرسوم الأوروبية.
- معك بكالوريوس من برا هولندا، وما درست بهولندا قبل.
- مقبول بشكل كامل ببرنامج ماجستير بالإنجليزي بيبدأ 1 أيلول 2027 ومستوفي شرط اللغة.
- برامج Erasmus Mundus والبرامج المشتركة مش مشمولة.

شو بتغطي؟
- بتنزّل الرسوم لحوالي 2,771 يورو (بدل حوالي 19,000 يورو لبعض البرامج).
- بتغطي تكاليف الفيزا والإقامة والتأمين الصحي وتأمين المسؤولية.
- ما بتغطي المعيشة، بس ممكن تنجمع مع NL Scholarship. لحد 32 منحة.

الأوراق المطلوبة:
- رسالتين توصية وسيرة ذاتية، بالإضافة لرسالة الدافع (بتقدر تستخدم أوراق طلب القبول).

كيف تقدّم؟
- وأنت بتقدّم على الماجستير بنظام OSIRIS، حدد إنك بدك منحة رادبود وارفع الأوراق.

آخر موعد: تقديم الطلب لحد 31 كانون الثاني 2027 الساعة 23:59، والطلب لازم يكون كامل لحد 14 شباط 2027. القرار قبل نص نيسان 2027.',
  'منح دراسية',
  'جامعة رادبود',
  'هولندا',
  'PARTIALLY_FUNDED',
  '2027-01-31',
  null,
  false, false, true,
  'https://www.ru.nl/en/education/scholarships/radboud-scholarship-programme',
  'https://www.ru.nl/en/education/scholarships/radboud-scholarship-programme',
  'Radboud University', 'https://www.ru.nl/en/education/scholarships/radboud-scholarship-programme',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'radboud-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'radboud-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'radboud-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة Developing Solutions من جامعة نوتنغهام للماجستير 2027 (لطلاب أفريقيا) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'nottingham-developing-solutions-2027',
  'منحة Developing Solutions من جامعة نوتنغهام للماجستير 2027 (لطلاب أفريقيا)',
  true,
  'جامعة نوتنغهام البريطانية بتغطي 50% أو 100% من رسوم الماجستير لطلاب من أفريقيا (منها مصر والمغرب وتونس والجزائر والسودان وليبيا) ودول ثانية. آخر موعد 14 نيسان 2027.',
  'منحة Developing Solutions للماجستير من جامعة نوتنغهام (University of Nottingham)، لطلاب من دول نامية بدهم يساهموا بتنمية بلادهم.

مين بقدر يقدّم؟
- مواطن دولة أفريقية (كل دول أفريقيا داخلة، ومنها الدول العربية الأفريقية) أو من دول ثانية بالقائمة زي الهند وباكستان وبنغلادش.
- معك عرض قبول ببرنامج ماجستير بدوام كامل بنوتنغهام لسنة 2027/2028.

شو بتغطي؟
- 50% أو 100% من الرسوم الدراسية للماجستير، لسنة وحدة.
- ما بتنجمع مع منح ثانية من نوتنغهام.

كيف تقدّم؟
- خذ عرض قبول بالماجستير أولًا.
- بعدين قدّم على المنحة من قسم المنح بنظام NottinghamHub.
- لطلاب MRes: راسلوا الجامعة على إيميل المنح للتعليمات.

آخر موعد: الأربعاء 14 نيسان 2027. النتائج لحد آخر أيار 2027.',
  'منح دراسية',
  'جامعة نوتنغهام',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-14',
  null,
  false, false, true,
  'https://www.nottingham.ac.uk/studywithus/international-applicants/scholarships-fees-and-finance/scholarships/masters-scholarships/dev-sol-masters.aspx',
  'https://www.nottingham.ac.uk/studywithus/international-applicants/scholarships-fees-and-finance/scholarships/masters-scholarships/dev-sol-masters.aspx',
  'University of Nottingham', 'https://www.nottingham.ac.uk/studywithus/international-applicants/scholarships-fees-and-finance/scholarships/masters-scholarships/dev-sol-masters.aspx',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'nottingham-developing-solutions-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'nottingham-developing-solutions-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'nottingham-developing-solutions-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة يونشوبينغ للبكالوريوس والماجستير في السويد 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'jonkoping-university-scholarship-2027',
  'منحة جامعة يونشوبينغ للبكالوريوس والماجستير في السويد 2027',
  true,
  'جامعة يونشوبينغ السويدية بتعطي منح بتغطي من 10% لـ 30% من الرسوم للطلاب الدافعين للرسوم، حسب التفوق الأكاديمي. التقديم مفتوح لحد 2 أيار 2027.',
  'منح جامعة يونشوبينغ (Jönköping University Scholarships) للطلاب الدوليين اللي بدهم يدرسوا بكالوريوس أو ماجستير بالسويد.

مين بقدر يقدّم؟
- مواطن دولة لازم تدفع رسوم دراسية بالسويد (مش لازم تكون ساكن ببلدك).
- مقدّم على برنامج بكالوريوس أو ماجستير حضوري بالجامعة (عن طريق universityadmissions.se أو التقديم المباشر للجامعة) قبل موعد المنحة.

شو بتغطي؟
- من 10% لـ 30% من الرسوم الدراسية، حسب التفوق الأكاديمي.

الأوراق المطلوبة:
- رقم طلب التقديم على البرنامج.
- رسالة توصية بالإنجليزي (صفحة وحدة بالكثير)، وبتقدر تبعت اثنتين.
- نص قصير لحد 200 كلمة عن دراستك وخططك المهنية.
- استعمل نفس الإيميل اللي قدّمت فيه على البرنامج.

كيف تقدّم؟
- عن طريق النموذج الإلكتروني بصفحة المنح بالجامعة بس.

آخر موعد: التقديم مفتوح من 16 تشرين الأول 2026 لحد 2 أيار 2027. النتائج حوالي 5 أيار.',
  'منح دراسية',
  'جامعة يونشوبينغ',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-05-02',
  null,
  false, false, true,
  'https://ju.se/en/study-at-ju/application-and-admission/scholarships-and-funding/scholarships-from-jonkoping-university.html',
  'https://ju.se/en/study-at-ju/application-and-admission/scholarships-and-funding/scholarships-from-jonkoping-university.html',
  'Jönköping University', 'https://ju.se/en/study-at-ju/application-and-admission/scholarships-and-funding/scholarships-from-jonkoping-university.html',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'jonkoping-university-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'jonkoping-university-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'jonkoping-university-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة القيادة العالمية من جامعة غلاسكو للماجستير 2027-2028 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'glasgow-global-leadership-2027',
  'منحة القيادة العالمية من جامعة غلاسكو للماجستير 2027-2028',
  true,
  'جامعة غلاسكو الاسكتلندية بتعطي خصم 10,000 جنيه من رسوم ماجستير السنة الوحدة للطلاب الدوليين، والدول العربية كلها ضمن القائمة. التقديم مفتوح وبالدور، والموعد النهائي عادة آخر آب.',
  'منحة القيادة العالمية (Global Leadership Scholarship) من جامعة غلاسكو (University of Glasgow) للطلاب الدوليين بماجستير أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية، ومن دولة ضمن قائمة الدول المؤهلة بالصفحة (الدول العربية فيها، زي الأردن ومصر والسعودية والإمارات والعراق وفلسطين والمغرب وغيرها).
- مقدّم على ماجستير تدريسي حضوري بدوام كامل لسنة وحدة بيبدأ أيلول 2027. الدبلومات والشهادات القصيرة مش مشمولة.

شو بتغطي؟
- خصم 10,000 جنيه إسترليني من الرسوم للسنة الأولى.
- ما بتنجمع مع خصومات أو منح ثانية من الجامعة (إلا خصم الخريجين).

كيف تقدّم؟
- سجّل على بوابة المنح من زر Apply now بالصفحة وقدّم الطلب.
- المنح بتنعطى بالدور (rolling)، والقرار خلال 6 أسابيع من عرض القبول أو طلب المنحة. يعني كل ما قدّمت أبكر أحسن.

آخر موعد: الجامعة لسا ما ثبتته؛ بالعادة بيكون بآخر آب. بما إن التوزيع بالدور، قدّم بأسرع وقت.',
  'منح دراسية',
  'جامعة غلاسكو',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'مفتوحة بالدور؛ الموعد النهائي لسا ما انعلن (عادة آخر آب 2027)',
  false, false, true,
  'https://www.gla.ac.uk/scholarships/globalleadershipscholarship/',
  'https://www.gla.ac.uk/scholarships/globalleadershipscholarship/',
  'University of Glasgow', 'https://www.gla.ac.uk/scholarships/globalleadershipscholarship/',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'glasgow-global-leadership-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'glasgow-global-leadership-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'glasgow-global-leadership-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح GREAT للطلاب المصريين لدراسة الماجستير في بريطانيا 2027-2028 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'great-scholarships-egypt-2027',
  'منح GREAT للطلاب المصريين لدراسة الماجستير في بريطانيا 2027-2028',
  true,
  'منح GREAT من المجلس الثقافي البريطاني والجامعات البريطانية: 10,000 جنيه على الأقل من رسوم ماجستير السنة الوحدة للطلاب المصريين، بـ 9 جامعات منها UCL وCardiff وSurrey. المواعيد بين أيار وحزيران 2027 حسب الجامعة.',
  'منح GREAT من حملة GREAT البريطانية والمجلس الثقافي البريطاني بالتعاون مع الجامعات، ومصر من الدول المشمولة لسنة 2027-2028.

مين بقدر يقدّم؟
- مواطن مصري وساكن بمصر، معك جواز سفر مصري.
- مقدّم على ماجستير تدريسي بدوام كامل لسنة وحدة بواحدة من الجامعات المشاركة.
- كل جامعة إلها شروط إضافية (مثلًا قبول غير مشروط، خبرة أو اهتمام بالمجال، والتزام بأنشطة سفراء GREAT).

الجامعات المشاركة لمصر:
- Anglia Ruskin، Bournemouth، Cardiff، Nottingham Trent، Robert Gordon، UCL، Essex، Surrey، UWE Bristol.

شو بتغطي؟
- 10,000 جنيه إسترليني على الأقل من الرسوم الدراسية، لسنة وحدة.

كيف تقدّم؟
- قدّم على الماجستير بالجامعة اللي بدك إياها، وبعدين قدّم على منحة GREAT من صفحة الجامعة نفسها.

آخر موعد: بيختلف حسب الجامعة. مثلًا UCL لحد 6 أيار 2027 (لازم يكون معك عرض قبول)، وSurrey لحد 28 أيار 2027.',
  'منح دراسية',
  'المجلس الثقافي البريطاني والجامعات البريطانية',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'حسب الجامعة: UCL لحد 6 أيار 2027، Surrey لحد 28 أيار 2027',
  false, false, true,
  'https://study-uk.britishcouncil.org/scholarships-funding/great-scholarships/egypt',
  'https://study-uk.britishcouncil.org/scholarships-funding/great-scholarships/egypt',
  'British Council - Study UK', 'https://study-uk.britishcouncil.org/scholarships-funding/great-scholarships/egypt',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'great-scholarships-egypt-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'great-scholarships-egypt-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat) n
where o.slug = 'great-scholarships-egypt-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة رئيس جامعة ساسكس للطلاب الدوليين (ماجستير 2027) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'sussex-chancellors-international-2027',
  'منحة رئيس جامعة ساسكس للطلاب الدوليين (ماجستير 2027)',
  true,
  'جامعة ساسكس البريطانية بتعطي خصم 5,000 جنيه من رسوم الماجستير للطلاب الدوليين المتفوقين الممولين ذاتيًا. التقديم بيفتح بكانون الثاني ولحد 11 حزيران 2027.',
  'منحة رئيس الجامعة للطلاب الدوليين (Chancellor''s International Scholarship) من جامعة ساسكس (University of Sussex) لماجستير أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية (Overseas) وممول نفسه.
- معك عرض قبول (ولو مشروط) لماجستير بدوام كامل بيبدأ أيلول 2027.
- علامات عالية حسب جدول الدول بالصفحة (مثلًا لفلسطين 90%).
- بعض البرامج مستثناة (الدبلومات، كلية الطب BSMS، البرامج الأونلاين، وبرامج معينة بالتنمية والمناخ).

شو بتغطي؟
- خصم 5,000 جنيه إسترليني من الرسوم الدراسية (مش مبلغ نقدي).

كيف تقدّم؟
- بعد ما تقبل عرض الجامعة، عبّي نموذج وحدة بيدخلك كمان على منحة Sussex Progressive Futures.
- بتجاوب على 3 أسئلة: إنجازاتك الأكاديمية، شو رح تضيف للجامعة، وطموحاتك.

آخر موعد: التقديم بيفتح بكانون الثاني 2027 ولحد 11 حزيران 2027 الساعة 23:59. القرارات لحد آخر تموز.',
  'منح دراسية',
  'جامعة ساسكس',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-06-11',
  null,
  false, false, true,
  'https://www.sussex.ac.uk/study/fees-funding/masters-scholarships/view/1970-Chancellor''s-International-Scholarships',
  'https://www.sussex.ac.uk/study/fees-funding/masters-scholarships/view/1970-Chancellor''s-International-Scholarships',
  'University of Sussex', 'https://www.sussex.ac.uk/study/fees-funding/masters-scholarships/view/1970-Chancellor''s-International-Scholarships',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'sussex-chancellors-international-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'sussex-chancellors-international-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'sussex-chancellors-international-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح التميّز من جامعة إكستر للماجستير (15,000 جنيه) 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'exeter-excellence-pgt-2027',
  'منح التميّز من جامعة إكستر للماجستير (15,000 جنيه) 2027',
  true,
  'جامعة إكستر البريطانية بتعطي 150 منحة بقيمة 15,000 جنيه من رسوم السنة الأولى للماجستير للطلاب الدوليين. الجولة الأولى بتسكّر 28 كانون الثاني 2027.',
  'منح التميّز من جامعة إكستر (Exeter Excellence Scholarships) لماجستير أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية (International fee status)، وممول نفسه.
- معك عرض قبول (مشروط أو نهائي) لماجستير مؤهل بإكستر بيبدأ أيلول 2027.
- معدل يعادل الدرجة البريطانية 2:1 على الأقل.
- البرامج الأونلاين والدبلومات وبعض البرامج المحددة مش مشمولة.

شو بتغطي؟
- خصم 15,000 جنيه إسترليني من رسوم السنة الأولى.
- 150 منحة للماجستير.

كيف تقدّم؟
- قدّم على الماجستير أولًا وخذ عرض قبول.
- عبّي نموذج المنحة مع نص شخصي لحد 300 كلمة: سؤال عن طموحاتك وكيف إكستر رح تساعدك، وسؤال عن كيف رح تساهم بمجتمع الجامعة.

آخر موعد: الجولة الأولى بتسكّر 28 كانون الثاني 2027، والنتائج لحد 25 شباط 2027.',
  'منح دراسية',
  'جامعة إكستر',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-01-28',
  null,
  false, false, true,
  'https://www.exeter.ac.uk/study/funding/award/?id=5911',
  'https://www.exeter.ac.uk/study/funding/award/?id=5911',
  'University of Exeter', 'https://www.exeter.ac.uk/study/funding/award/?id=5911',
  '2026-12-15 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'exeter-excellence-pgt-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'exeter-excellence-pgt-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'exeter-excellence-pgt-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة Reach Oxford لدراسة البكالوريوس في جامعة أكسفورد 2027 (ممولة بالكامل) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'reach-oxford-2027',
  'منحة Reach Oxford لدراسة البكالوريوس في جامعة أكسفورد 2027 (ممولة بالكامل)',
  true,
  'منحة ممولة بالكامل من جامعة أكسفورد لطلاب البكالوريوس من الدول النامية، ومن ضمنها 16 دولة عربية: رسوم الدراسة ومخصص معيشة وتذكرة سفر سنويًا. آخر موعد 26 كانون الثاني 2027.',
  'منحة Reach Oxford من جامعة أكسفورد البريطانية لطلاب البكالوريوس من الدول اللي بتستقبل مساعدات تنموية رسمية (قائمة OECD DAC)، للي ظروفهم ما بتسمحلهم يدرسوا ببلدهم أو يمولوا دراستهم.

مين بقدر يقدّم؟
- مواطن من دولة مؤهلة. الدول العربية المؤهلة: الجزائر، جزر القمر، جيبوتي، مصر، العراق، الأردن، لبنان، ليبيا، موريتانيا، المغرب، الصومال، السودان، سوريا، تونس، اليمن، وفلسطين (الضفة وغزة).
- لازم تقدّم على البكالوريوس بأكسفورد وتاخد عرض قبول. الجامعة ما بتدرس طلب المنحة من غير عرض.

شو بتغطي؟
- رسوم الدراسة كاملة.
- مخصص لتكاليف المعيشة.
- تذكرة سفر ذهاب وإياب مرة بالسنة.
- لمدة البرنامج (3 أو 4 سنين).
- العدد قليل جدًا: حوالي 2 إلى 3 منح بالسنة، فالمنافسة قوية.

كيف تقدّم؟
- قدّم على البكالوريوس بأكسفورد عن طريق UCAS (موعده بيكون بتشرين الأول).
- تفاصيل طلب المنحة لدخول 2027 رح تنزل على صفحة المنحة بكانون الثاني 2027.
- الاختيار بنيسان 2027 والنتائج لحد آخر أيار 2027.

آخر موعد: 26 كانون الثاني 2027 لطلب المنحة.',
  'منح دراسية',
  'جامعة أكسفورد',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-01-26',
  null,
  false, true, true,
  'https://www.ox.ac.uk/admissions/undergraduate/fees-and-funding/oxford-support/reach-oxford-scholarship',
  'https://www.ox.ac.uk/admissions/undergraduate/fees-and-funding/oxford-support/reach-oxford-scholarship',
  'University of Oxford', 'https://www.ox.ac.uk/admissions/undergraduate/fees-and-funding/oxford-support/reach-oxford-scholarship',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'reach-oxford-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'reach-oxford-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الجزائر' as nat union all select 'جزر القمر' union all select 'جيبوتي' union all select 'مصر' union all select 'العراق' union all select 'الأردن' union all select 'لبنان' union all select 'ليبيا' union all select 'موريتانيا' union all select 'المغرب' union all select 'الصومال' union all select 'السودان' union all select 'سوريا' union all select 'تونس' union all select 'اليمن' union all select 'فلسطين') n
where o.slug = 'reach-oxford-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدكتوراه في جامعة خليفة بأبوظبي للطلاب الدوليين (خريف 2027) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'khalifa-university-phd-2027',
  'منح الدكتوراه في جامعة خليفة بأبوظبي للطلاب الدوليين (خريف 2027)',
  true,
  'جامعة خليفة بأبوظبي بتعطي طلاب الدكتوراه الدوليين منح بمستويات: أعلاها رسوم كاملة وراتب شهري 20,000 درهم (مع التزام عمل). التقديم على دكتوراه خريف 2027 لحد 1 شباط 2027.',
  'جامعة خليفة للعلوم والتكنولوجيا في أبوظبي بتقدّم منح لطلاب الدكتوراه الدوليين، والتقديم على الدكتوراه لخريف 2027 مفتوح هلأ.

مين بقدر يقدّم؟
- طالب دولي مقبول ببرنامج دكتوراه بجامعة خليفة.
- ما في طلب منحة منفصل: الأهلية بتنحدد مع القبول، وبتنوضع بمستوى (Tier) حسب تميّزك الأكاديمي وإمكانياتك البحثية.
- المقاعد محدودة، وتحقيق شروط المستوى ما بيضمن المنحة.

شو بتغطي؟
- مسار البحث (مع التزام تشتغل مع الجامعة أو جهة بتحددها بعد التخرج لمدة بتساوي مدة دراستك): المستوى الأول والثاني رسوم كاملة وراتب أساسي 20,000 درهم بالشهر (مع إضافة ممكنة)، والمستوى الثالث إعفاء 75% مع 20,000 درهم، والرابع إعفاء 50% وسكن.
- مسار الدراسة (بدون التزام عمل): المستوى الأول رسوم كاملة و4,000 درهم بالشهر وسكن، والثاني إعفاء 75% و2,000 درهم وسكن، والثالث والرابع إعفاء جزئي.
- أغلب المستويات بتشمل الكتب والتأمين الصحي ورسوم الفيزا ودعم للمؤتمرات.

الأوراق المطلوبة: طلب قبول دكتوراه كامل على بوابة الجامعة مع الشهادات والكشوفات واختبار اللغة، وحدد إنك مهتم بالمنحة بالطلب.

آخر موعد: 1 شباط 2027 لطلبات الدكتوراه (خريف 2027). طلبات الماجستير لسا ما فتحت.',
  'منح دراسية',
  'جامعة خليفة للعلوم والتكنولوجيا',
  'الإمارات',
  'FULLY_FUNDED',
  '2027-02-01',
  null,
  false, true, true,
  'https://www.ku.ac.ae/scholarship/phd-scholarship',
  'https://www.ku.ac.ae/postgraduate-admission',
  'Khalifa University', 'https://www.ku.ac.ae/scholarship/phd-scholarship',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'khalifa-university-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'khalifa-university-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'khalifa-university-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة ANSO-CAS-TWAS/UNESCO للدكتوراه في الصين 2027 (ممولة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'anso-cas-twas-unesco-phd-2027',
  'منحة ANSO-CAS-TWAS/UNESCO للدكتوراه في الصين 2027 (ممولة)',
  true,
  'منحة دكتوراه في الصين (جامعة العلوم والتكنولوجيا الصينية USTC أو جامعة الأكاديمية الصينية للعلوم UCAS) لمواطني الدول النامية: رسوم وراتب شهري 6,000 إلى 7,000 يوان لحد 4 سنين وتذكرة سفر. آخر موعد 28 شباط 2027.',
  'منحة مشتركة بين الأكاديمية الصينية للعلوم (CAS) وتحالف ANSO وأكاديمية العلوم للعالم النامي (TWAS) واليونسكو، للدكتوراه بالصين.

مين بقدر يقدّم؟
- مواطن من دولة نامية (قائمة TWAS)، ومش صيني.
- مواليد 1 كانون الثاني 1992 أو بعده، ومعك ماجستير.
- لغة إنجليزية أو صينية قوية.
- مش مسجّل دكتوراه بالصين حاليًا، وما بتشتغل بوظيفة ثانية خلال المنحة.
- بتقدّم على وحدة بس: USTC أو UCAS، مش الثنتين.

شو بتغطي؟
- إعفاء من رسوم الدراسة ورسوم التقديم.
- راتب شهري 6,000 أو 7,000 يوان (حسب اجتيازك اختبار التأهيل) لحد 48 شهر.
- تأمين صحي.
- تذكرة سفر دولية وحدة وتكلفة فيزا مرة وحدة (من TWAS/اليونسكو).
- لحد 40 منحة بالسنة، 10 منها بأولوية لأبحاث المناخ، مع أفضلية للدول الأقل نموًا وللنساء.

كيف تقدّم؟
- قدّم على بوابة القبول بـ USTC أو UCAS، واختار "CAS-ANSO Scholarship" وعلّم على خيار ANSO-CAS-TWAS/UNESCO.

آخر موعد: 28 شباط 2027 (بتوقيت بكين) للمتقدم والمعرّفين. مواعيد USTC وUCAS ممكن تختلف شوي.',
  'منح دراسية',
  'الأكاديمية الصينية للعلوم وTWAS واليونسكو',
  'الصين',
  'FULLY_FUNDED',
  '2027-02-28',
  null,
  false, false, true,
  'https://www.twas.org/opportunity/anso-cas-twasunesco-phd-scholarship',
  'https://www.twas.org/opportunity/anso-cas-twasunesco-phd-scholarship',
  'TWAS', 'https://www.twas.org/opportunity/anso-cas-twasunesco-phd-scholarship',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'anso-cas-twas-unesco-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'anso-cas-twas-unesco-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'anso-cas-twas-unesco-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة إرتيغن للدراسات العليا في الإنسانيات بجامعة أكسفورد 2027 (ممولة بالكامل) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ertegun-oxford-2027',
  'منحة إرتيغن للدراسات العليا في الإنسانيات بجامعة أكسفورد 2027 (ممولة بالكامل)',
  true,
  'منحة ممولة بالكامل للماجستير والدكتوراه بتخصصات الإنسانيات بأكسفورد، مفتوحة لكل الجنسيات: رسوم كاملة ومخصص معيشة سنوي (21,805 جنيه بـ 2026-27). آخر موعد أغلب البرامج 7 كانون الثاني 2027.',
  'منحة إرتيغن (Ertegun Graduate Scholarship) من جامعة أكسفورد للدراسات العليا بالإنسانيات.

مين بقدر يقدّم؟
- أي جنسية.
- بتبدأ برنامج دوام كامل جديد (ماجستير أو دكتوراه) بأغلب كليات الإنسانيات، وبعض برامج العلوم الاجتماعية ودراسات المناطق (مثل دراسات الشرق الأوسط والدراسات الصينية واليابانية وجنوب آسيا والآثار الكلاسيكية).
- البرامج الجزئية مش مشمولة، وما بتنجمع مع منحة ثانية.

شو بتغطي؟
- رسوم الدراسة كاملة.
- مخصص معيشة سنوي (21,805 جنيه إسترليني لسنة 2026-27).
- استخدام بيت إرتيغن (Ertegun House) ومجتمعه الأكاديمي.
- حوالي 15 منحة بالسنة من أكثر من 1500 متقدم، فالمنافسة عالية جدًا.

كيف تقدّم؟
- بنموذج طلب الدراسات العليا بأكسفورد، اختار خيار منحة إرتيغن بقسم التمويل.
- ارفع ملف PDF فيه بيان داعم بيجاوب على 3 أسئلة.
- المرشحين بيعملوا مقابلة، والعروض الأولى بتطلع لآخر آذار.

آخر موعد: موعد أكسفورد للنظر بالمنح، وهو لأغلب برامج الإنسانيات 7 كانون الثاني 2027 الساعة 12 الظهر بتوقيت بريطانيا. تأكد من موعد برنامجك بالضبط.',
  'منح دراسية',
  'جامعة أكسفورد',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-01-07',
  null,
  false, false, true,
  'https://www.ertegun.ox.ac.uk/scholarships',
  'https://www.ertegun.ox.ac.uk/scholarships',
  'Ertegun House, University of Oxford', 'https://www.ertegun.ox.ac.uk/scholarships',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ertegun-oxford-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'ertegun-oxford-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ertegun-oxford-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== زمالة EMBO لما بعد الدكتوراه في علوم الحياة (موعد 22 كانون الثاني 2027) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'embo-postdoctoral-fellowship-2027',
  'زمالة EMBO لما بعد الدكتوراه في علوم الحياة (موعد 22 كانون الثاني 2027)',
  true,
  'زمالة لحد سنتين لباحثي ما بعد الدكتوراه بعلوم الحياة اللي بدهم ينتقلوا لمختبر ببلد ثاني: راتب ومخصص انتقال ودعم للأطفال. أقرب موعد 22 كانون الثاني 2027.',
  'زمالات EMBO لما بعد الدكتوراه (EMBO Postdoctoral Fellowships) من المنظمة الأوروبية للبيولوجيا الجزيئية.

مين بقدر يقدّم؟
- حامل دكتوراه بعلوم الحياة.
- الانتقال الدولي شرط أساسي: لازم تروح على مختبر ببلد غير بلدك الحالي.
- معك منشور أو preprint بحثي كمؤلف أول.
- من دورة خريف 2027 ما رح يُسمح بإعادة التقديم، يعني فرصة وحدة لكل باحث.

شو بتغطي؟
- راتب أو مخصص شهري لحد سنتين.
- مخصص انتقال (Relocation).
- دعم للزملاء اللي عندهم أطفال.
- دورة EMBO لقيادة المختبرات وعضوية بشبكة زملاء EMBO.

الأوراق المطلوبة: مقترح بحث، سيرة ذاتية وقائمة منشورات، موافقة المختبر المستضيف (كل مختبر بيدعم مرشح واحد بالدورة)، ورسائل توصية حسب الدليل.

آخر موعد: التقديم مفتوح طول السنة، وأقرب موعد قطع 22 كانون الثاني 2027 الساعة 2 الظهر بتوقيت أوروبا الوسطى.',
  'زمالات',
  'المنظمة الأوروبية للبيولوجيا الجزيئية EMBO',
  'أوروبا ودول متعددة',
  'FULLY_FUNDED',
  '2027-01-22',
  null,
  false, false, true,
  'https://embo.org/funding/fellowships-grants-and-career-support/postdoctoral-fellowships',
  'https://embo.org/funding/fellowships-grants-and-career-support/postdoctoral-fellowships',
  'EMBO', 'https://embo.org/funding/fellowships-grants-and-career-support/postdoctoral-fellowships',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'embo-postdoctoral-fellowship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بحث وما بعد الدكتوراه' as lvl) d
where o.slug = 'embo-postdoctoral-fellowship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'embo-postdoctoral-fellowship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة نائب رئيس جامعة بانغور للطلاب الدوليين 2027 (10,000 جنيه بالسنة الأولى) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bangor-vc-intl-2027',
  'منحة نائب رئيس جامعة بانغور للطلاب الدوليين 2027 (10,000 جنيه بالسنة الأولى)',
  true,
  'جامعة بانغور بويلز بتخصم 10,000 جنيه من رسوم السنة الأولى ولحد 6,000 جنيه بالسنين اللي بعدها لطلاب بكالوريوس وماجستير دوليين متميزين، لدخول أيلول 2027. آخر موعد 28 أيار 2027.',
  'منحة نائب رئيس الجامعة (Vice-Chancellor Scholarship) من جامعة بانغور (Bangor University) في ويلز ببريطانيا، لدخول 2027.

مين بقدر يقدّم؟
- طالب دولي بيدفع رسوم دولية، ممول نفسه، وبدرس بدوام كامل بالحرم الجامعي.
- بكالوريوس: علامات A (أو ما يعادلها) بنص المواد على الأقل، مع إنجازات لا منهجية واضحة. البرامج الكاملة 3 أو 4 سنين بس.
- ماجستير: ما يعادل درجة أولى بريطانية (First Class) بالبكالوريوس، مع اهتمام واضح بالتنمية المستدامة.
- لازم يكون معك عرض قبول من بانغور قبل ما تقدّم.

شو بتغطي؟
- خصم 10,000 جنيه إسترليني من رسوم السنة الأولى، ولحد 6,000 جنيه بالسنة بالسنين اللي بعدها.
- لدخول أيلول 2027: 10 منح للبكالوريوس و10 للماجستير.

كيف تقدّم؟
- بعد عرض القبول، عبّي نموذج المنحة على صفحة الجامعة قبل الموعد.
- النتائج بتطلع بتموز 2027، وطلاب البكالوريوس لازم يختاروا بانغور كخيار أول (Firm) على UCAS.

آخر موعد: 28 أيار 2027 لدخول أيلول 2027 (وفي دفعة ماجستير لدخول أيار 2027 آخر موعدها 9 نيسان 2027).',
  'منح دراسية',
  'جامعة بانغور',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-05-28',
  null,
  false, false, true,
  'https://www.bangor.ac.uk/international/future/vice-chancellor-scholarship',
  'https://www.bangor.ac.uk/international/future/vice-chancellor-scholarship',
  'Bangor University', 'https://www.bangor.ac.uk/international/future/vice-chancellor-scholarship',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bangor-vc-intl-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'bangor-vc-intl-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'bangor-vc-intl-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الجدارة العالمية من جامعة كوين ماري لندن للماجستير 2027 (5,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'qmul-global-merit-pgt-2027',
  'منحة الجدارة العالمية من جامعة كوين ماري لندن للماجستير 2027 (5,000 جنيه)',
  true,
  'جامعة كوين ماري بلندن بتخصم 5,000 جنيه من رسوم الماجستير للطلاب الدوليين الحاصلين على تقدير 2:2 مرتفع أو ما يعادله، لدخول أيلول 2027. بتنعطى أول بأول لحد نيسان 2027.',
  'منحة Global Merit Scholarship من جامعة كوين ماري لندن (Queen Mary University of London) لطلاب الماجستير التعليمي، دخول أيلول 2027.

مين بقدر يقدّم؟
- طالب دولي (Overseas fee status) معه عرض قبول لماجستير تعليمي بدوام كامل يبدأ أيلول 2027.
- معدل بكالوريوس يعادل 2:2 مرتفع بريطاني على الأقل.
- ما معك منحة ثانية من الجامعة أو منحة بتغطي كل الرسوم (التمويل الجزئي مقبول).
- مستثنى: برامج ما قبل الماجستير، الدبلوم والشهادة، MRes، التعليم عن بعد، وبعض البرامج زي MSc Economics.

شو بتغطي؟
- خصم 5,000 جنيه إسترليني من الرسوم عند التسجيل.
- عددها مفتوح لحد نيسان 2027، وبتتوزع أول بأول.

كيف تقدّم؟
- قدّم على الماجستير وخذ عرض قبول، وبيوصلك نموذج المنحة بالإيميل.
- نفس النموذج بينظر فيك كمان لمنح Global Talent وGlobal Excellence.

آخر موعد: أول بأول لحد نيسان 2027، فقدّم بكير.',
  'منح دراسية',
  'جامعة كوين ماري لندن',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'أول بأول، وعددها مفتوح لحد نيسان 2027',
  false, false, true,
  'https://www.qmul.ac.uk/scholarships/items/global-merit-scholarship--postgraduate-taught-september-2027.html',
  'https://www.qmul.ac.uk/scholarships/items/global-merit-scholarship--postgraduate-taught-september-2027.html',
  'Queen Mary University of London', 'https://www.qmul.ac.uk/scholarships/items/global-merit-scholarship--postgraduate-taught-september-2027.html',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'qmul-global-merit-pgt-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'qmul-global-merit-pgt-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'qmul-global-merit-pgt-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح التميّز الدولية للبكالوريوس من جامعة كارديف 2027 (10,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'cardiff-ug-intl-excellence-2027',
  'منح التميّز الدولية للبكالوريوس من جامعة كارديف 2027 (10,000 جنيه)',
  true,
  'جامعة كارديف بويلز بتعطي 9 منح بقيمة 10,000 جنيه لكل وحدة لطلاب البكالوريوس الدوليين اللي بيبدؤوا خريف 2027. آخر موعد 2 نيسان 2027.',
  'منح Undergraduate International Excellence Scholarships من جامعة كارديف (Cardiff University) لدخول خريف 2027.

مين بقدر يقدّم؟
- طالب دولي حسب الرسوم، ممول نفسه (بدون تمويل خارجي غير مسترد).
- معه عرض قبول لبكالوريوس مؤهل يبدأ خريف 2027، وبيدرس بدوام كامل بحرم كارديف.
- مستثنى: طب الأسنان والطب وبرامج الرعاية الصحية.

شو بتغطي؟
- 9 منح، كل وحدة 10,000 جنيه إسترليني كخصم من الرسوم (ما في بديل نقدي، وما بتنحسب من العربون).

كيف تقدّم؟
- إذا معك عرض مؤهل بيوصلك إيميل دعوة، وبتعبي نموذج فيه سؤال واحد (300 كلمة): شو إنجازاتك اللي بتخليك تستحق المنحة؟
- إذا ما وصلتك دعوة وأنت مؤهل، راسل InternationalScholarships@cardiff.ac.uk.

آخر موعد: 2 نيسان 2027، الساعة 23:59 بتوقيت بريطانيا.',
  'منح دراسية',
  'جامعة كارديف',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-02',
  null,
  false, false, true,
  'https://www.cardiff.ac.uk/study/international/funding-and-fees/international-scholarships/undergraduate-excellence-scholarships',
  'https://www.cardiff.ac.uk/study/international/funding-and-fees/international-scholarships/undergraduate-excellence-scholarships',
  'Cardiff University', 'https://www.cardiff.ac.uk/study/international/funding-and-fees/international-scholarships/undergraduate-excellence-scholarships',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'cardiff-ug-intl-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'cardiff-ug-intl-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'cardiff-ug-intl-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح التميّز من الجامعة الأمريكية بالقاهرة للبكالوريوس خريف 2027 (لحد 100% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'auc-excellence-fall-2027',
  'منح التميّز من الجامعة الأمريكية بالقاهرة للبكالوريوس خريف 2027 (لحد 100% من الرسوم)',
  true,
  'الجامعة الأمريكية بالقاهرة (AUC) بتعطي منح تميّز من 20% لحد 100% من الرسوم للطلاب الجدد، المصريين والدوليين، لخريف 2027. الأولوية لطلبات 1 شباط 2027، وآخر موعد 1 حزيران 2027.',
  'برنامج منح التميّز (Excellence Scholarships) بالجامعة الأمريكية بالقاهرة (AUC) لطلاب البكالوريوس الجدد، دخول خريف 2027.

مين بقدر يقدّم؟
- طلاب جدد بالشهادات الوطنية والدولية، ومفتوحة للطلاب الدوليين (في فئة خاصة للتنوع الدولي International Diversity).
- العلامات هي الأساس، وطلاب الدبلومة الأمريكية بينقيّموا على SAT أو ACT.

شو بتغطي؟
- منحة التفوق الأكاديمي: من 20% لحد 100% من الرسوم.
- منح التنوع الدولي، المواهب، القيادة وخدمة المجتمع، وتخصصات الآداب الحرة: كل وحدة لحد 30%.
- ممكن تنجمع المنح لحد تغطية 100% من الرسوم.

كيف تقدّم؟
- قدّم على القبول من بوابة الجامعة، وعلّم على خانة الاهتمام بالمنح.
- فئات المواهب والقيادة بتحتاج فيديو وأوراق داعمة. تعبئة طلب التقييم المالي بتقوّي فرصتك.

آخر موعد: القبول المبكر 1 شباط 2027 (أولوية للنسب الأعلى)، والقبول العادي 1 حزيران 2027.',
  'منح دراسية',
  'الجامعة الأمريكية بالقاهرة',
  'مصر',
  'PARTIALLY_FUNDED',
  '2027-06-01',
  null,
  false, false, true,
  'https://www.aucegypt.edu/admissions/scholarships/excellence-program',
  'https://www.aucegypt.edu/admissions/scholarships/excellence-program',
  'The American University in Cairo', 'https://www.aucegypt.edu/admissions/scholarships/excellence-program',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'auc-excellence-fall-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'auc-excellence-fall-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'auc-excellence-fall-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== برنامج ماستركارد للعلماء بالجامعة الأمريكية بالقاهرة للبكالوريوس خريف 2027 (ممولة بالكامل) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'auc-mastercard-scholars-fall-2027',
  'برنامج ماستركارد للعلماء بالجامعة الأمريكية بالقاهرة للبكالوريوس خريف 2027 (ممولة بالكامل)',
  true,
  'منحة ممولة بالكامل للبكالوريوس بالجامعة الأمريكية بالقاهرة لطلاب من دول إفريقيا (منها مصر والسودان ودول المغرب العربي) عندهم حاجة مالية. الأولوية لطلبات 1 شباط 2027، وآخر موعد 1 حزيران 2027.',
  'برنامج Mastercard Foundation Scholars Program بالجامعة الأمريكية بالقاهرة (AUC)، لطلاب البكالوريوس الجدد لخريف 2027.

مين بقدر يقدّم؟
- مواطن من دولة إفريقية (بما فيها شمال إفريقيا) ومقيم بدولة إفريقية. من الدول العربية: مصر، السودان، ليبيا، تونس، الجزائر، المغرب، موريتانيا، الصومال، جيبوتي وجزر القمر.
- خريج ثانوية متفوق وعنده حاجة مالية. طلاب التحويل مش مؤهلين.

شو بتغطي؟
- الرسوم كاملة، وراتب بالفصلين، وسكن جامعي (لغير المقيمين بالقاهرة والجيزة).
- لابتوب، تأمين صحي، مواصلات، وتدريب لغة إنجليزية لبعض الطلاب.
- تذكرة طيران ذهاب وإياب كل سنة للي مش ساكنين بمصر.

كيف تقدّم؟
- قدّم على القبول بالجامعة وعلّم على خانة المنح، وعبّي طلب التقييم المالي والأوراق (إلزامي لهالبرنامج).
- للاستفسار: mastercardfdn@aucegypt.edu

آخر موعد: الأولوية لطلبات القبول المبكر حتى 1 شباط 2027، والقبول العادي لحد 1 حزيران 2027.',
  'منح دراسية',
  'الجامعة الأمريكية بالقاهرة / مؤسسة ماستركارد',
  'مصر',
  'FULLY_FUNDED',
  '2027-06-01',
  null,
  false, true, true,
  'https://www.aucegypt.edu/admissions/scholarships/donor-funded/mastercard-foundation-scholars-program',
  'https://www.aucegypt.edu/admissions/scholarships/donor-funded/mastercard-foundation-scholars-program',
  'The American University in Cairo', 'https://www.aucegypt.edu/admissions/scholarships/donor-funded/mastercard-foundation-scholars-program',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'auc-mastercard-scholars-fall-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'auc-mastercard-scholars-fall-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat union all select 'السودان' union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'auc-mastercard-scholars-fall-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدخول التلقائية للطلاب الدوليين بجامعة يورك في تورونتو 2027 (لحد 37,500 دولار كندي) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'york-canada-intl-entrance-2027',
  'منح الدخول التلقائية للطلاب الدوليين بجامعة يورك في تورونتو 2027 (لحد 37,500 دولار كندي)',
  true,
  'جامعة يورك بتورونتو بتعطي الطلاب الدوليين الجدد منح تلقائية بدون طلب حسب معدل الثانوية: لحد 37,500 دولار كندي على 4 سنين لمعدل 90% وفوق، لدخول خريف 2027.',
  'منح الدخول التلقائية للطلاب الدوليين من جامعة يورك (York University) في تورونتو، كندا، لدخول خريف 2027.

مين بقدر يستفيد؟
- طالب دولي جاي من الثانوية (أو محوّل لبعض الجوائز) ومقبول ببكالوريوس بيورك.
- ما في طلب منفصل: المنحة بتنحسب تلقائيًا من معدلك.

شو بتغطي؟ (بالدولار الكندي)
- York International Scholarship of Distinction: معدل 90% وفوق، 15,000 بالسنة الأولى و7,500 بكل سنة بعدها (لحد 37,500).
- York International Merit Award: معدل 80 لـ 89.9%، 10,000 بالسنة الأولى و5,000 بكل سنة بعدها (لحد 25,000).
- York International Entrance Award: معدل 75 لـ 79.9%، 5,000 مرة وحدة.
- الطلاب المحولين (24 ساعة وفوق ومعدل 75%): 2,500 مرة وحدة.
- للاستمرار: 24 ساعة يورك بالسنة ومعدل 7.5 (B+). تخصصات علوم الحاسوب والأمن السيبراني والهندسة غالبًا مستثناة.

كيف تقدّم؟
- قدّم على القبول بيورك لخريف 2027، والمنحة بتجيك مع العرض إذا كنت مؤهل.

آخر موعد: تلقائية مع عرض القبول، فقدّم على القبول بكير.',
  'منح دراسية',
  'جامعة يورك (كندا)',
  'كندا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول خريف 2027)',
  true, false, true,
  'https://futurestudents.yorku.ca/financing-your-degree/international-scholarships',
  'https://futurestudents.yorku.ca/financing-your-degree/international-scholarships',
  'York University', 'https://futurestudents.yorku.ca/financing-your-degree/international-scholarships',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'york-canada-intl-entrance-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'york-canada-intl-entrance-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'york-canada-intl-entrance-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدخول المتجددة من جامعة كارلتون في أوتاوا 2027-2028 (لحد 12,000 دولار كندي) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'carleton-entrance-scholarships-2027',
  'منح الدخول المتجددة من جامعة كارلتون في أوتاوا 2027-2028 (لحد 12,000 دولار كندي)',
  true,
  'جامعة كارلتون بأوتاوا بتعطي طلاب الثانوية الجدد، ومنهم الدوليين، منح دخول متجددة حسب معدل القبول: لحد 3,000 دولار كندي بالسنة (12,000 على 4 سنين) لسنة 2027-2028.',
  'منح الدخول المتجددة (Entrance Scholarships) من جامعة كارلتون (Carleton University) في أوتاوا، كندا، للسنة الدراسية 2027-2028.

مين بقدر يستفيد؟
- طلاب الثانوية الجدد اللي بيدخلوا بكالوريوس شرف 4 سنين، ومنهم طلاب الثانوية الدوليين.
- المنحة بتنعطى حسب معدل القبول.

شو بتغطي؟ (بالدولار الكندي)
- معدل 95 لـ 100%: 3,000 بالسنة (لحد 12,000).
- معدل 90 لـ 94.9%: 2,000 بالسنة (لحد 8,000).
- معدل 85 لـ 89.9%: 1,000 بالسنة (لحد 4,000).
- بتتجدد إذا حافظت على معدل سنوي 10.0 (A-).
- كمان في جائزة ترحيب للطلاب الدوليين (President''s Welcome Award) من 2,000 لـ 5,000 دولار بتنضاف فوقها حسب العلامات.

كيف تقدّم؟
- قدّم على بكالوريوس بكارلتون لخريف 2027، والمنحة بتنحسب مع عرض القبول.

آخر موعد: تلقائية مع عرض القبول.',
  'منح دراسية',
  'جامعة كارلتون',
  'كندا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول خريف 2027)',
  true, false, true,
  'https://carleton.ca/awards/entrance-scholarships/',
  'https://carleton.ca/awards/entrance-scholarships/',
  'Carleton University', 'https://carleton.ca/awards/entrance-scholarships/',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'carleton-entrance-scholarships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'carleton-entrance-scholarships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'carleton-entrance-scholarships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدخول للطلاب الدوليين بجامعة مدينة هونغ كونغ 2027 (لحد رسوم كاملة وبدل معيشة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'cityu-hk-entrance-intl-2027',
  'منح الدخول للطلاب الدوليين بجامعة مدينة هونغ كونغ 2027 (لحد رسوم كاملة وبدل معيشة)',
  true,
  'جامعة مدينة هونغ كونغ (CityU) بتنظر تلقائيًا بكل المتقدمين الدوليين للبكالوريوس لمنح من نص الرسوم لحد الرسوم كاملة مع بدل معيشة، لدخول 2027. آخر موعد عادي 15 كانون الثاني 2027.',
  'منح الدخول (Entrance Scholarships) للطلاب الدوليين بجامعة مدينة هونغ كونغ (City University of Hong Kong) لدخول البكالوريوس 2027.

مين بقدر يستفيد؟
- كل المتقدمين غير المحليين للبكالوريوس بينظر فيهم تلقائيًا، بدون طلب منفصل.

شو بتغطي؟
- المنحة العليا (Top Scholarship): 100% من الرسوم وبدل معيشة.
- منحة الرسوم الكاملة: 100% من الرسوم.
- منحة نص الرسوم: 50%.
- منحة التنوع: حوالي 30,000 دولار هونغ كونغي (3,850 دولار أمريكي) بالسنة لطلاب من جنسيات قليلة التمثيل.
- المنحة بتستمر كل سنة إذا معدلك التراكمي 2.5 وفوق.

كيف تقدّم؟
- قدّم على القبول أونلاين، والجامعة بتعالج الطلبات أول بأول.

آخر موعد: 15 كانون الثاني 2027 (الموعد العادي)، وبعض البرامج بتضل تستقبل بعده.',
  'منح دراسية',
  'جامعة مدينة هونغ كونغ',
  'هونغ كونغ',
  'PARTIALLY_FUNDED',
  '2027-01-15',
  null,
  false, false, true,
  'https://cityu.edu.hk/admo/news/2027_Flyer_INTL_Admission.pdf',
  'https://cityu.edu.hk/admo/news/2027_Flyer_INTL_Admission.pdf',
  'City University of Hong Kong', 'https://cityu.edu.hk/admo/news/2027_Flyer_INTL_Admission.pdf',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'cityu-hk-entrance-intl-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'cityu-hk-entrance-intl-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'cityu-hk-entrance-intl-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدخول بجامعة هونغ كونغ للطلاب الدوليين 2027 (لحد رسوم كاملة وسكن وبدل معيشة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'hku-entrance-scholarships-intl-2027',
  'منح الدخول بجامعة هونغ كونغ للطلاب الدوليين 2027 (لحد رسوم كاملة وسكن وبدل معيشة)',
  true,
  'جامعة هونغ كونغ (HKU) بتنظر تلقائيًا بكل المتقدمين للبكالوريوس من خارج هونغ كونغ لمنح دخول، أعلاها رسوم كاملة مع سكن وبدل معيشة، لدخول 2027. التقديم أول بأول لحد 25 آب 2027.',
  'منح الدخول (Entrance Scholarships) بجامعة هونغ كونغ (The University of Hong Kong) للمتقدمين الدوليين وغير المحليين للبكالوريوس، دخول 2027.

مين بقدر يستفيد؟
- كل المتقدمين بينظر فيهم تلقائيًا، بدون طلب منفصل، والنتيجة بتطلع مع عرض القبول.
- الاختيار حسب التفوق الأكاديمي مع النظر بالإنجازات غير الأكاديمية.

شو بتغطي؟
- أعلى الطلاب ممكن ياخدوا إعفاء كامل من الرسوم، ومنحة سكن، وبدل معيشة سنوي.
- في منح بقيم أقل حسب المنافسة.

كيف تقدّم؟
- قدّم على القبول من موقع HKU. الطلبات اللي بتوصل قبل 25 تشرين الثاني 2026 بتتقيّم أول، والباقي أول بأول.

آخر موعد: 25 آب 2027 الساعة 12 الظهر بتوقيت هونغ كونغ، بس كل ما قدّمت بكير كانت فرصتك أحسن.',
  'منح دراسية',
  'جامعة هونغ كونغ',
  'هونغ كونغ',
  'PARTIALLY_FUNDED',
  '2027-08-25',
  null,
  false, false, true,
  'https://admissions.hku.hk/sites/default/files/2026-09/HKU_General_Information_NJ_2027.pdf',
  'https://admissions.hku.hk/sites/default/files/2026-09/HKU_General_Information_NJ_2027.pdf',
  'The University of Hong Kong', 'https://admissions.hku.hk/sites/default/files/2026-09/HKU_General_Information_NJ_2027.pdf',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'hku-entrance-scholarships-intl-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'hku-entrance-scholarships-intl-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'hku-entrance-scholarships-intl-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة القبول الأكاديمية من HKUST لحملة الشهادات الدولية 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'hkust-academic-admissions-scholarship-2027',
  'منحة القبول الأكاديمية من HKUST لحملة الشهادات الدولية 2027',
  true,
  'جامعة هونغ كونغ للعلوم والتكنولوجيا (HKUST) بتنظر تلقائيًا بكل المتقدمين بشهادات دولية لمنح قبول أكاديمية لدخول البكالوريوس 2027. التقديم أول بأول لحد 30 حزيران 2027.',
  'منحة القبول الأكاديمية لحملة الشهادات الدولية (Academic Admissions Scholarship for International Qualifications) من جامعة هونغ كونغ للعلوم والتكنولوجيا (HKUST)، لدخول البكالوريوس 2027.

مين بقدر يستفيد؟
- كل المتقدمين بشهادات دولية (IB، A-Level، شهادات وطنية...) بينظر فيهم تلقائيًا للمنح الأكاديمية، بدون طلب منفصل.
- المنح غير الأكاديمية (رياضة، قيادة...) إلها طلبات خاصة.

شو بتغطي؟
- صفحة الجامعة ما بتنشر قيمة ثابتة، والمنحة بتتحدد حسب التفوق الأكاديمي.

كيف تقدّم؟
- قدّم على القبول أونلاين. الجولة ذات الأولوية خلصت 25 تشرين الثاني 2026، والتقديم بعدها أول بأول، والعروض من أواخر كانون الأول 2026.

آخر موعد: 30 حزيران 2027 لإغلاق التقديم، والأفضل تقدّم بكير.',
  'منح دراسية',
  'جامعة هونغ كونغ للعلوم والتكنولوجيا',
  'هونغ كونغ',
  'PARTIALLY_FUNDED',
  '2027-06-30',
  null,
  false, false, true,
  'https://join.hkust.edu.hk/uaas',
  'https://join.hkust.edu.hk/uaas',
  'HKUST', 'https://join.hkust.edu.hk/uaas',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'hkust-academic-admissions-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'hkust-academic-admissions-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'hkust-academic-admissions-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح القبول بالجامعة الصينية في هونغ كونغ للطلاب الدوليين 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'cuhk-admission-scholarship-intl-2027',
  'منح القبول بالجامعة الصينية في هونغ كونغ للطلاب الدوليين 2027',
  true,
  'الجامعة الصينية في هونغ كونغ (CUHK) بتنظر تلقائيًا بكل الطلاب الدوليين المقبولين بالبكالوريوس لمنح قبول، والعرض بيجي مع القبول. آخر موعد للجولة العادية 7 كانون الثاني 2027.',
  'منح القبول (Admission Scholarships) بالجامعة الصينية في هونغ كونغ (CUHK) للطلاب الدوليين، دخول البكالوريوس 2027.

مين بقدر يستفيد؟
- أي طالب دولي مقبول ببرنامج بكالوريوس بدوام كامل، بينظر فيه تلقائيًا، بدون طلب منفصل.

شو بتغطي؟
- صفحة الجامعة ما بتحدد القيم، وبتختلف حسب التفوق. عرض المنحة بيوصل مع عرض القبول.

كيف تقدّم؟
- قدّم على القبول الدولي أونلاين. جولة العرض المبكر خلصت 12 تشرين الثاني 2026.

آخر موعد: 7 كانون الثاني 2027 (الجولة العادية).',
  'منح دراسية',
  'الجامعة الصينية في هونغ كونغ',
  'هونغ كونغ',
  'PARTIALLY_FUNDED',
  '2027-01-07',
  null,
  false, false, true,
  'https://admission.cuhk.edu.hk/international/faq.html',
  'https://admission.cuhk.edu.hk/international/faq.html',
  'The Chinese University of Hong Kong', 'https://admission.cuhk.edu.hk/international/faq.html',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'cuhk-admission-scholarship-intl-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'cuhk-admission-scholarship-intl-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'cuhk-admission-scholarship-intl-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح القبول بجامعة هونغ كونغ المعمدانية للطلاب الدوليين 2027 (لحد رسوم كاملة وبدل معيشة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'hkbu-admission-scholarships-intl-2027',
  'منح القبول بجامعة هونغ كونغ المعمدانية للطلاب الدوليين 2027 (لحد رسوم كاملة وبدل معيشة)',
  true,
  'جامعة هونغ كونغ المعمدانية (HKBU) بتعطي الطلاب الدوليين الجدد منح قبول تلقائية: رسوم كاملة (240,000 دولار هونغ كونغي) مع بدل معيشة، أو رسوم كاملة، أو نصها، لدخول 2027.',
  'منح القبول (Admission Scholarships) بجامعة هونغ كونغ المعمدانية (Hong Kong Baptist University) للطلاب الدوليين غير المحليين، دخول البكالوريوس 2027.

مين بقدر يستفيد؟
- المتقدمين الدوليين (غير المحليين ومن خارج البر الصيني) للبكالوريوس.
- ما في طلب منفصل: الاختيار تنافسي حسب العلامات والمقابلة والإنجازات غير الأكاديمية.
- كمرجع: IB بحدود 37 وفوق للمنحة الكاملة و35 للنصف (بدون ضمان).

شو بتغطي؟
- المنحة الكاملة: كل الرسوم (240,000 دولار هونغ كونغي) وبدل معيشة 52,500.
- منحة إعفاء الرسوم: كل الرسوم.
- نص المنحة: 50% من المنحة الكاملة.
- بتتجدد لمدة الدراسة إذا ضلت النتائج جيدة.

كيف تقدّم؟
- قدّم على القبول. طلبات الجولة المبكرة بتنعطى عروض من أواخر كانون الأول 2026، واللي ما أخذ عرض لآخر كانون الثاني 2027 بيتقيّم مع الجولة الرئيسية.

آخر موعد: تلقائية مع طلب القبول، فقدّم بكير.',
  'منح دراسية',
  'جامعة هونغ كونغ المعمدانية',
  'هونغ كونغ',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع طلب القبول لدخول 2027 (العروض من أواخر كانون الأول 2026)',
  true, false, true,
  'https://admissions.hkbu.edu.hk/fees-and-scholarships.html',
  'https://admissions.hkbu.edu.hk/fees-and-scholarships.html',
  'Hong Kong Baptist University', 'https://admissions.hkbu.edu.hk/fees-and-scholarships.html',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'hkbu-admission-scholarships-intl-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'hkbu-admission-scholarships-intl-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'hkbu-admission-scholarships-intl-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة SMARTS-UP من جامعة باريس سيتيه للماجستير 2027-2028 (10,000 يورو) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'u-paris-smarts-up-masters-2027',
  'منحة SMARTS-UP من جامعة باريس سيتيه للماجستير 2027-2028 (10,000 يورو)',
  true,
  'جامعة باريس سيتيه بتعطي الطلاب الدوليين منحة 10,000 يورو لسنة وحدة للالتحاق بماجستير ضمن مدارسها العليا (Graduate Schools) للسنة 2027-2028. آخر موعد 15 كانون الثاني 2027.',
  'منحة التنقل الواردة SMARTS-UP من جامعة باريس سيتيه (Université Paris Cité) لطلاب الماجستير الدوليين، للسنة 2027-2028.

مين بقدر يقدّم؟
- طالب دولي بدو يلتحق ببرنامج ماجستير ضمن وحدة من المدارس العليا (Graduate Schools) بالجامعة.

شو بتغطي؟
- 10,000 يورو لسنة وحدة.
- المنحة ما بتعفي من رسوم التسجيل بالجامعة، فلازم تدفعها.

كيف تقدّم؟
- قدّم على الماجستير وعلى المنحة من صفحة النداء الرسمية على موقع الجامعة، حسب شروط كل مدرسة عليا.

آخر موعد: 15 كانون الثاني 2027، الساعة 12 الظهر بتوقيت باريس.',
  'منح دراسية',
  'جامعة باريس سيتيه',
  'فرنسا',
  'PARTIALLY_FUNDED',
  '2027-01-15',
  null,
  false, false, true,
  'https://u-paris.fr/language/en/apply-for-an-incoming-mobility-scholarship/',
  'https://u-paris.fr/language/en/apply-for-an-incoming-mobility-scholarship/',
  'Université Paris Cité', 'https://u-paris.fr/language/en/apply-for-an-incoming-mobility-scholarship/',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'u-paris-smarts-up-masters-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'u-paris-smarts-up-masters-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'u-paris-smarts-up-masters-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الجدارة للطلاب الدوليين بجامعة كوتش في إسطنبول (لحد 100% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'koc-intl-ug-merit-2027',
  'منح الجدارة للطلاب الدوليين بجامعة كوتش في إسطنبول (لحد 100% من الرسوم)',
  true,
  'جامعة كوتش بإسطنبول بتقيّم كل المتقدمين الدوليين الجدد للبكالوريوس تلقائيًا لمنحة رسوم كاملة أو جزئية (25 أو 50 أو 75%) لكل سنين الدراسة، ما عدا الطب.',
  'منح الجدارة للطلاب الدوليين (Merit Scholarships) بجامعة كوتش (Koç University) في إسطنبول، تركيا.

مين بقدر يستفيد؟
- كل المتقدمين الدوليين الجدد للبكالوريوس بينظر فيهم تلقائيًا، بدون نموذج أو فترة تقديم منفصلة.
- التقييم على كل الأوراق الأكاديمية واللامنهجية، وما في علامة بتضمن المنحة.
- مستثنى: كلية الطب (ما فيها منح للطلاب الدوليين).

شو بتغطي؟
- منحة رسوم كاملة (100%) أو جزئية (25% أو 50% أو 75%)، للرسوم بس.
- بتستمر 4 سنين البرنامج.
- حامل المنحة ما بقدر يطلب دعم ثاني من الجامعة للسكن أو الكتب أو المعيشة.

كيف تقدّم؟
- قدّم على البكالوريوس من بوابة القبول الدولي، ونتيجة المنحة بتوصل مع رسالة القبول.

آخر موعد: تلقائية مع طلب القبول، وتابع مواعيد بوابة التقديم.',
  'منح دراسية',
  'جامعة كوتش',
  'تركيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع طلب القبول (2027-2028)',
  true, false, true,
  'https://international.ku.edu.tr/undergraduate-programs/tuition-and-scholarships',
  'https://international.ku.edu.tr/undergraduate-programs/tuition-and-scholarships',
  'Koç University', 'https://international.ku.edu.tr/undergraduate-programs/tuition-and-scholarships',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'koc-intl-ug-merit-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'koc-intl-ug-merit-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'koc-intl-ug-merit-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح جامعة بيلكنت في أنقرة للطلاب الدوليين (إعفاء من 20% لحد 100% وسكن للمتفوقين) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bilkent-intl-scholarships-2027',
  'منح جامعة بيلكنت في أنقرة للطلاب الدوليين (إعفاء من 20% لحد 100% وسكن للمتفوقين)',
  true,
  'جامعة بيلكنت بأنقرة بتعطي الطلاب الدوليين الجدد إعفاء من الرسوم من 20% لحد 100% حسب العلامات، وبعض المتفوقين بياخدوا منحة سكن كمان.',
  'منح الطلاب الدوليين بجامعة بيلكنت (Bilkent University) في أنقرة، تركيا.

مين بقدر يستفيد؟
- المتقدمين الدوليين للبكالوريوس. التقييم حسب علامات الثانوية، ونتائج الامتحانات الوطنية أو الدولية، والتخصص المطلوب.

شو بتغطي؟
- إعفاء جزئي أو كامل من الرسوم على 5 مستويات: 20%، 40%، 60%، 80%، 100%.
- عدد محدود من أصحاب الإعفاء الكامل بياخدوا منحة سكن.
- المدة: لحد 4 فصول بالسنة التحضيرية للإنجليزي، ولحد 10 فصول بالبكالوريوس.
- للاستمرار: معدل سنوي 2.00 من 4 على الأقل (2.50 لمنحة السكن) والتزام بالحضور.
- وفي منحة جدارة للمتفوقين بعد الدخول (أعلى 5% بمعدل 3.30 وفوق).

كيف تقدّم؟
- قدّم على القبول الدولي من موقع الجامعة، والمنحة بتتحدد مع قرار القبول.

آخر موعد: تلقائية مع طلب القبول، وتابع مواعيد التقديم على موقع الجامعة.',
  'منح دراسية',
  'جامعة بيلكنت',
  'تركيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع طلب القبول (2027-2028)',
  true, false, true,
  'https://w3.bilkent.edu.tr/international/scholarships-for-international-students/',
  'https://w3.bilkent.edu.tr/international/scholarships-for-international-students/',
  'Bilkent University', 'https://w3.bilkent.edu.tr/international/scholarships-for-international-students/',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bilkent-intl-scholarships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'bilkent-intl-scholarships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'bilkent-intl-scholarships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح جامعة ساكسيون في هولندا للطلاب من خارج أوروبا 2027 (لحد 5,000 يورو) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'saxion-nl-talent-2027',
  'منح جامعة ساكسيون في هولندا للطلاب من خارج أوروبا 2027 (لحد 5,000 يورو)',
  true,
  'جامعة ساكسيون الهولندية بتعطي الطلاب من خارج أوروبا منحة NL بقيمة 5,000 يورو أو منحة Saxion Talent بقيمة 2,750 يورو للبدء بأيلول 2027. آخر موعد 30 نيسان 2027.',
  'منح جامعة ساكسيون للعلوم التطبيقية (Saxion University of Applied Sciences) في هولندا للطلاب من خارج الاتحاد الأوروبي، للبدء بأيلول 2027.

مين بقدر يقدّم؟
- طالب من خارج الاتحاد الأوروبي والمنطقة الاقتصادية الأوروبية.
- NL Scholarship: بكالوريوس أو ماجستير، معدل 80% وفوق وIELTS 7.0 وفوق (IELTS بس).
- Saxion Talent Scholarship: بكالوريوس بس، معدل 75% وفوق وIELTS 6.0 وفوق.

شو بتغطي؟
- NL Scholarship: 5,000 يورو.
- Saxion Talent Scholarship: 2,750 يورو.
- بتقدّم مرة وحدة وبينظروا فيك لأعلى منحة مؤهل إلها، والاختيار بالقرعة بين المؤهلين.

كيف تقدّم؟
- التقديم مفتوح من 1 تشرين الثاني 2026 من صفحة المنح على موقع الجامعة.
- النتائج بالإيميل خلال 30 يوم من الموعد.

آخر موعد: 30 نيسان 2027 الساعة 23:59 بتوقيت وسط أوروبا.',
  'منح دراسية',
  'جامعة ساكسيون للعلوم التطبيقية',
  'هولندا',
  'PARTIALLY_FUNDED',
  '2027-04-30',
  null,
  false, false, true,
  'https://www.saxion.edu/studying-in-the-netherlands/finance-your-studies/scholarships',
  'https://www.saxion.edu/studying-in-the-netherlands/finance-your-studies/scholarships',
  'Saxion University of Applied Sciences', 'https://www.saxion.edu/studying-in-the-netherlands/finance-your-studies/scholarships',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'saxion-nl-talent-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'saxion-nl-talent-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'saxion-nl-talent-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة FSV UK Scholars من جامعة تشارلز في براغ 2027-2028 (حوالي 3,000 يورو) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'cuni-fsv-uk-scholars-2027',
  'منحة FSV UK Scholars من جامعة تشارلز في براغ 2027-2028 (حوالي 3,000 يورو)',
  true,
  'كلية العلوم الاجتماعية بجامعة تشارلز في براغ بتعطي طلاب برامجها المدفوعة اللي عندهم حاجة مالية مبلغ مقطوع حوالي 75,000 كرونة تشيكية (3,000 يورو) لمصاريف المعيشة بسنة 2027-2028. آخر موعد 30 نيسان 2027.',
  'برنامج FSV UK Scholars من كلية العلوم الاجتماعية بجامعة تشارلز (Charles University) في براغ، التشيك، للسنة 2027-2028.

مين بقدر يقدّم؟
- طلاب جدد أو حاليين ببرامج الكلية المدفوعة (بالإنجليزي) ببكالوريوس (أول 3 سنين) أو ماجستير (أول سنتين).
- لازم تثبت حاجة مالية، والطلاب الجدد لازم يكونوا مقبولين نهائيًا.

شو بتغطي؟
- مبلغ مقطوع مرة وحدة حوالي 75,000 كرونة تشيكية (تقريبًا 3,000 يورو) لمصاريف المعيشة، بيندفع لحد كانون الأول 2027.
- ما في إعفاء من الرسوم، ولازم تدفع رسوم الفصل الشتوي قبل ما تستلم المبلغ.

الأوراق المطلوبة
- مقال تحفيزي لحد 1,000 كلمة بالإنجليزي.
- رسالة توصية من أكاديمي بجامعة تشارلز.

كيف تقدّم؟
- أرسل الطلب كامل على admissions@fsv.cuni.cz، والطلاب الجدد لازم يقدّموا على البرنامج ويدفعوا رسوم الطلب بنفس الموعد.

آخر موعد: 30 نيسان 2027.',
  'منح دراسية',
  'جامعة تشارلز في براغ (كلية العلوم الاجتماعية)',
  'التشيك',
  'PARTIALLY_FUNDED',
  '2027-04-30',
  null,
  false, false, true,
  'https://fsv.cuni.cz/en/study/scholarships-funding-and-fees/fsv-uk-scholars-program',
  'https://fsv.cuni.cz/en/study/scholarships-funding-and-fees/fsv-uk-scholars-program',
  'Charles University, Faculty of Social Sciences', 'https://fsv.cuni.cz/en/study/scholarships-funding-and-fees/fsv-uk-scholars-program',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'cuni-fsv-uk-scholars-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'cuni-fsv-uk-scholars-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'cuni-fsv-uk-scholars-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة World Citizen Talent من جامعة لاهاي للعلوم التطبيقية للماجستير 2027 (5,000 يورو) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'thuas-world-citizen-talent-2027',
  'منحة World Citizen Talent من جامعة لاهاي للعلوم التطبيقية للماجستير 2027 (5,000 يورو)',
  true,
  'جامعة لاهاي للعلوم التطبيقية بهولندا بتعطي لحد 3 منح بقيمة 5,000 يورو لطلاب ماجستير إدارة الأعمال والإدارة المالية والاتصال الدولي، للبدء بأيلول 2027. آخر موعد 1 أيار 2027.',
  'منحة World Citizen Talent Scholarship (WCTS) من جامعة لاهاي للعلوم التطبيقية (The Hague University of Applied Sciences) في هولندا، لطلاب الماجستير الدوليين بأيلول 2027.

مين بقدر يقدّم؟
- طالب دولي جديد مقبول بوحدة من برامج الماجستير هاي: Business Administration، Financial Management & Control، International Communication Management.

شو بتغطي؟
- مبلغ مقطوع 5,000 يورو مرة وحدة.
- لحد 3 منح بس.
- برامج ماجستير ثانية بالجامعة (زي Applied Quantum Technology وData Driven Business) مؤهلة لمنحة NL Scholarship بدلها.

كيف تقدّم؟
- قدّم على الماجستير، وبعدها قدّم على المنحة حسب التعليمات بصفحة المنح على موقع الجامعة.

آخر موعد: 1 أيار 2027.',
  'منح دراسية',
  'جامعة لاهاي للعلوم التطبيقية',
  'هولندا',
  'PARTIALLY_FUNDED',
  '2027-05-01',
  null,
  false, false, true,
  'https://www.thuas.com/professionals/study-choice/scholarships',
  'https://www.thuas.com/professionals/study-choice/scholarships',
  'The Hague University of Applied Sciences', 'https://www.thuas.com/professionals/study-choice/scholarships',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'thuas-world-citizen-talent-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'thuas-world-citizen-talent-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'thuas-world-citizen-talent-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة GIST الكورية للبكالوريوس الدولي خريف 2027 (رسوم كاملة وبدل شهري) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'gist-intl-ug-scholarship-2027',
  'منحة GIST الكورية للبكالوريوس الدولي خريف 2027 (رسوم كاملة وبدل شهري)',
  true,
  'معهد غوانغجو للعلوم والتكنولوجيا (GIST) بكوريا بيعفي كل الطلاب الدوليين بالبكالوريوس من الرسوم كاملة لمدة 8 فصول، مع بدل شهري وتذكرة طيران. التقديم لخريف 2027 لحد 29 كانون الثاني 2027.',
  'منحة البكالوريوس الدولي بمعهد غوانغجو للعلوم والتكنولوجيا (GIST) في كوريا الجنوبية، لدخول خريف 2027.

مين بقدر يقدّم؟
- خريج ثانوية (أو بيتخرج لحد 31 تموز 2027).
- ولا واحد من الأبوين بيحمل الجنسية الكورية (أو كوري الأصل درس كل مراحله برا كوريا). حاملي الجنسية الكورية مش مؤهلين.

شو بتغطي؟
- إعفاء كامل من الرسوم لكل الطلاب الدوليين، لمدة 8 فصول.
- بدل وجبات 270,000 وون بالشهر، وبدل طالب 130,000 وون (بشرط 11 ساعة وما في إنذار أكاديمي)، وبدل دولي 130,000 وون (بشرط معدل 3.0 من 4.5).
- منحة استقرار 200,000 وون مرة وحدة، وتذكرة طيران باتجاه واحد بعد أول شهر.

كيف تقدّم؟
- التقديم أونلاين ورفع الأوراق من 1 كانون الأول 2026 لحد 29 كانون الثاني 2027.
- التقييم من شباط لآذار، والنتائج متوقعة 30 نيسان 2027 بالإيميل.
- للاستفسار: uadmis@gist.ac.kr

آخر موعد: 29 كانون الثاني 2027.',
  'منح دراسية',
  'معهد غوانغجو للعلوم والتكنولوجيا (GIST)',
  'كوريا الجنوبية',
  'FULLY_FUNDED',
  '2027-01-29',
  null,
  false, true, true,
  'https://ewww.gist.ac.kr/iuadm/img/sub02/2027_Fall_Undergraduate_Admission_Guideline.pdf',
  'https://ewww.gist.ac.kr/iuadm/img/sub02/2027_Fall_Undergraduate_Admission_Guideline.pdf',
  'GIST', 'https://ewww.gist.ac.kr/iuadm/img/sub02/2027_Fall_Undergraduate_Admission_Guideline.pdf',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'gist-intl-ug-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'gist-intl-ug-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'gist-intl-ug-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة إميل بوتمي من Sciences Po للبكالوريوس 2027 (لحد إعفاء كامل من رسوم السنة الأولى) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'sciencespo-emile-boutmy-ug-2027',
  'منحة إميل بوتمي من Sciences Po للبكالوريوس 2027 (لحد إعفاء كامل من رسوم السنة الأولى)',
  true,
  'معهد Sciences Po بباريس بيعطي الطلاب من خارج أوروبا المقبولين بالبكالوريوس منحة إميل بوتمي: إعفاء كامل أو خصم 9,500 يورو من رسوم السنة الأولى. آخر موعد لطلاب الثانويات الأجنبية 13 كانون الثاني 2027.',
  'منحة إميل بوتمي (Émile Boutmy Scholarship) من معهد العلوم السياسية بباريس (Sciences Po) لطلاب البكالوريوس من خارج الاتحاد الأوروبي، دخول 2027.

مين بقدر يقدّم؟
- أول مرة بتقدّم على Sciences Po، من خارج الاتحاد الأوروبي، وعائلتك ما بتدفع ضرائب بالاتحاد الأوروبي.
- مستثنى: حاملي جنسية أوروبية مزدوجة، والسويسريين والنرويجيين، وطلاب التبادل.

شو بتغطي؟
- إعفاء كامل من الرسوم أو خصم 9,500 يورو، للسنة الأولى، وبتستمر خلال سنة الدراسة بالخارج.
- (لطلاب الماجستير في منحة 18,500 يورو بالسنة، بس مواعيدها لدخول 2027 خلصت.)

كيف تقدّم؟
- علّم على طلب المنحة بقسم "المعلومات المالية" بطلب القبول نفسه. ما بتقدر تطلبها بعد القبول، وتأجيل الدخول بيلغيها.

آخر موعد: 13 كانون الثاني 2027 لطلاب الثانويات الأجنبية (النتائج بنيسان)، و1 نيسان 2027 لطلاب الثانويات الفرنسية.',
  'منح دراسية',
  'معهد العلوم السياسية بباريس (Sciences Po)',
  'فرنسا',
  'PARTIALLY_FUNDED',
  '2027-01-13',
  null,
  false, false, true,
  'https://www.sciencespo.fr/students/en/fees-funding/bursaries-financial-aid/emile-boutmy-scholarship/',
  'https://www.sciencespo.fr/students/en/fees-funding/bursaries-financial-aid/emile-boutmy-scholarship/',
  'Sciences Po', 'https://www.sciencespo.fr/students/en/fees-funding/bursaries-financial-aid/emile-boutmy-scholarship/',
  '2026-12-24 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'sciencespo-emile-boutmy-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'sciencespo-emile-boutmy-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'sciencespo-emile-boutmy-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح جامعة هلسنكي للماجستير الدولي 2027 (إعفاء 50% أو 100% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'helsinki-scholarship-programme-2027',
  'منح جامعة هلسنكي للماجستير الدولي 2027 (إعفاء 50% أو 100% من الرسوم)',
  true,
  'جامعة هلسنكي بفنلندا بتعطي طلاب الماجستير من خارج أوروبا إعفاء 50% أو 100% من رسوم الدراسة لسنتين. التقديم من 5 لـ 19 كانون الثاني 2027 على نفس طلب القبول.',
  'برنامج منح جامعة هلسنكي (University of Helsinki Scholarship Programme) لطلاب الماجستير الدولي اللي بيبدأوا خريف 2027.

مين بقدر يقدّم؟
- طالب من خارج الاتحاد الأوروبي، ملزم بدفع رسوم الدراسة.
- مؤهل لبرنامج الماجستير، وبتقدر تحقق شروط الفيزا والإقامة.
- معدل ونتائج دراسية ممتازة.

شو بتغطي؟
- إعفاء 50% أو 100% من رسوم الدراسة (أغلب المنح 50%).
- لمدة سنتين، مع مراجعة التقدم بعد السنة الأولى (لازم 55 ساعة ECTS بالسنة على الأقل).
- ما في منح لتكاليف المعيشة.

كيف تقدّم؟
- اختار برنامج الماجستير وجهّز مرفقات الطلب.
- اطلب الإعفاء على نفس نموذج التقديم على البرنامج.
- النتيجة بتطلع مع قرار القبول.

آخر موعد: فترة التقديم من 5 لـ 19 كانون الثاني 2027 بس.',
  'منح دراسية',
  'جامعة هلسنكي',
  'فنلندا',
  'PARTIALLY_FUNDED',
  '2027-01-19',
  null,
  false, false, true,
  'https://www.helsinki.fi/en/admissions-and-education/apply-bachelors-and-masters-programmes/tuition-fees-and-scholarship-programme',
  'https://www.helsinki.fi/en/admissions-and-education/apply-bachelors-and-masters-programmes/apply-international-masters-programmes',
  'University of Helsinki', 'https://www.helsinki.fi/en/admissions-and-education/apply-bachelors-and-masters-programmes/tuition-fees-and-scholarship-programme',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'helsinki-scholarship-programme-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'helsinki-scholarship-programme-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'helsinki-scholarship-programme-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح جامعة تشالمرز السويدية للماجستير 2027 (IPOET وAvancez وAdlerbert) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'chalmers-scholarships-2027',
  'منح جامعة تشالمرز السويدية للماجستير 2027 (IPOET وAvancez وAdlerbert)',
  true,
  'جامعة تشالمرز للتكنولوجيا بالسويد بتعطي طلاب الماجستير الدافعين للرسوم 4 منح لتخفيض الرسوم. التقديم من منتصف كانون الأول 2026 لحد 1 شباط 2027.',
  'منح جامعة تشالمرز للتكنولوجيا (Chalmers University of Technology) في يوتبوري، للطلاب الجدد بالماجستير اللي بيدفعوا رسوم.

المنح المتاحة:
- منحة IPOET.
- منحة Avancez.
- منحة Adlerbert للدراسة.
- منحة US Friends of Chalmers.

مين بقدر يقدّم؟
- طالب جديد بيدفع رسوم (من خارج أوروبا)، قدّم على ماجستير بتشالمرز عبر universityadmissions.se.
- الوضع المادي ما بيأثر على الأهلية، والاختيار على أساس الجدارة.

شو بتغطي؟
- تخفيض من رسوم الدراسة، والنسبة بتختلف حسب المنحة (التفاصيل بلائحة المنح على موقع الجامعة).
- العرض بيضل سارِ لسنتين بشروط.

كيف تقدّم؟
- قدّم على البرنامج أولًا بـ universityadmissions.se (لازم رقم الطلب).
- بوابة المنح بتفتح برسالة على حسابك، وفي دليل خطوة بخطوة على صفحة الجامعة.

آخر موعد: 1 شباط 2027 (نفس موعد طلب البرنامج، مش موعد الأوراق الداعمة).',
  'منح دراسية',
  'جامعة تشالمرز للتكنولوجيا',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-02-01',
  null,
  false, false, true,
  'https://www.chalmers.se/en/education/fees-finance/Pages/scholarships.aspx',
  'https://www.chalmers.se/en/education/fees-finance/Pages/scholarships.aspx',
  'Chalmers University of Technology', 'https://www.chalmers.se/en/education/fees-finance/Pages/scholarships.aspx',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'chalmers-scholarships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'chalmers-scholarships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'chalmers-scholarships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة أكسل أدلر من جامعة يوتبوري 2027 (إعفاء من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'gothenburg-axel-adler-2027',
  'منحة أكسل أدلر من جامعة يوتبوري 2027 (إعفاء من الرسوم)',
  true,
  'جامعة يوتبوري السويدية بتعطي منحة إعفاء من رسوم الدراسة لكل برنامج ماجستير مؤهل وبعض برامج البكالوريوس. التقديم على البرنامج لحد 15 كانون الثاني 2027.',
  'منحة أكسل أدلر (Axel Adler Scholarship) من جامعة يوتبوري (University of Gothenburg) للطلاب الدافعين للرسوم، دخول خريف 2027.

مين بقدر يقدّم؟
- طالب ملزم بدفع رسوم الدراسة بالسويد.
- قدّمت على برنامج دولي حضوري بجامعة يوتبوري كخيارك الأول (البرامج الأونلاين مش مشمولة).
- برامج البكالوريوس المؤهلة محدودة (مثل هندسة البرمجيات والإدارة، علوم الحاسوب والذكاء الاصطناعي، العلاقات الدولية، الأعمال والاقتصاد).

شو بتغطي؟
- إعفاء من رسوم الدراسة للبرنامج.
- ما بتغطي المعيشة أو السفر.
- منحة وحدة لكل برنامج ماجستير مؤهل، ووحدة لكل بكالوريوس مؤهل.

كيف تقدّم؟
- قدّم على البرنامج بـ universityadmissions.se كأولوية أولى لحد 15 كانون الثاني 2027، وادفع الرسوم وارفع الأوراق لحد 1 شباط 2027.
- حوالي 10 شباط 2027 بتوصلك رسالة بالتعليمات: بتكتب سيرة ذاتية ورسالة دافع (لحد 3000 حرف لكل وحدة).
- النتائج 12 نيسان 2027 للماجستير و15 نيسان للبكالوريوس.

آخر موعد: 15 كانون الثاني 2027 لطلب البرنامج.',
  'منح دراسية',
  'جامعة يوتبوري',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-01-15',
  null,
  false, false, true,
  'https://gu.se/en/study-in-gothenburg/apply/scholarships-for-fee-paying-students/axel-adler-scholarship',
  'https://gu.se/en/study-in-gothenburg/apply/scholarships-for-fee-paying-students/axel-adler-scholarship',
  'University of Gothenburg', 'https://gu.se/en/study-in-gothenburg/apply/scholarships-for-fee-paying-students/axel-adler-scholarship',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'gothenburg-axel-adler-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'gothenburg-axel-adler-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'gothenburg-axel-adler-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة ستوكهولم للماجستير 2027 (رسوم كاملة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'stockholm-university-scholarship-2027',
  'منحة جامعة ستوكهولم للماجستير 2027 (رسوم كاملة)',
  true,
  'جامعة ستوكهولم بتغطي رسوم الدراسة كاملة لعدد من طلاب الماجستير من خارج أوروبا المقبولين بالجولة الدولية الأولى. التقديم على البرنامج لحد 15 كانون الثاني 2027.',
  'برنامج منح جامعة ستوكهولم (Stockholm University Scholarship) لطلاب الماجستير من خارج أوروبا.

مين بقدر يقدّم؟
- مواطن دولة من خارج الاتحاد الأوروبي والمنطقة الاقتصادية الأوروبية وسويسرا، وملزم بدفع الرسوم.
- مقبول ببرنامج ماجستير بجامعة ستوكهولم بالجولة الدولية الأولى (الموعد 15 كانون الثاني 2027).
- الأولوية للي حاطين جامعة ستوكهولم خيار أول على universityadmissions.se.

شو بتغطي؟
- رسوم الدراسة كاملة.
- ما بتغطي تكاليف المعيشة.

كيف تقدّم؟
- ما في طلب منفصل بالبداية: بعد ما تطلع نتائج القبول، الطلاب المؤهلين بتوصلهم استمارة إلكترونية على إيميل حسابهم بـ University Admissions.
- الاختيار على أساس التميّز الأكاديمي، والنتائج لحد آخر نيسان.

آخر موعد: 15 كانون الثاني 2027 للتقديم على البرنامج بالجولة الأولى.',
  'منح دراسية',
  'جامعة ستوكهولم',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-01-15',
  null,
  false, false, true,
  'https://www.su.se/english/education/how-to-apply/costs-fees-and-scholarships/scholarships',
  'https://www.su.se/english/education/how-to-apply/costs-fees-and-scholarships/scholarships',
  'Stockholm University', 'https://www.su.se/english/education/how-to-apply/costs-fees-and-scholarships/scholarships',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'stockholm-university-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'stockholm-university-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'stockholm-university-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة معهد كارولينسكا للماجستير العالمي 2027 (رسوم كاملة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ki-global-masters-scholarship-2027',
  'منحة معهد كارولينسكا للماجستير العالمي 2027 (رسوم كاملة)',
  true,
  'معهد كارولينسكا بالسويد (من أقوى جامعات الطب بالعالم) بيغطي رسوم الدراسة لعدد من طلاب الماجستير الدافعين للرسوم. التقديم على المنحة من 8 لـ 24 شباط 2027.',
  'منحة معهد كارولينسكا للماجستير العالمي (KI Global Master''s Scholarship) لدخول خريف 2027.

مين بقدر يقدّم؟
- طالب بيدفع رسوم طول فترة دراسته.
- قدّمت على ماجستير عالمي بمعهد كارولينسكا وحاطه خيار أول (برنامجي Molecular Techniques in Life Science وBiostatistics and Data Science مش مشمولين).
- بس المقبولين بيندرسوا.

شو بتغطي؟
- رسوم الدراسة.
- ما بتغطي المعيشة أو السكن أو السفر.
- العدد محدود (12 منحة بـ 2026).

كيف تقدّم؟
- قدّم على البرنامج بـ universityadmissions.se وحط KI أول خيار (موعد البرامج 15 كانون الثاني 2027).
- قدّم طلب المنحة مباشرة لـ KI خلال فترة التقديم (الرابط بينزل على الصفحة لما يفتح).
- الاختيار حسب تقييم السيرة الذاتية بنموذج KI، والنتائج 26 نيسان 2027.

آخر موعد: فترة طلب المنحة من 8 لـ 24 شباط 2027.',
  'منح دراسية',
  'معهد كارولينسكا',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-02-24',
  null,
  false, false, true,
  'https://education.ki.se/bachelors-masters-studies/scholarships/the-ki-global-masters-scholarships-for-fee-paying-students',
  'https://education.ki.se/bachelors-masters-studies/scholarships/the-ki-global-masters-scholarships-for-fee-paying-students',
  'Karolinska Institutet', 'https://education.ki.se/bachelors-masters-studies/scholarships/the-ki-global-masters-scholarships-for-fee-paying-students',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ki-global-masters-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'ki-global-masters-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ki-global-masters-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الجامعة السويدية للعلوم الزراعية SLU للماجستير 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'slu-scholarship-2027',
  'منحة الجامعة السويدية للعلوم الزراعية SLU للماجستير 2027',
  true,
  'الجامعة السويدية للعلوم الزراعية (SLU) بتغطي رسوم الدراسة لعدد من الطلاب الدافعين للرسوم بالماجستير. آخر موعد لطلب المنحة 28 شباط 2027.',
  'منح SLU (الجامعة السويدية للعلوم الزراعية) للطلاب الدافعين للرسوم.

مين بقدر يقدّم؟
- طالب دافع للرسوم مقبول ببرنامج ماجستير بـ SLU (أغلب البرامج مشمولة، ما عدا برامج قليلة مثل برامج إيراسموس المشتركة وSustainable Development)، أو بكالوريوس Forest and Landscape.
- حاطط برنامج SLU خيار أول لحد 1 شباط 2027 ودافع رسوم التقديم.

شو بتغطي؟
- رسوم الدراسة فقط، مش المعيشة أو السفر.
- المنافسة عالية: حوالي 1% من المتقدمين بياخدوها.

الأوراق المطلوبة: رسالة دافع وعلاماتك السابقة. ما في داعي لسيرة ذاتية أو توصيات.

كيف تقدّم؟
- بأول شباط بتوصل التعليمات للي دفعوا رسوم التقديم.
- النتائج بنص نيسان.

آخر موعد: 28 شباط 2027.',
  'منح دراسية',
  'الجامعة السويدية للعلوم الزراعية SLU',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-02-28',
  null,
  false, false, true,
  'https://www.slu.se/en/study/application-and-admission/tuition-fees-and-scholarships/scholarships/',
  'https://www.slu.se/en/study/application-and-admission/tuition-fees-and-scholarships/scholarships/',
  'SLU', 'https://www.slu.se/en/study/application-and-admission/tuition-fees-and-scholarships/scholarships/',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'slu-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'slu-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'slu-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة هالمستاد السويدية 2027 (تخفيض 25% أو 50% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'halmstad-tuition-scholarship-2027',
  'منحة جامعة هالمستاد السويدية 2027 (تخفيض 25% أو 50% من الرسوم)',
  true,
  'جامعة هالمستاد بالسويد بتعطي طلاب البكالوريوس والماجستير من خارج أوروبا تخفيض 25% أو 50% من الرسوم. طلب المنحة من 8 لـ 24 شباط 2027.',
  'منحة رسوم الدراسة من جامعة هالمستاد (Halmstad University) لخريف 2027.

مين بقدر يقدّم؟
- طالب من خارج أوروبا وسويسرا ملزم بالرسوم.
- حاطط برنامج بكالوريوس أو ماجستير بهالمستاد أولوية أولى على University Admissions، ودافع رسوم التقديم.
- الأولوية للمتقدمين من دول عدد طلابها قليل.

شو بتغطي؟
- تخفيض 25% أو 50% من رسوم الدراسة، بينخصم من الفاتورة.
- ما بتغطي المعيشة.

كيف تقدّم؟
- قدّم على البرنامج لحد 15 كانون الثاني 2027.
- بتوصلك رسالة فيها رابط استمارة المنحة، وبتحط رقم طلبك.
- الاختيار حسب علاماتك، مش الخبرة أو الوضع المادي.

آخر موعد: فترة طلب المنحة من 8 لـ 24 شباط 2027.',
  'منح دراسية',
  'جامعة هالمستاد',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-02-24',
  null,
  false, false, true,
  'https://www.hh.se/scholarships',
  'https://www.hh.se/scholarships',
  'Halmstad University', 'https://www.hh.se/scholarships',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'halmstad-tuition-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'halmstad-tuition-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'halmstad-tuition-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة Kau Global من جامعة كارلستاد السويدية للماجستير 2027 (خصم 50%) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'karlstad-kau-global-2027',
  'منحة Kau Global من جامعة كارلستاد السويدية للماجستير 2027 (خصم 50%)',
  true,
  'جامعة كارلستاد بالسويد بتعطي طلاب الماجستير من خارج أوروبا خصم 50% من رسوم الدراسة لكامل البرنامج. التقديم من 1 لـ 15 آذار 2027.',
  'منحة Kau Global Scholarship من جامعة كارلستاد (Karlstad University) لبرامج الماجستير بخريف 2027.

مين بقدر يقدّم؟
- مواطن دولة من خارج أوروبا وسويسرا.
- قدّمت على برنامج ماجستير مؤهل بكارلستاد ودفعت رسوم التقديم.
- مش مؤهل إذا عايش بالسويد أكثر من سنتين، أو معك ماجستير سويدي، أو أخذت منحة المعهد السويدي.

شو بتغطي؟
- خصم 50% من رسوم الدراسة، أول فصل وبتتمدد لكامل البرنامج إذا نتائجك منيحة.
- ما بتغطي المعيشة.

الأوراق المطلوبة: كشف علامات، سيرة ذاتية (3 صفحات بالكثير)، رسالة دافع (500 كلمة)، صورة جواز، ولحد رسالتين توصية (اختياري).

آخر موعد: من 1 لـ 15 آذار 2027 (الرابط بينزل على الصفحة 1 آذار). النتائج آخر نيسان.',
  'منح دراسية',
  'جامعة كارلستاد',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-03-15',
  null,
  false, false, true,
  'https://www.kau.se/en/kau-global-scholarship',
  'https://www.kau.se/en/kau-global-scholarship',
  'Karlstad University', 'https://www.kau.se/en/kau-global-scholarship',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'karlstad-kau-global-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'karlstad-kau-global-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'karlstad-kau-global-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة أوريبرو السويدية للماجستير 2027/28 (رسوم كاملة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'orebro-university-scholarship-2027',
  'منحة جامعة أوريبرو السويدية للماجستير 2027/28 (رسوم كاملة)',
  true,
  'جامعة أوريبرو بالسويد بتغطي رسوم الدراسة كاملة لـ 4 إلى 5 طلاب ماجستير من خارج أوروبا كل سنة. طلب المنحة من 1 لـ 13 نيسان 2027.',
  'منحة جامعة أوريبرو (Örebro University Scholarship) لسنة 2027/2028.

مين بقدر يقدّم؟
- مواطن دولة من خارج أوروبا وسويسرا، ملزم بالرسوم.
- مقبول ببرنامج ماجستير دولي بأوريبرو عن طريق universityadmissions.se وحاطها أولوية أولى (المقبولين بشروط أو على قائمة الانتظار مش مؤهلين).
- دافع رسوم التقديم لحد 1 شباط 2027.

شو بتغطي؟
- رسوم الدراسة 100%.
- ما بتغطي المعيشة.
- 4 إلى 5 طلاب بالسنة عادةً.

الأوراق المطلوبة (ملف PDF واحد لحد 4 ميغا): رسالة دافع (صفحة)، سيرة ذاتية (صفحتين)، الشهادات والكشوفات.

آخر موعد: من 1 لـ 13 نيسان 2027 الساعة 12 الظهر بتوقيت وسط أوروبا. النتائج لحد 10 أيار 2027.',
  'منح دراسية',
  'جامعة أوريبرو',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-04-13',
  null,
  false, false, true,
  'https://www.oru.se/english/study/master-students/scholarships/ORUscholarship/',
  'https://www.oru.se/english/study/master-students/scholarships/ORUscholarship/',
  'Örebro University', 'https://www.oru.se/english/study/master-students/scholarships/ORUscholarship/',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'orebro-university-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'orebro-university-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'orebro-university-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح التميّز من جامعة بوكوني الإيطالية للماجستير 2027-28 (إعفاء كامل من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bocconi-graduate-merit-awards-2027',
  'منح التميّز من جامعة بوكوني الإيطالية للماجستير 2027-28 (إعفاء كامل من الرسوم)',
  true,
  'جامعة بوكوني بميلانو بتعطي أفضل المتقدمين للماجستير (ومن ضمنهم الدوليين) إعفاء كامل من الرسوم. الجولة الثانية للتقديم لحد 26 كانون الثاني 2027 والثالثة لحد 11 آذار.',
  'منح بوكوني للتميّز للدراسات العليا (Bocconi Graduate Merit Awards) لماجستير العلوم 2027-28.

مين بقدر يقدّم؟
- متقدم للسنة الأولى بماجستير العلوم (MSc) ببوكوني. المنحة بتشمل فئة المتقدمين الدوليين.
- ما في طلب منفصل: الاختيار على أساس ملف القبول وأهمه السجل الأكاديمي.

شو بتغطي؟
- إعفاء 100% من الرسوم الدراسية العادية.
- بتتجدد للسنة الثانية إذا حققت 50 ساعة معتمدة لحد 10 أيلول 2028.
- العدد بتحدده لجنة، وأغلب المنح بتتوزع بالجولات الأولى.

كيف تقدّم؟
- قدّم على الماجستير بإحدى جولات القبول، والمنحة بتنبلغ مع نتيجة القبول.
- مواعيد الجولات للدوليين (الساعة 3 العصر بتوقيت إيطاليا): الثانية لحد 26 كانون الثاني 2027 (النتائج 4 آذار)، الثالثة لحد 11 آذار 2027، الرابعة لحد 29 نيسان 2027.

آخر موعد: 26 كانون الثاني 2027 للجولة الثانية (فرص المنح أعلى بالجولات الأبكر).',
  'منح دراسية',
  'جامعة بوكوني',
  'إيطاليا',
  'PARTIALLY_FUNDED',
  '2027-01-26',
  null,
  false, false, true,
  'https://www.unibocconi.it/en/applying-bocconi/master-science-and-ma-programs/funding/bocconi-graduate-merit-awards-ay-2027-28',
  'https://www.unibocconi.it/en/applying-bocconi/master-science-and-ma-programs/application-and-admissions/admissions',
  'Bocconi University', 'https://www.unibocconi.it/en/applying-bocconi/master-science-and-ma-programs/funding/bocconi-graduate-merit-awards-ay-2027-28',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bocconi-graduate-merit-awards-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'bocconi-graduate-merit-awards-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'bocconi-graduate-merit-awards-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة بوكوني للنساء في ماجستير العلوم والتكنولوجيا 2027-28 (إعفاء كامل) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bocconi-graduate-women-stem-2027',
  'منحة بوكوني للنساء في ماجستير العلوم والتكنولوجيا 2027-28 (إعفاء كامل)',
  true,
  'منحة من جامعة بوكوني للطالبات المتميزات من أي جنسية بماجستير STEM: إعفاء كامل من الرسوم. الجولة الثانية للتقديم لحد 26 كانون الثاني 2027.',
  'جائزة بوكوني للنساء بالدراسات العليا (Graduate Women Award) لماجستير STEM بسنة 2027-28.

مين بقدر تقدّم؟
- طالبة من أي جنسية، قدّمت على السنة الأولى بأحد برامج ماجستير STEM ببوكوني.
- الاختيار حسب السجل الأكاديمي وخبرة الدراسة أو العمل بالخارج.

شو بتغطي؟
- إعفاء 100% من الرسوم الدراسية العادية.
- بتتجدد للسنة الثانية بنفس شروط منح التميّز (50 ساعة لحد 10 أيلول 2028).

كيف تقدّمي؟
- ما في طلب منفصل: لجنة المنح بتقيّم المتقدمات، والنتيجة بتطلع مع نتيجة القبول.
- المنحة مربوطة بالجولة والبرنامج اللي انبلغت فيهم.

آخر موعد: جولات القبول للدوليين: 26 كانون الثاني 2027، ثم 11 آذار، ثم 29 نيسان 2027.',
  'منح دراسية',
  'جامعة بوكوني',
  'إيطاليا',
  'PARTIALLY_FUNDED',
  '2027-01-26',
  null,
  false, false, true,
  'https://www.unibocconi.it/en/applying-bocconi/master-science-and-ma-programs/funding/graduate-women-award-ay-2027-28',
  'https://www.unibocconi.it/en/applying-bocconi/master-science-and-ma-programs/application-and-admissions/admissions',
  'Bocconi University', 'https://www.unibocconi.it/en/applying-bocconi/master-science-and-ma-programs/funding/graduate-women-award-ay-2027-28',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bocconi-graduate-women-stem-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'bocconi-graduate-women-stem-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'bocconi-graduate-women-stem-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة بوكوني لماجستير الذكاء الاصطناعي 2027-28 (إعفاء كامل لنص الطلاب) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bocconi-ai-award-2027',
  'منحة بوكوني لماجستير الذكاء الاصطناعي 2027-28 (إعفاء كامل لنص الطلاب)',
  true,
  'جامعة بوكوني بتعطي لحد 50% من طلاب ماجستير الذكاء الاصطناعي إعفاء كامل من الرسوم، لأي جنسية. الجولة الثانية للتقديم لحد 26 كانون الثاني 2027.',
  'جائزة بوكوني للذكاء الاصطناعي (Bocconi Award for Artificial Intelligence) لماجستير العلوم بالذكاء الاصطناعي 2027-2028.

مين بقدر يقدّم؟
- طالب من أي جنسية مقبول بالسنة الأولى بماجستير الذكاء الاصطناعي.
- الاختيار حسب التميّز الأكاديمي والاهتمام القوي بالرياضيات والعلوم، بغض النظر عن الوضع المادي.

شو بتغطي؟
- إعفاء 100% من الرسوم الدراسية العادية.
- لحد 50% من الطلاب المسجلين بالبرنامج ممكن ياخدوها.
- بتتجدد للسنة الثانية إذا حققت شروط التجديد (50 ساعة لحد 10 أيلول 2028).

كيف تقدّم؟
- قدّم على ماجستير الذكاء الاصطناعي، والمنحة بتنبلغ مع نتيجة القبول.

آخر موعد: جولات القبول للدوليين: 26 كانون الثاني 2027، ثم 11 آذار، ثم 29 نيسان 2027.',
  'منح دراسية',
  'جامعة بوكوني',
  'إيطاليا',
  'PARTIALLY_FUNDED',
  '2027-01-26',
  null,
  false, false, true,
  'https://www.unibocconi.it/en/applying-bocconi/master-science-and-ma-programs/funding/bocconi-award-artificial-intelligence-2027-2028',
  'https://www.unibocconi.it/en/applying-bocconi/master-science-and-ma-programs/application-and-admissions/admissions',
  'Bocconi University', 'https://www.unibocconi.it/en/applying-bocconi/master-science-and-ma-programs/funding/bocconi-award-artificial-intelligence-2027-2028',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bocconi-ai-award-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'bocconi-ai-award-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'bocconi-ai-award-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التميّز العالمي من كلية ترينيتي دبلن للماجستير 2027/28 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'tcd-global-excellence-pg-2027',
  'منحة التميّز العالمي من كلية ترينيتي دبلن للماجستير 2027/28',
  true,
  'كلية ترينيتي دبلن بإيرلندا بتعطي طلاب الماجستير من خارج أوروبا خصم من 2,000 لـ 5,000 يورو من الرسوم. آخر موعد لإفريقيا 1 أيار 2027 ولباقي المناطق 15 حزيران.',
  'منح التميّز العالمي للدراسات العليا (Global Excellence Postgraduate Scholarships) من كلية ترينيتي دبلن (Trinity College Dublin).

مين بقدر يقدّم؟
- طالب برسوم غير أوروبية، ومعك عرض قبول لماجستير دراسي بدوام كامل بيبدأ 2027/28.
- تخصصات الأعمال والهندسة والعلوم الطبيعية وعلوم الحاسوب والإحصاء مش مشمولة.

شو بتغطي؟
- خصم لمرة وحدة من الرسوم بين 2,000 و5,000 يورو حسب المنطقة.
- المنح بتنعطى أول بأول (Rolling)، فقدّم بكير.

كيف تقدّم؟
- عبّي الاستمارة الإلكترونية (Apply Here) على صفحة المنحة: بيانات شخصية وفقرة عن كيف رح تساهم بمجتمع ترينيتي.

آخر موعد (2027): إفريقيا (ومنها دول شمال إفريقيا العربية) 1 أيار، وباقي المناطق (ومنها الشرق الأوسط) 15 حزيران، الساعة 23:59 بتوقيت غرينتش.',
  'منح دراسية',
  'كلية ترينيتي دبلن',
  'إيرلندا',
  'PARTIALLY_FUNDED',
  '2027-05-01',
  '1 أيار 2027 لإفريقيا، و15 حزيران 2027 للشرق الأوسط وباقي المناطق',
  false, false, true,
  'https://tcd.ie/study/international/scholarships/postgraduate/gexpg.php',
  'https://tcd.ie/study/international/scholarships/postgraduate/gexpg.php',
  'Trinity College Dublin', 'https://tcd.ie/study/international/scholarships/postgraduate/gexpg.php',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'tcd-global-excellence-pg-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'tcd-global-excellence-pg-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'tcd-global-excellence-pg-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة نائب رئيس جامعة سيدني للطلاب الدوليين 2027 (لحد 60,000 دولار أسترالي) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'sydney-vcis-2027',
  'منحة نائب رئيس جامعة سيدني للطلاب الدوليين 2027 (لحد 60,000 دولار أسترالي)',
  true,
  'جامعة سيدني بتعطي طلاب البكالوريوس والماجستير الدوليين منح لحد 60,000 دولار أسترالي، تلقائيًا مع عرض القبول غير المشروط. جولات فصل 2 لسنة 2027 لحد 3 أيار 2027.',
  'منح نائب رئيس الجامعة للطلاب الدوليين (Vice-Chancellor''s International Scholarships Scheme) من جامعة سيدني بأستراليا، من أقوى منح الجامعة للطلاب الدوليين.

مين بقدر يقدّم؟
- طالب دولي من أي جنسية، بادئ بكالوريوس أو ماجستير بالمقررات (Coursework) بسيدني.
- معك عرض قبول غير مشروط (Unconditional Offer) قبل تاريخ إغلاق الجولة.
- اللي معهم منحة من الحكومة الأسترالية مش مؤهلين.

شو بتغطي؟
- خمس فئات: 60,000 أو 40,000 دولار أسترالي على سنة وحدة (قسطين)، أو 20,000 أو 10,000 أو 5,000 لفصل واحد.
- اللي معه كمان Sydney International Student Award سقفه 40,000.

كيف تقدّم؟
- ما في طلب منفصل: كل طالب مؤهل معه عرض غير مشروط بالموعد بيندرس تلقائيًا، والمنح محدودة.

آخر موعد (دخول الفصل الثاني 2027): الجولة الأولى 15 شباط 2027، الثانية 22 آذار، الثالثة 3 أيار 2027. (جولات الفصل الأول 2027 سكّرت.)',
  'منح دراسية',
  'جامعة سيدني',
  'أستراليا',
  'PARTIALLY_FUNDED',
  '2027-05-03',
  null,
  false, false, true,
  'https://www.sydney.edu.au/scholarships/e/vice-chancellor-international-scholarships-scheme.html',
  'https://www.sydney.edu.au/scholarships/e/vice-chancellor-international-scholarships-scheme.html',
  'University of Sydney', 'https://www.sydney.edu.au/scholarships/e/vice-chancellor-international-scholarships-scheme.html',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'sydney-vcis-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'sydney-vcis-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'sydney-vcis-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة كيرتن للتميّز العالمي 2027 (خصم 20% من الرسوم لكل الدراسة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'curtin-global-merit-2027',
  'منحة كيرتن للتميّز العالمي 2027 (خصم 20% من الرسوم لكل الدراسة)',
  true,
  'جامعة كيرتن بأستراليا بتخصم 20% من رسوم البكالوريوس أو الماجستير للطلاب الدوليين المتميزين، تلقائيًا مع القبول. التقديم مفتوح لحد 1 تشرين الأول 2027.',
  'منحة Curtin Global Merit Scholarship من جامعة كيرتن (Curtin University) ببيرث، غرب أستراليا.

مين بقدر يقدّم؟
- طالب دولي من أي جنسية (مش أسترالي)، بيدفع الرسوم بنفسه ومش مبتعث.
- بادئ بكالوريوس أو ماجستير بالمقررات بحرم كيرتن بغرب أستراليا بـ 2027 أو 2028.
- معدلك بمستوى "امتياز" (Distinction) حسب المعدل اللي بتحدده الجامعة لكل برنامج.
- في برامج مستثناة، منها الطب وبعض برامج التمريض وعلم النفس.

شو بتغطي؟
- خصم 20% من الرسوم الدراسية لمدة البرنامج (لحد 4 سنين بكالوريوس أو سنتين ماجستير).
- ما بتغطي مصاريف المعيشة.

كيف تقدّم؟
- ما في طلب منفصل: قدّم على البرنامج مباشرة أو عن طريق وكيل معتمد، وبتوصلك رسالة المنحة مع عرض القبول. لازم تدفع العربون لتقبلها.

آخر موعد: 1 تشرين الأول 2027.',
  'منح دراسية',
  'جامعة كيرتن',
  'أستراليا',
  'PARTIALLY_FUNDED',
  '2027-10-01',
  null,
  false, false, true,
  'https://scholarships.curtin.edu.au/scholarship/?id=7986',
  'https://scholarships.curtin.edu.au/scholarship/?id=7986',
  'Curtin University', 'https://scholarships.curtin.edu.au/scholarship/?id=7986',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'curtin-global-merit-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'curtin-global-merit-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'curtin-global-merit-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة كيرتن لقادة المستقبل العالميين 2027 (10,000 دولار أسترالي) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'curtin-global-future-leaders-2027',
  'منحة كيرتن لقادة المستقبل العالميين 2027 (10,000 دولار أسترالي)',
  true,
  'جامعة كيرتن بتعطي الطلاب الدوليين الجدد 10,000 دولار أسترالي من الرسوم على دفعتين، تلقائيًا مع القبول لبرامج 2027. مفتوحة لحد 1 تشرين الأول 2027.',
  'منحة Curtin Global Future Leaders Scholarship من جامعة كيرتن (Curtin University) بأستراليا.

مين بقدر يقدّم؟
- طالب دولي من أي جنسية (مش أسترالي)، بيدفع الرسوم بنفسه ومش مبتعث.
- بادئ بكالوريوس أو ماجستير بالمقررات بحرم كيرتن بغرب أستراليا بـ 2027، ومدة الدراسة سنة ونص على الأقل.
- في برامج مستثناة (الطب والجراحة وبعض برامج التمريض والقبالة وعلم النفس).

شو بتغطي؟
- 10,000 دولار أسترالي مرة وحدة من الرسوم: 5,000 بعد أول فصل و5,000 بعد الفصل الثاني.
- خصم من الرسوم بس، ما بتنصرف كاش.

كيف تقدّم؟
- ما في طلب منفصل: قدّم على البرنامج، والجامعة بتقيّمك تلقائيًا وبتبعتلك رسالة المنحة مع العرض.

آخر موعد: 1 تشرين الأول 2027.',
  'منح دراسية',
  'جامعة كيرتن',
  'أستراليا',
  'PARTIALLY_FUNDED',
  '2027-10-01',
  null,
  false, false, true,
  'https://scholarships.curtin.edu.au/scholarship/?id=7987',
  'https://scholarships.curtin.edu.au/scholarship/?id=7987',
  'Curtin University', 'https://scholarships.curtin.edu.au/scholarship/?id=7987',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'curtin-global-future-leaders-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'curtin-global-future-leaders-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'curtin-global-future-leaders-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة أورورا للتميّز من جامعة تسمانيا 2027 (خصم 50% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'utas-aurora-excellence-2027',
  'منحة أورورا للتميّز من جامعة تسمانيا 2027 (خصم 50% من الرسوم)',
  true,
  'جامعة تسمانيا بأستراليا بتخصم 50% من الرسوم لكل مدة الدراسة للطلاب الدوليين المتميزين. دخول الفصل الثاني 2027: آخر موعد 30 نيسان 2027.',
  'منحة Tasmanian Aurora Excellence Scholarship من جامعة تسمانيا (University of Tasmania) بأستراليا.

مين بقدر يقدّم؟
- طالب دولي من أي جنسية، بادئ سنة أولى ببرنامج بكالوريوس أو ماجستير بالمقررات بدوام كامل بـ 2027.
- للمرحلة الثانوية: معدل يعادل ATAR 90 أو أكثر.
- في برامج مستثناة حسب الشروط والأحكام.

شو بتغطي؟
- خصم 50% من الرسوم الدراسية لكل مدة البرنامج.

كيف تقدّم؟
- قدّم على البرنامج، والطلاب المؤهلين بتوصلهم دعوة ورابط لطلب المنحة.
- الطلب فيه رسالة شخصية من 300 لـ 500 كلمة، والمرشحين النهائيين بيعملوا مقابلة.

آخر موعد: 30 نيسان 2027 (دخول الفصل الثاني 2027). جولة الفصل الأول سكّرت.',
  'منح دراسية',
  'جامعة تسمانيا',
  'أستراليا',
  'PARTIALLY_FUNDED',
  '2027-04-30',
  null,
  false, false, true,
  'https://www.utas.edu.au/study/scholarships-fees-and-costs/international-scholarships/tasmanian-aurora-excellence-scholarship',
  'https://www.utas.edu.au/study/scholarships-fees-and-costs/international-scholarships/tasmanian-aurora-excellence-scholarship',
  'University of Tasmania', 'https://www.utas.edu.au/study/scholarships-fees-and-costs/international-scholarships/tasmanian-aurora-excellence-scholarship',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'utas-aurora-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'utas-aurora-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'utas-aurora-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الجدارة الدولية من جامعة تسمانيا 2027 (خصم 30% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'utas-international-merit-2027',
  'منحة الجدارة الدولية من جامعة تسمانيا 2027 (خصم 30% من الرسوم)',
  true,
  'جامعة تسمانيا بتخصم 30% من الرسوم لكل مدة الدراسة للطلاب الدوليين اللي بحققوا الحد الأدنى الأكاديمي، تلقائيًا مع طلب القبول.',
  'منحة Tasmanian International Merit Scholarship من جامعة تسمانيا (University of Tasmania) بأستراليا، حسب شروط وأحكام 2027.

مين بقدر يقدّم؟
- طالب مصنّف دولي حسب قواعد الجامعة، من أي جنسية.
- محقق الحد الأدنى الأكاديمي، ومسجّل بدوام كامل ببرنامج بكالوريوس أو ماجستير بالمقررات مؤهل.
- ما معك منحة ثانية من الجامعة ولا ابتعاث خارجي.

شو بتغطي؟
- خصم 30% من الرسوم الدراسية لكل مدة البرنامج.

كيف تقدّم؟
- ما في طلب منفصل: بتنقيّم تلقائيًا لما تقدّم طلب القبول كطالب دولي، والنتيجة بتوصلك برسالة العرض.

آخر موعد: ما في موعد منفصل، بتنعطى مع عروض القبول لدخول 2027.',
  'منح دراسية',
  'جامعة تسمانيا',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027)',
  true, false, true,
  'https://www.utas.edu.au/study/scholarships-fees-and-costs/international-scholarships/tasmanian-international-merit-scholarship',
  'https://www.utas.edu.au/study/scholarships-fees-and-costs/international-scholarships/tasmanian-international-merit-scholarship',
  'University of Tasmania', 'https://www.utas.edu.au/study/scholarships-fees-and-costs/international-scholarships/tasmanian-international-merit-scholarship',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'utas-international-merit-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'utas-international-merit-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'utas-international-merit-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الجدارة الأكاديمية من جامعة RMIT لطلاب أفريقيا (خصم 20%) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'rmit-academic-merit-africa-2027',
  'منحة الجدارة الأكاديمية من جامعة RMIT لطلاب أفريقيا (خصم 20%)',
  true,
  'جامعة RMIT بملبورن بتخصم 20% من الرسوم لكل مدة الدراسة لمواطني الدول الأفريقية، ومنها الدول العربية بشمال أفريقيا. تلقائية مع العرض، والأولوية للأسبق.',
  'منحة Academic Merit Scholarship for Africa من جامعة RMIT بملبورن، أستراليا، للعروض اللي بتبدأ من 2026 وبعدها.

مين بقدر يقدّم؟
- مواطن دولة أفريقية، ومنها: مصر، ليبيا، تونس، الجزائر، المغرب، موريتانيا، السودان، الصومال، جيبوتي، جزر القمر.
- مقدّم على برنامج مؤهل: بكالوريوس، دبلوم عالي، أو ماجستير بالمقررات (وكمان برامج مهنية ودرجات مشاركة).
- برامج الطيران للطيارين مستثناة.

شو بتغطي؟
- خصم 20% من الرسوم الدراسية لكل مدة البرنامج.

كيف تقدّم؟
- ما في طلب منفصل: قدّم على البرنامج، والمنحة بتنكتب بعرض القبول.
- المنح محدودة وبالأسبقية: لازم تقبل العرض وتدفع العربون خلال 14 يوم من تاريخ رسالة العرض.

آخر موعد: ما في موعد ثابت، بس المنح بتخلص بالأسبقية، فقدّم بكير.',
  'منح دراسية',
  'جامعة RMIT',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول وبالأسبقية',
  true, false, true,
  'https://www.rmit.edu.au/scholarships/international-scholarships/academic-merit-scholarship-africa',
  'https://www.rmit.edu.au/scholarships/international-scholarships/academic-merit-scholarship-africa',
  'RMIT University', 'https://www.rmit.edu.au/scholarships/international-scholarships/academic-merit-scholarship-africa',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'rmit-academic-merit-africa-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'rmit-academic-merit-africa-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الجزائر' as nat union all select 'جزر القمر' union all select 'جيبوتي' union all select 'مصر' union all select 'ليبيا' union all select 'موريتانيا' union all select 'المغرب' union all select 'الصومال' union all select 'السودان' union all select 'تونس') n
where o.slug = 'rmit-academic-merit-africa-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة Transform Together من جامعة شيفيلد هالام 2027 (إعفاء 50% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'shu-transform-together-2027',
  'منحة Transform Together من جامعة شيفيلد هالام 2027 (إعفاء 50% من الرسوم)',
  true,
  'جامعة شيفيلد هالام البريطانية بتعفي الطلاب الدوليين الممولين ذاتيًا من 50% من الرسوم لدخول أيلول 2027. آخر موعد لطلب المنحة 31 أيار 2027.',
  'منحة Transform Together من جامعة شيفيلد هالام (Sheffield Hallam University) ببريطانيا، لدخول أيلول 2027.

مين بقدر يقدّم؟
- طالب دولي برسوم دولية، وممول نفسه (العيلة أو الأصحاب بقدروا يدفعوا).
- معك عرض لمقعد بدوام كامل يبدأ أيلول 2027، وقادر تغطي باقي الرسوم.
- للماجستير: درجة 2:1 أو ما يعادلها، وأول مرة بتدرس دراسات عليا.
- مش مسموح لبرامج التأسيس ولا لطلاب الجامعات الشريكة برا بريطانيا.

شو بتغطي؟
- إعفاء 50% من الرسوم الدراسية: للماجستير على البرنامج، وللبكالوريوس على السنة الأولى بس.
- خصم من الرسوم، مش مبلغ نقدي.

الأوراق المطلوبة:
- نموذج المنحة أونلاين مع رقم الطالب (SI) المكوّن من 8 خانات.
- كشف العلامات بتبعته على globalscholarshiptranscripts@shu.ac.uk.

آخر موعد: 31 أيار 2027 (وينصح تقبل عرض البرنامج قبله).',
  'منح دراسية',
  'جامعة شيفيلد هالام',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-05-31',
  null,
  false, false, true,
  'https://www.shu.ac.uk/international/fees-scholarships-and-discounts/scholarships-discounts-and-bursaries/transform-together-scholarships',
  'https://www.shu.ac.uk/international/fees-scholarships-and-discounts/scholarships-discounts-and-bursaries/transform-together-scholarships',
  'Sheffield Hallam University', 'https://www.shu.ac.uk/international/fees-scholarships-and-discounts/scholarships-discounts-and-bursaries/transform-together-scholarships',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'shu-transform-together-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'shu-transform-together-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'shu-transform-together-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة KAIST للبكالوريوس للطلاب الدوليين في كوريا 2027 (رسوم كاملة وراتب شهري) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'kaist-international-ug-2027',
  'منحة KAIST للبكالوريوس للطلاب الدوليين في كوريا 2027 (رسوم كاملة وراتب شهري)',
  true,
  'معهد KAIST الكوري بيعفي الطلاب الدوليين المقبولين من رسوم 8 فصول ويعطيهم 350,000 وون بالشهر وتأمين صحي. القبول العادي لخريف 2027 لحد 14 كانون الثاني 2027.',
  'منحة KAIST Scholarship للطلاب الدوليين ببرامج البكالوريوس بمعهد كوريا المتقدم للعلوم والتكنولوجيا (KAIST)، من أقوى الجامعات التقنية بآسيا.

مين بقدر يقدّم؟
- حامل جنسية أجنبية (مش كوري ولا مزدوج الجنسية).
- خريج ثانوية أو بسنته الأخيرة، ومقدّم على القبول العادي لدخول خريف 2027.

شو بتغطي؟
- إعفاء كامل من الرسوم لـ 8 فصول دراسية.
- 350,000 وون كوري بالشهر للمعيشة.
- تأمين صحي.
- لازم تحافظ على معدل فوق 2.7 من 4.3 بعد السنة الأولى.

كيف تقدّم؟
- ما في طلب منفصل: علّم على خيار "KAIST scholarship" بقسم الموارد المالية بطلب القبول على admission.kaist.ac.kr، والطلب بينراجع مع القبول.

آخر موعد: 14 كانون الثاني 2027 الساعة 6 المسا بتوقيت كوريا (القبول العادي، والنتائج 25 آذار 2027).',
  'منح دراسية',
  'معهد KAIST',
  'كوريا الجنوبية',
  'FULLY_FUNDED',
  '2027-01-14',
  null,
  false, true, true,
  'https://admission.kaist.ac.kr/intl-undergraduate/support/scholarships',
  'https://admission.kaist.ac.kr/intl-undergraduate/application',
  'KAIST', 'https://admission.kaist.ac.kr/intl-undergraduate/support/scholarships',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'kaist-international-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'kaist-international-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'kaist-international-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جورج سوينبرن للتميّز الدولي 2027 (خصم 30% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'swinburne-george-swinburne-excellence-2027',
  'منحة جورج سوينبرن للتميّز الدولي 2027 (خصم 30% من الرسوم)',
  true,
  'جامعة سوينبرن بملبورن بتخصم 30% من الرسوم لكل مدة الدراسة للطلاب الدوليين الجدد بحرم هوثورن، تلقائيًا مع القبول. مفتوحة لحد 31 كانون الأول 2027.',
  'منحة George Swinburne International Excellence Scholarship من جامعة سوينبرن للتكنولوجيا (Swinburne University of Technology) بملبورن، أستراليا.

مين بقدر يقدّم؟
- طالب دولي من أي جنسية (مش أسترالي ولا نيوزيلندي ولا مقيم دائم).
- بادئ أول مرة بحرم هوثورن (Hawthorn) بـ 2027، ببرنامج بكالوريوس أو ماجستير بالمقررات.
- الاختيار حسب علاماتك السابقة، بدون أوراق إضافية.
- مستثنى: الطيران، ماجستير العلاج الطبيعي والوظيفي، الماجستير البحثي والدكتوراه.

شو بتغطي؟
- خصم 30% من الرسوم الدراسية لمدة البرنامج المعيارية.

كيف تقدّم؟
- ما في طلب منفصل: بتندرس تلقائيًا لما تقدّم على برنامج مؤهل، والنتيجة برسالة العرض. العدد محدود فقدّم بكير.

آخر موعد: 31 كانون الأول 2027.',
  'منح دراسية',
  'جامعة سوينبرن للتكنولوجيا',
  'أستراليا',
  'PARTIALLY_FUNDED',
  '2027-12-31',
  null,
  false, false, true,
  'https://www.swinburne.edu.au/courses/scholarships/george-swinburne-international-excellence-scholarship',
  'https://www.swinburne.edu.au/courses/scholarships/george-swinburne-international-excellence-scholarship',
  'Swinburne University of Technology', 'https://www.swinburne.edu.au/courses/scholarships/george-swinburne-international-excellence-scholarship',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'swinburne-george-swinburne-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'swinburne-george-swinburne-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'swinburne-george-swinburne-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة ويسترن سيدني للماجستير الدولي 2027 (لحد 10,000 دولار بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'wsu-international-pg-2027',
  'منحة جامعة ويسترن سيدني للماجستير الدولي 2027 (لحد 10,000 دولار بالسنة)',
  true,
  'جامعة ويسترن سيدني بتعطي طلاب الماجستير الدوليين الجدد 5,000 أو 10,000 دولار أسترالي بالسنة من الرسوم لكل مدة البرنامج، تلقائيًا وبالأسبقية.',
  'منحة Western Sydney International Scholarship للدراسات العليا بالمقررات من جامعة ويسترن سيدني (Western Sydney University) بأستراليا، دخول 2027.

مين بقدر يقدّم؟
- طالب دولي (مش أسترالي ولا نيوزيلندي ولا مقيم دائم)، بادئ برنامج ماجستير بالمقررات أول مرة بـ 2027.
- محقق الشروط الأكاديمية وقابل العرض.
- مستثنى: حرم Sydney City، الدكتوراه والبرامج البحثية، البرامج الأقل من سنة، واللي معه منحة ثانية للرسوم.

شو بتغطي؟
- 10,000 أو 5,000 دولار أسترالي بالسنة من الرسوم لكل مدة البرنامج. برامج معينة (مثل ماجستير التدريس وتحليلات الأعمال وتكنولوجيا المعلومات) بتاخد 10,000 تلقائيًا.
- ما بتغطي المعيشة ولا السكن ولا التأمين الصحي.

كيف تقدّم؟
- ما في طلب منفصل: كل طلبات القبول الجديدة بتندرس، والمنحة بتظهر بعرض القبول. اقبل العرض بسرعة لأنها بالأسبقية.

آخر موعد: ما في موعد ثابت، مفتوحة لحد ما تخلص منح كل فصل.',
  'منح دراسية',
  'جامعة ويسترن سيدني',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول وبالأسبقية (دخول 2027)',
  true, false, true,
  'https://www.westernsydney.edu.au/international/applying/fees-and-costs/scholarships/international-scholarships-postgraduate',
  'https://www.westernsydney.edu.au/international/applying/fees-and-costs/scholarships/international-scholarships-postgraduate',
  'Western Sydney University', 'https://www.westernsydney.edu.au/international/applying/fees-and-costs/scholarships/international-scholarships-postgraduate',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'wsu-international-pg-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'wsu-international-pg-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'wsu-international-pg-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة ويسترن سيدني للبكالوريوس الدولي 2027 (لحد 10,000 دولار بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'wsu-international-ug-2027',
  'منحة جامعة ويسترن سيدني للبكالوريوس الدولي 2027 (لحد 10,000 دولار بالسنة)',
  true,
  'جامعة ويسترن سيدني بتعطي طلاب البكالوريوس الدوليين الجدد 5,000 أو 10,000 دولار أسترالي بالسنة من الرسوم لكل مدة البرنامج، تلقائيًا وبالأسبقية.',
  'منحة Western Sydney International Scholarship للبكالوريوس من جامعة ويسترن سيدني (Western Sydney University) بأستراليا، دخول 2027.

مين بقدر يقدّم؟
- طالب دولي (مش أسترالي ولا نيوزيلندي ولا مقيم دائم)، بادئ بكالوريوس أول مرة بـ 2027.
- محقق الشروط الأكاديمية للمنحة (5,000 أو 10,000) وقابل العرض.
- مستثنى: حرم Sydney City، التأجيل، واللي معه أكثر من 160 ساعة معادلة أو منحة ثانية للرسوم.
- الطب مستثنى، والتمريض ممكن ياخد 5,000 حسب الجدارة.

شو بتغطي؟
- 10,000 أو 5,000 دولار أسترالي بالسنة من الرسوم لكل مدة البرنامج.
- ما بتغطي المعيشة ولا السكن ولا التأمين الصحي.

كيف تقدّم؟
- ما في طلب منفصل: بتندرس تلقائيًا مع طلب القبول، والمنحة بتظهر بالعرض. اقبل بسرعة لأنها بالأسبقية.

آخر موعد: ما في موعد ثابت، مفتوحة لحد ما تخلص المنح.',
  'منح دراسية',
  'جامعة ويسترن سيدني',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول وبالأسبقية (دخول 2027)',
  true, false, true,
  'https://www.westernsydney.edu.au/international/applying/fees-and-costs/scholarships/international-scholarships-undergraduate',
  'https://www.westernsydney.edu.au/international/applying/fees-and-costs/scholarships/international-scholarships-undergraduate',
  'Western Sydney University', 'https://www.westernsydney.edu.au/international/applying/fees-and-costs/scholarships/international-scholarships-undergraduate',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'wsu-international-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'wsu-international-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'wsu-international-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح جامعة ماسي النيوزيلندية للطلاب الدوليين 2027 (لحد 15,000 دولار نيوزيلندي) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'massey-international-study-grants-2027',
  'منح جامعة ماسي النيوزيلندية للطلاب الدوليين 2027 (لحد 15,000 دولار نيوزيلندي)',
  true,
  'جامعة ماسي بنيوزيلندا بتخصم 15,000 دولار نيوزيلندي لطلاب البكالوريوس و10,000 لطلاب الماجستير الدوليين الجدد ببرامج مختارة، تلقائيًا مع العرض لدخول 2027.',
  'منح الدراسة الدولية (International Study Grants) من جامعة ماسي (Massey University) بنيوزيلندا، لدخول الفصل الأول أو الثاني 2027.

مين بقدر يقدّم؟
- طالب دولي جديد بماسي، من أي جنسية (مش أسترالي ولا نيوزيلندي ولا مقيم دائم).
- معك عرض قبول ببرنامج بكالوريوس أو ماجستير مؤهل (قائمة البرامج بوثيقة الجامعة)، ودراسة بدوام كامل بالحرم بنيوزيلندا.
- مش مؤهل إذا معك منحة حكومية كاملة (مثل Manaaki) أو جاي من برامج الشراكة أو معادلة.

شو بتغطي؟
- 15,000 دولار نيوزيلندي من رسوم البكالوريوس، أو 10,000 من رسوم الماجستير (أو الـ Executive MBA)، لسنة وحدة.
- خصم من الرسوم بس، ما بتنحوّل ولا بتتأجل.

كيف تقدّم؟
- ما في طلب منفصل: الأهلية بتنأكد مع عرض القبول، والمبلغ بينخصم من الرسوم بالعرض.

آخر موعد: ما في موعد منفصل، بتنعطى مع عروض القبول لدخول 2027.',
  'منح دراسية',
  'جامعة ماسي',
  'نيوزيلندا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027)',
  true, false, true,
  'https://www.massey.ac.nz/documents/2465/2027_International_Study_Grants.pdf',
  'https://www.massey.ac.nz/study/scholarships-and-awards/postgraduate-international-study-grants/',
  'Massey University', 'https://www.massey.ac.nz/documents/2465/2027_International_Study_Grants.pdf',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'massey-international-study-grants-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'massey-international-study-grants-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'massey-international-study-grants-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة النجاح من جامعة إديث كوان 2027 (خصم من 15% لحد 25%) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ecu-success-scholarship-2027',
  'منحة النجاح من جامعة إديث كوان 2027 (خصم من 15% لحد 25%)',
  true,
  'جامعة إديث كوان ببيرث بتخصم 15% من الرسوم للطلاب الدوليين الجدد، والخصم بيرتفع لـ 20% ثم 25% مع تقدمك بالدراسة. تلقائية، ومفتوحة لحد 31 كانون الأول 2027.',
  'منحة ECU Success Scholarship من جامعة إديث كوان (Edith Cowan University) ببيرث، أستراليا، لدخول 2027.

مين بقدر يقدّم؟
- طالب دولي من أي جنسية (مش أسترالي ولا مقيم دائم ولا نيوزيلندي)، بيدفع الرسوم كاملة ومش مبتعث.
- بادئ بـ 2027 بحرم جوندالب أو المدينة أو الجنوب الغربي.
- ببرنامج بكالوريوس مؤهل أو ماجستير بالمقررات من القائمة. مستثنى: برامج الخمس سنين والـ Honours وبرامج WAAPA وغيرها.

شو بتغطي؟
- خصم 15% من الرسوم بالبداية، بيرتفع لـ 20% ثم 25% كل ما تخلّص ساعات بالجامعة.

كيف تقدّم؟
- ما في طلب منفصل: بتنقيّم تلقائيًا مع طلب البرنامج، والتفاصيل برسالة العرض. لازم تقبل العرض وتدفع العربون بالموعد.

آخر موعد: 31 كانون الأول 2027.',
  'منح دراسية',
  'جامعة إديث كوان',
  'أستراليا',
  'PARTIALLY_FUNDED',
  '2027-12-31',
  null,
  false, false, true,
  'https://www.ecu.edu.au/scholarships/details/2027-ecu-success-scholarship',
  'https://www.ecu.edu.au/scholarships/details/2027-ecu-success-scholarship',
  'Edith Cowan University', 'https://www.ecu.edu.au/scholarships/details/2027-ecu-success-scholarship',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ecu-success-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'ecu-success-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ecu-success-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة المستقبل الدولية من جامعة مردوخ 2027 (خصم 20% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'murdoch-international-futures-2027',
  'منحة المستقبل الدولية من جامعة مردوخ 2027 (خصم 20% من الرسوم)',
  true,
  'جامعة مردوخ ببيرث بتخصم 20% من الرسوم لكل مدة الدراسة للطلاب الدوليين ببرامج مختارة، تلقائيًا مع القبول. مفتوحة لحد 1 أيلول 2027.',
  'منحة International Futures Scholarship من جامعة مردوخ (Murdoch University) بغرب أستراليا، لدخول 2027.

مين بقدر يقدّم؟
- طالب دولي من أي جنسية، بيدفع الرسوم كاملة، وما معه ابتعاث حكومي للرسوم.
- بادئ بـ 2027 بحرم غرب أستراليا ببرنامج من البرامج المؤهلة:
  بكالوريوس: إدارة الأعمال، علم النفس، العلوم الطبية الحيوية، تحليل البيانات، العلوم الصحية/ماجستير العلاج اليدوي.
  ماجستير: إدارة الصحة والسياسات، علم الجريمة، الاتصال، علوم الأدلة الجنائية، ممارسة الهندسة.

شو بتغطي؟
- خصم 20% من الرسوم الدراسية كل فصل لكل مدة البرنامج.

كيف تقدّم؟
- ما في طلب: المنحة بتنعطى تلقائيًا مع القبول إذا محقق الشروط. للاستفسار: internationalscholarships@murdoch.edu.au.

آخر موعد: 1 أيلول 2027.',
  'منح دراسية',
  'جامعة مردوخ',
  'أستراليا',
  'PARTIALLY_FUNDED',
  '2027-09-01',
  null,
  false, false, true,
  'https://www.murdoch.edu.au/study/scholarship/international-futures-scholarship---2027-new',
  'https://www.murdoch.edu.au/study/scholarship/international-futures-scholarship---2027-new',
  'Murdoch University', 'https://www.murdoch.edu.au/study/scholarship/international-futures-scholarship---2027-new',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'murdoch-international-futures-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'murdoch-international-futures-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'murdoch-international-futures-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة نائب رئيس جامعة تشارلز ستيرت للتميّز الدولي 2027 (خصم 50%) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'csu-vc-international-excellence-2027',
  'منحة نائب رئيس جامعة تشارلز ستيرت للتميّز الدولي 2027 (خصم 50%)',
  true,
  'جامعة تشارلز ستيرت بأستراليا بتخصم 50% من الرسوم لكل مدة الدراسة للطلاب الدوليين المتميزين (معدل 80% أو أكثر) لدخول 2027. آخر موعد 30 حزيران 2027.',
  'منحة Vice-Chancellor International Excellence Scholarship من جامعة تشارلز ستيرت (Charles Sturt University) بأستراليا، للطلاب الدوليين الجدد بـ 2027.

مين بقدر يقدّم؟
- طالب دولي جديد بيدرس بالحرم بمواقع الجامعة المحددة، ومعدله الأكاديمي 80% أو أكثر.
- معك عرض قبول غير مشروط لبرنامج مؤهل (بكالوريوس أو ماجستير بالمقررات أو بعض الدبلومات العليا) قبل تموز 2027.
- مستثنى: الدراسة أونلاين، طلاب التبادل، والحاصلين على Australia Awards أو RTP.
- بعض الدول لازم تقدّم فيها عن طريق وكيل معتمد من الجامعة.

شو بتغطي؟
- خصم 50% من الرسوم الدراسية لكل مدة البرنامج.

كيف تقدّم؟
- بعد ما يوصلك العرض غير المشروط (أو تقبله)، قدّم على المنحة أونلاين من بوابة المنح بصفحتها. للاستفسار: internationalclient@csu.edu.au.
- لدخول الفصل الأول 2027 لازم تقدّم قبل 1 آذار 2027.

آخر موعد: 30 حزيران 2027 الساعة 11:59 بالليل.',
  'منح دراسية',
  'جامعة تشارلز ستيرت',
  'أستراليا',
  'PARTIALLY_FUNDED',
  '2027-06-30',
  null,
  false, false, true,
  'https://www.csu.edu.au/scholarships/scholarships-grants/find-scholarship/international/vice-chancellor-international-scholarship',
  'https://www.csu.edu.au/scholarships/scholarships-grants/find-scholarship/international/vice-chancellor-international-scholarship',
  'Charles Sturt University', 'https://www.csu.edu.au/scholarships/scholarships-grants/find-scholarship/international/vice-chancellor-international-scholarship',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'csu-vc-international-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'csu-vc-international-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'csu-vc-international-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التميّز للبكالوريوس الدولي من جامعة بوند الأسترالية (خصم 50%) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bond-intl-ug-excellence-2027',
  'منحة التميّز للبكالوريوس الدولي من جامعة بوند الأسترالية (خصم 50%)',
  true,
  'جامعة بوند بكوينزلاند بتخصم 50% من رسوم البكالوريوس للطلاب الدوليين المتفوقين (ATAR 95 أو IB 38). التقديم مفتوح طول السنة، ودخول كانون الثاني وأيار وأيلول.',
  'منحة International Undergraduate Excellence Scholarship من جامعة بوند (Bond University) الخاصة بالساحل الذهبي، أستراليا.

مين بقدر يقدّم؟
- طالب دولي (مش أسترالي ولا نيوزيلندي ولا مقيم دائم) وساكن برا أستراليا.
- ما خلّصت (ولا بتخلّص) التوجيهي الأسترالي (Year 12) جوا أستراليا.
- معدل يعادل ATAR 95 أو أكثر، أو IB Diploma بـ 38 أو أكثر (أو متوقع تحققه).

شو بتغطي؟
- خصم 50% من الرسوم لأي برنامج بكالوريوس منفرد أو مزدوج معتمد (برنامج الطب مستثنى).

كيف تقدّم؟
- قدّم على البرنامج من بوابة Bond StudyLink، والأهلية للمنحة بتنقيّم مع الطلب. إذا انعرضت عليك المنحة بيوصلك موعد لقبولها.

آخر موعد: التقديم مفتوح طول السنة، والدخول بفصول كانون الثاني وأيار وأيلول.',
  'منح دراسية',
  'جامعة بوند',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'التقديم مفتوح طول السنة',
  true, false, true,
  'https://bond.edu.au/scholarship/international-undergraduate-excellence-scholarship',
  'https://student-bond.studylink.com',
  'Bond University', 'https://bond.edu.au/scholarship/international-undergraduate-excellence-scholarship',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bond-intl-ug-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'bond-intl-ug-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'bond-intl-ug-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التميّز الدولي من جامعة جنوب كوينزلاند 2027 (خصم 15%) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'unisq-international-excellence-2027',
  'منحة التميّز الدولي من جامعة جنوب كوينزلاند 2027 (خصم 15%)',
  true,
  'جامعة جنوب كوينزلاند (UniSQ) بتخصم 15% من الرسوم لكل مدة الدرجة للطلاب الدوليين بمعدل 90% أو أكثر، تلقائيًا لكل فصول 2027.',
  'منحة UniSQ International Excellence Scholarship من جامعة جنوب كوينزلاند (University of Southern Queensland) بأستراليا، لدخول 2027.

مين بقدر يقدّم؟
- طالب دولي من أي جنسية، معه عرض لبرنامج درجة مؤهل بيبدأ بـ 2027 (بكالوريوس أو ماجستير أو بحثي، بكل التخصصات).
- معدل أكاديمي 90% أو ما يعادله، وIELTS 7.0 وما في مهارة أقل من 6.5.
- مستثنى: البرامج غير المانحة للدرجة وبرامج الشركاء برا أستراليا أو أونلاين. التأجيل بيلغي الأهلية.

شو بتغطي؟
- خصم 15% من الرسوم الدراسية لكل مدة الدرجة.

كيف تقدّم؟
- ما في طلب منفصل: قدّم على البرنامج، والقبول بيقيّم أهليتك تلقائيًا وبيعرض المنحة إذا محقق الشروط.

آخر موعد: مفتوحة لكل فصول 2027، وبتسكّر بعد آخر فصل متاح للطلاب الدوليين. قدّم بوقت كافي للفيزا.',
  'منح دراسية',
  'جامعة جنوب كوينزلاند',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027)',
  true, false, true,
  'https://www.unisq.edu.au/scholarships/unisqi-international-excellence-scholarship',
  'https://www.unisq.edu.au/scholarships/unisqi-international-excellence-scholarship',
  'University of Southern Queensland', 'https://www.unisq.edu.au/scholarships/unisqi-international-excellence-scholarship',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'unisq-international-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير' union all select 'دكتوراه') d
where o.slug = 'unisq-international-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'unisq-international-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الجدارة العالمية من جامعة تشارلز داروين 2027 (خصم 30% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'cdu-global-merit-2027',
  'منحة الجدارة العالمية من جامعة تشارلز داروين 2027 (خصم 30% من الرسوم)',
  true,
  'جامعة تشارلز داروين بشمال أستراليا بتخصم 30% من الرسوم الدولية لكل مدة البرنامج للطلاب اللي بيبدأوا بـ 2027، تلقائيًا بدون طلب.',
  'منحة CDU Global Merit Scholarship من جامعة تشارلز داروين (Charles Darwin University) بداروين، أستراليا، للطلاب اللي بيبدأوا أول برنامج إلهم بالجامعة بـ 2027.

مين بقدر يقدّم؟
- طالب دولي من أي جنسية، بدوام كامل، ومعه فيزا طالب أو فيزا مؤهلة.
- ببرنامج بكالوريوس أو ماجستير بالمقررات أو دكتوراه/بحثي مؤهل. مستثنى: بكالوريوس التمريض والدكتوراه (PhD) وماجستير البحث وبعض الدبلومات.

شو بتغطي؟
- خصم 30% من الرسوم الدولية لكل مدة البرنامج.
- لتستمر فيها لازم تحافظ على معدل تراكمي 4.0 (من 7).

كيف تقدّم؟
- ما في طلب: بتنعطى تلقائيًا إذا محقق الشروط. للاستفسار: international@cdu.edu.au.

آخر موعد: ما في موعد منفصل، بتنعطى مع عروض القبول لدخول 2027.',
  'منح دراسية',
  'جامعة تشارلز داروين',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027)',
  true, false, true,
  'https://www.cdu.edu.au/files/2026-09/2027%20CDU%20Global%20Merit%20Scholarship_Terms%20and%20Conditions.pdf',
  'https://www.cdu.edu.au/files/2026-09/2027%20CDU%20Global%20Merit%20Scholarship_Terms%20and%20Conditions.pdf',
  'Charles Darwin University', 'https://www.cdu.edu.au/files/2026-09/2027%20CDU%20Global%20Merit%20Scholarship_Terms%20and%20Conditions.pdf',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'cdu-global-merit-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'cdu-global-merit-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'cdu-global-merit-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جون كيرتن للتميّز العالمي 2027 (خصم 40% من الرسوم لكل الدراسة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'curtin-john-curtin-global-excellence-2027',
  'منحة جون كيرتن للتميّز العالمي 2027 (خصم 40% من الرسوم لكل الدراسة)',
  true,
  'جامعة كيرتن بأستراليا بتخصم 40% من رسوم البكالوريوس أو الماجستير للطلاب الدوليين المتفوقين، تلقائيًا مع القبول. مفتوحة لحد 1 تشرين الأول 2027.',
  'منحة John Curtin Global Excellence Scholarship، أعلى منح الجدارة التلقائية بجامعة كيرتن (Curtin University) ببيرث، غرب أستراليا.

مين بقدر يقدّم؟
- طالب دولي من أي جنسية (مش أسترالي)، بيدفع الرسوم بنفسه ومش مبتعث.
- بادئ بكالوريوس أو ماجستير بالمقررات بحرم كيرتن بغرب أستراليا بـ 2027 أو 2028.
- علامات عالية جدًا حسب المعدل اللي بتحدده الجامعة، وفي برامج مستثناة.

شو بتغطي؟
- خصم 40% من الرسوم الدراسية لمدة البرنامج (لحد 4 سنين بكالوريوس أو سنتين ماجستير).
- ما بتغطي المعيشة.

كيف تقدّم؟
- ما في طلب منفصل: قدّم على البرنامج مباشرة أو عن طريق وكيل معتمد من كيرتن، والنتيجة برسالة إضافية مع عرض القبول.

آخر موعد: 1 تشرين الأول 2027.',
  'منح دراسية',
  'جامعة كيرتن',
  'أستراليا',
  'PARTIALLY_FUNDED',
  '2027-10-01',
  null,
  false, false, true,
  'https://scholarships.curtin.edu.au/Scholarship/?id=7985',
  'https://scholarships.curtin.edu.au/Scholarship/?id=7985',
  'Curtin University', 'https://scholarships.curtin.edu.au/Scholarship/?id=7985',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'curtin-john-curtin-global-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'curtin-john-curtin-global-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'curtin-john-curtin-global-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة النموذج المكثّف من جامعة فكتوريا بملبورن 2027 (لحد 30% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'vu-block-model-international-2027',
  'منحة النموذج المكثّف من جامعة فكتوريا بملبورن 2027 (لحد 30% من الرسوم)',
  true,
  'جامعة فكتوريا (VU) بملبورن بتخصم 10% أو 20% أو 30% من رسوم السنة الأولى للطلاب الدوليين الجدد حسب علاماتهم، وممكن تستمر بالسنين الجاية. تلقائية لدخول 2027.',
  'منحة VU Block Model International Scholarship من جامعة فكتوريا (Victoria University) بملبورن، أستراليا، اللي بتدرّس بنظام "البلوك" (مادة وحدة كل 4 أسابيع).

مين بقدر يقدّم؟
- طالب دولي جديد من أي جنسية، بادئ بـ 2027، ومحقق شروط القبول بالبرنامج.
- البرامج المؤهلة: بكالوريوس، ماجستير بالمقررات، دبلوم جامعي، تأسيس، ودراسة بالخارج.
- مستثنى: برامج اللغة والمهنية (VET) والبحثية، والطلاب المبتعثين أو اللي معهم منحة ثانية.

شو بتغطي؟
- خصم 10% أو 20% أو 30% من رسوم السنة الأولى (أول فصلين) حسب الجدارة.
- بتقدر تحافظ عليها أو ترفعها بالسنين الجاية حسب معدلك (WAM).

كيف تقدّم؟
- ما في طلب منفصل: قدّم على البرنامج كطالب دولي وبتنقيّم تلقائيًا. منح الـ 30% محدودة، فقدّم واقبل العرض بكير.

آخر موعد: ما في موعد ثابت، بتنعطى مع عروض القبول لدخول 2027 لحد ما تخلص.',
  'منح دراسية',
  'جامعة فكتوريا (ملبورن)',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027)',
  true, false, true,
  'https://www.vu.edu.au/apply-to-study/scholarships/international-scholarships/vu-block-model-international-scholarship',
  'https://www.vu.edu.au/apply-to-study/scholarships/international-scholarships/vu-block-model-international-scholarship',
  'Victoria University', 'https://www.vu.edu.au/apply-to-study/scholarships/international-scholarships/vu-block-model-international-scholarship',
  '2026-12-21 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'vu-block-model-international-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'vu-block-model-international-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'vu-block-model-international-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة شيفيلد البريطانية للبكالوريوس الدولي 2027 (2,500 جنيه بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'sheffield-international-ug-2027',
  'منحة جامعة شيفيلد البريطانية للبكالوريوس الدولي 2027 (2,500 جنيه بالسنة)',
  true,
  'جامعة شيفيلد بتعطي كل طالب بكالوريوس دولي ممول ذاتيًا خصم 2,500 جنيه من الرسوم كل سنة (لحد 10,000 جنيه). آخر موعد لاختيار شيفيلد 2 حزيران 2027.',
  'منحة البكالوريوس الدولي 2027 (International Undergraduate Scholarship) من جامعة شيفيلد البريطانية.

مين بقدر يقدّم؟
- طالب مصنّف برسوم دولية (Overseas)، وممول نفسه.
- بتبدأ بكالوريوس بشيفيلد بـ 2027.

شو بتغطي؟
- خصم 2,500 جنيه إسترليني من رسوم كل سنة دراسية، يعني لحد 10,000 جنيه لبرامج الأربع سنين.
- خصم من الرسوم بس، مش مبلغ نقدي.

كيف تقدّم؟
- ما في طلب منفصل: المنحة بتنعطى تلقائيًا إذا اخترت شيفيلد خيار أول (Firm) أو احتياطي (Insurance) على UCAS قبل الموعد.

آخر موعد: 2 حزيران 2027 الساعة 4 العصر بتوقيت بريطانيا.',
  'منح دراسية',
  'جامعة شيفيلد',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-06-02',
  null,
  false, false, true,
  'https://sheffield.ac.uk/international/fees-and-funding/scholarships/undergraduate/international-undergraduate-scholarship-2027',
  'https://sheffield.ac.uk/international/fees-and-funding/scholarships/undergraduate/international-undergraduate-scholarship-2027',
  'University of Sheffield', 'https://sheffield.ac.uk/international/fees-and-funding/scholarships/undergraduate/international-undergraduate-scholarship-2027',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'sheffield-international-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'sheffield-international-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'sheffield-international-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة نائب رئيس جامعة كارديف للبكالوريوس الدولي 2027 (لحد 5,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'cardiff-vc-international-ug-2027',
  'منحة نائب رئيس جامعة كارديف للبكالوريوس الدولي 2027 (لحد 5,000 جنيه)',
  true,
  'جامعة كارديف بويلز بتعطي طلاب البكالوريوس الدوليين خصم 3,500 جنيه من رسوم السنة الأولى (5,000 لطلاب الإمارات). آخر موعد للتقديم 30 حزيران 2027.',
  'منحة نائب رئيس الجامعة للبكالوريوس الدولي (Vice-Chancellor''s International Scholarship) من جامعة كارديف البريطانية، دخول خريف 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية (Overseas) وممول نفسه (القروض التعليمية مسموحة).
- ببرنامج بكالوريوس مؤهل. الطب وطب الأسنان والتخصصات الصحية مش مشمولة.
- محقق شروط القبول المنشورة بالضبط، وما معك منحة أو خصم ثاني.

شو بتغطي؟
- خصم 3,500 جنيه إسترليني من رسوم السنة الأولى.
- الطلاب المقيمين بالإمارات (ومعهم الهند وكينيا وباكستان وتركيا وأمريكا) بياخدوا 5,000 جنيه.

كيف تقدّم؟
- ما في طلب منفصل: قدّم على البرنامج، واختار كارديف خيار أول (Firm) على UCAS. الاختيار الاحتياطي بيلغي الأهلية.
- حقق شروط العرض لحد 31 آب 2027.

آخر موعد: 30 حزيران 2027 لتقديم الطلب.',
  'منح دراسية',
  'جامعة كارديف',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-06-30',
  null,
  false, false, true,
  'https://www.cardiff.ac.uk/study/international/funding-and-fees/international-scholarships/vice-chancellors-international-scholarship-ug',
  'https://www.cardiff.ac.uk/study/international/funding-and-fees/international-scholarships/vice-chancellors-international-scholarship-ug',
  'Cardiff University', 'https://www.cardiff.ac.uk/study/international/funding-and-fees/international-scholarships/vice-chancellors-international-scholarship-ug',
  '2026-12-16 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'cardiff-vc-international-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'cardiff-vc-international-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'cardiff-vc-international-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة نائب رئيس جامعة إيست أنجليا للأثر العالمي والقيادة للماجستير 2027 (12,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'uea-vc-global-impact-2027',
  'منحة نائب رئيس جامعة إيست أنجليا للأثر العالمي والقيادة للماجستير 2027 (12,000 جنيه)',
  true,
  'جامعة إيست أنجليا (UEA) البريطانية بتعطي طلاب الماجستير الدوليين خصم 12,000 جنيه من الرسوم لدخول أيلول 2027، بطلب كتابي قصير. آخر موعد 7 أيار 2027.',
  'منحة Vice-Chancellor''s Global Impact and Leadership Scholarship من جامعة إيست أنجليا (University of East Anglia) بنورويتش في بريطانيا، لماجستير دخول أيلول 2027.

مين بقدر يقدّم؟
- طالب دولي برسوم Overseas، ومعه عرض قبول (مشروط أو نهائي) لماجستير مؤهل بالجامعة.
- معدل بكالوريوس 2:1 أو ما يعادله (جيد جدًا تقريبًا)، محقق أو متوقع.
- مش مموّل بالكامل من جهة حكومية أو خارجية. الماجستير المدمج والبرامج أونلاين وبعض برامج علوم النبات مش مشمولة.

شو بتغطي؟
- خصم 12,000 جنيه إسترليني من الرسوم الدراسية.
- ما بتنجمع مع منح ثانية من الجامعة (إلا خصم الدفع المبكر).

كيف تقدّم؟
- بعد ما ياخذ عرض القبول، عبّي نموذج المنحة من صفحتها: سؤالين، كل واحد لحد 300 كلمة (شو بميّزك كقائد، وكيف رح تستفيد من الجامعة وأنشطتها).
- الجامعة نبّهت إنه الإجابات المكتوبة بالذكاء الاصطناعي بشكل واضح بتنرفض.

آخر موعد: 7 أيار 2027 الساعة 23:59 بتوقيت بريطانيا.',
  'منح دراسية',
  'جامعة إيست أنجليا',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-05-07',
  null,
  false, false, true,
  'https://www.uea.ac.uk/study/fees-and-funding/scholarships/the-vice-chancellors-global-impact-and-leadership-scholarship-september-start',
  'https://www.uea.ac.uk/study/fees-and-funding/scholarships/the-vice-chancellors-global-impact-and-leadership-scholarship-september-start',
  'University of East Anglia', 'https://www.uea.ac.uk/study/fees-and-funding/scholarships/the-vice-chancellors-global-impact-and-leadership-scholarship-september-start',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'uea-vc-global-impact-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'uea-vc-global-impact-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'uea-vc-global-impact-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة رويال هولواي الدولية للماجستير 2027 (لحد 4,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'rhul-international-masters-2027',
  'منحة رويال هولواي الدولية للماجستير 2027 (لحد 4,000 جنيه)',
  true,
  'جامعة رويال هولواي بلندن بتعطي تلقائيًا خصم 4,000 جنيه لطلاب الماجستير المقيمين بالأردن ومصر ولبنان والعراق والمغرب وتونس والجزائر والبحرين، و2,000 للسعودية والإمارات. لدخول أيلول 2027 أو كانون الثاني 2028.',
  'منحة Royal Holloway International Masters Scholarship من جامعة رويال هولواي (جامعة لندن) في بريطانيا، للماجستير اللي بيبدأ أيلول 2027 أو كانون الثاني 2028.

مين بقدر يقدّم؟
- طالب برسوم دولية، وممول نفسه.
- مقيم حاليًا بإحدى الدول المؤهلة (العبرة بمكان الإقامة مش الجنسية). من الدول العربية: الأردن، مصر، لبنان، العراق، المغرب، تونس، الجزائر، البحرين، السعودية، الإمارات.
- معه عرض قبول لماجستير بدوام كامل.

شو بتغطي؟
- خصم 4,000 جنيه إسترليني من رسوم السنة الأولى (الأردن، مصر، لبنان، العراق، المغرب، تونس، الجزائر، البحرين).
- خصم 2,000 جنيه لطلاب السعودية والإمارات.
- ما بتنجمع مع خصومات ثانية من الجامعة، وإذا مؤهل لأكثر من وحدة بتاخذ الأعلى.

كيف تقدّم؟
- ما في طلب منفصل: بتنعطى تلقائيًا للمؤهلين مع عرض القبول.

آخر موعد: ما في موعد منفصل للمنحة، قدّم على الماجستير بكير لدخول 2027.',
  'منح دراسية',
  'جامعة رويال هولواي - لندن',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول لدخول أيلول 2027 أو كانون الثاني 2028',
  true, false, true,
  'https://www.royalholloway.ac.uk/studying-here/fees-and-funding/scholarships/royal-holloway-international-masters-scholarship',
  'https://www.royalholloway.ac.uk/studying-here/fees-and-funding/scholarships/royal-holloway-international-masters-scholarship',
  'Royal Holloway, University of London', 'https://www.royalholloway.ac.uk/studying-here/fees-and-funding/scholarships/royal-holloway-international-masters-scholarship',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'rhul-international-masters-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'rhul-international-masters-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat union all select 'مصر' union all select 'لبنان' union all select 'العراق' union all select 'المغرب' union all select 'تونس' union all select 'الجزائر' union all select 'البحرين' union all select 'السعودية' union all select 'الإمارات') n
where o.slug = 'rhul-international-masters-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة رويال هولواي الدولية للبكالوريوس 2027 (3,000 جنيه بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'rhul-international-ug-2027',
  'منحة رويال هولواي الدولية للبكالوريوس 2027 (3,000 جنيه بالسنة)',
  true,
  'جامعة رويال هولواي بلندن بتعطي تلقائيًا طلاب البكالوريوس الدوليين خصم 3,000 جنيه عن كل سنة دراسة، لدخول أيلول 2027، إذا حققوا BBB أو ما يعادلها.',
  'منحة Royal Holloway International Undergraduate Scholarship من جامعة رويال هولواي (جامعة لندن) في بريطانيا، لدخول أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية، معه عرض قبول لبكالوريوس بيبدأ أيلول 2027.
- علامات BBB بالـ A-level، أو 30 بالـ IB، أو ما يعادلها من الشهادات الوطنية (الجامعة نشرت جدول معادلات للدول).

شو بتغطي؟
- خصم 3,000 جنيه إسترليني من الرسوم عن كل سنة من سنين الدراسة.

كيف تقدّم؟
- ما في طلب منفصل: بتنعطى تلقائيًا للمؤهلين مع القبول.

آخر موعد: ما في موعد منفصل للمنحة. قدّم على البكالوريوس عبر UCAS بكير لدخول 2027.',
  'منح دراسية',
  'جامعة رويال هولواي - لندن',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول لدخول أيلول 2027',
  true, false, true,
  'https://www.royalholloway.ac.uk/studying-here/fees-and-funding/scholarships/royal-holloway-international-undergraduate-scholarship',
  'https://www.royalholloway.ac.uk/studying-here/fees-and-funding/scholarships/royal-holloway-international-undergraduate-scholarship',
  'Royal Holloway, University of London', 'https://www.royalholloway.ac.uk/studying-here/fees-and-funding/scholarships/royal-holloway-international-undergraduate-scholarship',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'rhul-international-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'rhul-international-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'rhul-international-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة لبيد الفخري للعمارة بجامعة ليفربول 2027 (20,000 جنيه بالسنة لطلاب عرب) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'liverpool-labid-al-fakhri-architecture-2027',
  'منحة لبيد الفخري للعمارة بجامعة ليفربول 2027 (20,000 جنيه بالسنة لطلاب عرب)',
  true,
  'جامعة ليفربول بتعطي طلاب العمارة من العراق وعدة دول عربية خصم 20,000 جنيه بالسنة لبكالوريوس أو ماجستير العمارة (MArch)، دخول أيلول 2027. آخر موعد 4 حزيران 2027.',
  'منحة Labid Al-Fakhri Scholarship من كلية العمارة بجامعة ليفربول البريطانية، للسنة الدراسية 2027/28.

مين بقدر يقدّم؟
- طالب من العراق أو من أصل عراقي (إلهم الأولوية)، أو من الجزائر، مصر، الأردن، لبنان، ليبيا، المغرب، فلسطين، تونس، اليمن، ولازم تثبت هالشي.
- معك عرض قبول لبكالوريوس العمارة (BA Architecture) أو ماجستير العمارة (MArch) قبل الموعد.

شو بتغطي؟
- خصم 20,000 جنيه إسترليني من الرسوم كل سنة: سنتين للماجستير وثلاث سنين للبكالوريوس.
- ما بتنجمع مع منح ثانية من الجامعة.

كيف تقدّم؟
- قدّم على البرنامج مع البورتفوليو قبل الموعد، والمؤهلين اللي معهم عرض بيندرسوا تلقائيًا. الاختيار حسب التميّز بالطلب والبورتفوليو.
- للاستفسار: sotaev@liverpool.ac.uk

آخر موعد: 4 حزيران 2027، والنتيجة لحد 28 حزيران 2027.',
  'منح دراسية',
  'جامعة ليفربول',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-06-04',
  null,
  false, false, true,
  'https://www.liverpool.ac.uk/study/fees-and-funding/scholarships-and-bursaries/masters/labidal-fakhri/',
  'https://www.liverpool.ac.uk/study/fees-and-funding/scholarships-and-bursaries/masters/labidal-fakhri/',
  'University of Liverpool', 'https://www.liverpool.ac.uk/study/fees-and-funding/scholarships-and-bursaries/masters/labidal-fakhri/',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'liverpool-labid-al-fakhri-architecture-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'liverpool-labid-al-fakhri-architecture-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'العراق' as nat union all select 'الجزائر' union all select 'مصر' union all select 'الأردن' union all select 'لبنان' union all select 'ليبيا' union all select 'المغرب' union all select 'فلسطين' union all select 'تونس' union all select 'اليمن') n
where o.slug = 'liverpool-labid-al-fakhri-architecture-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة إسكس الدولية للبكالوريوس 2027-2028 (5,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'essex-international-ug-2027',
  'منحة جامعة إسكس الدولية للبكالوريوس 2027-2028 (5,000 جنيه)',
  true,
  'جامعة إسكس البريطانية بتعطي تلقائيًا خصم 5,000 جنيه من رسوم السنة الأولى لطلاب البكالوريوس الدوليين المقيمين بمعظم الدول العربية، لدخول تشرين الأول 2027.',
  'منحة International Undergraduate Scholarship من جامعة إسكس (University of Essex) البريطانية، لدخول 2027-2028.

مين بقدر يقدّم؟
- طالب برسوم دولية وممول نفسه (القروض اللي بترجع مسموحة).
- مقيم بإحدى الدول المؤهلة آخر 3 سنين (من 1 أيلول 2024 لـ 1 أيلول 2027). القائمة فيها كل دول الاتحاد الأفريقي (مصر، ليبيا، تونس، الجزائر، المغرب، موريتانيا، السودان، الصومال، جيبوتي، جزر القمر) ومن آسيا: الأردن، سوريا، لبنان، العراق، السعودية، الإمارات، الكويت، قطر، البحرين، عُمان، اليمن. فلسطين مش بالقائمة.
- مسجّل بالسنة الأولى من بكالوريوس بدوام كامل بتشرين الأول 2027.

شو بتغطي؟
- خصم 5,000 جنيه إسترليني من رسوم السنة الأولى بس.

كيف تقدّم؟
- ما في طلب منفصل: بتنحسب أهليتك تلقائيًا من طلب القبول (بلد الإقامة وفئة الرسوم).

آخر موعد: ما في موعد منفصل للمنحة، قدّم على البكالوريوس لدخول تشرين الأول 2027.',
  'منح دراسية',
  'جامعة إسكس',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع القبول لدخول تشرين الأول 2027',
  true, false, true,
  'https://www.essex.ac.uk/scholarships/international-undergraduate-scholarship',
  'https://www.essex.ac.uk/scholarships/international-undergraduate-scholarship',
  'University of Essex', 'https://www.essex.ac.uk/scholarships/international-undergraduate-scholarship',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'essex-international-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'essex-international-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat union all select 'سوريا' union all select 'لبنان' union all select 'العراق' union all select 'مصر' union all select 'السعودية' union all select 'الإمارات' union all select 'الكويت' union all select 'قطر' union all select 'البحرين' union all select 'عُمان' union all select 'اليمن' union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'essex-international-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة المواهب العالمية من جامعة إسكس للماجستير 2027-2028 (5,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'essex-global-talent-masters-2027',
  'منحة المواهب العالمية من جامعة إسكس للماجستير 2027-2028 (5,000 جنيه)',
  true,
  'جامعة إسكس البريطانية بتعطي تلقائيًا خصم 5,000 جنيه لطلاب الماجستير الدوليين من أغلب الدول العربية بمعدل 2:2 أو أعلى، لدخول تشرين الأول 2027 أو كانون الثاني 2028.',
  'منحة Global Talent Masters Scholarship من جامعة إسكس (University of Essex) البريطانية، لدخول 2027-2028.

مين بقدر يقدّم؟
- طالب برسوم دولية وممول نفسه بالكامل (القرض اللي برجع مسموح).
- مقيم بإحدى الدول المؤهلة آخر 3 سنين، وشهادتك من جامعة بإحدى هالدول. من الدول العربية: مصر، المغرب، تونس، الجزائر، ليبيا، موريتانيا، السودان، الصومال، جيبوتي، جزر القمر، الأردن، لبنان، العراق، السعودية، الإمارات، الكويت، قطر، البحرين، عُمان. فلسطين وسوريا واليمن مش بالقائمة.
- معدل بكالوريوس 2:2 أو ما يعادله (أو ماجستير ناجح بيعوّض معدل أقل).

شو بتغطي؟
- خصم 5,000 جنيه إسترليني بالسنة الأولى للدوام الكامل (أو 2,500 على سنتين للدوام الجزئي).

كيف تقدّم؟
- ما في طلب منفصل: بتنحسب أهليتك تلقائيًا لما تقدّم على الماجستير.
- لازم تتسجّل بتشرين الأول 2027 أو كانون الثاني 2028.

آخر موعد: ما في موعد منفصل للمنحة.',
  'منح دراسية',
  'جامعة إسكس',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع القبول لدخول تشرين الأول 2027 أو كانون الثاني 2028',
  true, false, true,
  'https://www.essex.ac.uk/scholarships/global-talent-masters-scholarship',
  'https://www.essex.ac.uk/scholarships/global-talent-masters-scholarship',
  'University of Essex', 'https://www.essex.ac.uk/scholarships/global-talent-masters-scholarship',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'essex-global-talent-masters-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'essex-global-talent-masters-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'لبنان' as nat union all select 'العراق' union all select 'مصر' union all select 'السعودية' union all select 'الإمارات' union all select 'الكويت' union all select 'قطر' union all select 'البحرين' union all select 'عُمان' union all select 'الأردن' union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'essex-global-talent-masters-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة لانكستر الإقليمية للماجستير لطلاب مصر 2027 (10,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'lancaster-pg-intl-regional-egypt-2027',
  'منحة لانكستر الإقليمية للماجستير لطلاب مصر 2027 (10,000 جنيه)',
  true,
  'جامعة لانكستر البريطانية بتعطي طلاب الماجستير من مصر خصم 10,000 جنيه من الرسوم تلقائيًا لدخول 2027، بدون طلب منفصل.',
  'منحة Postgraduate International Regional Scholarship من جامعة لانكستر (Lancaster University) البريطانية، لدخول 2027.

مين بقدر يقدّم؟
- طالب دولي من إحدى الدول المؤهلة، والدولة العربية الوحيدة بالقائمة هي مصر.
- بتقدّم على ماجستير تدريسي (Taught) بدوام كامل بالحرم الجامعي.

شو بتغطي؟
- خصم 10,000 جنيه إسترليني من الرسوم الدراسية.

كيف تقدّم؟
- ما في طلب منفصل: بتنحسب تلقائيًا لما تقدّم على الماجستير.
- بتنعطى لما تحقق شروط العرض أو تقبل عرض نهائي.

آخر موعد: ما في موعد منفصل للمنحة، قدّم على الماجستير بكير لدخول 2027.',
  'منح دراسية',
  'جامعة لانكستر',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول لدخول 2027',
  true, false, true,
  'https://www.lancaster.ac.uk/study/fees-and-funding/scholarships-and-bursaries/postgraduate-international-regional-scholarship/',
  'https://www.lancaster.ac.uk/study/fees-and-funding/scholarships-and-bursaries/postgraduate-international-regional-scholarship/',
  'Lancaster University', 'https://www.lancaster.ac.uk/study/fees-and-funding/scholarships-and-bursaries/postgraduate-international-regional-scholarship/',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'lancaster-pg-intl-regional-egypt-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'lancaster-pg-intl-regional-egypt-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat) n
where o.slug = 'lancaster-pg-intl-regional-egypt-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة لانكستر الإقليمية للبكالوريوس لطلاب مصر 2027 (3,000 جنيه بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'lancaster-ug-intl-regional-egypt-2027',
  'منحة لانكستر الإقليمية للبكالوريوس لطلاب مصر 2027 (3,000 جنيه بالسنة)',
  true,
  'جامعة لانكستر البريطانية بتعطي طلاب البكالوريوس من مصر خصم 3,000 جنيه عن كل سنة دراسة، تلقائيًا لدخول 2027.',
  'منحة Undergraduate International Regional Scholarship من جامعة لانكستر (Lancaster University) البريطانية، لدخول 2027.

مين بقدر يقدّم؟
- طالب دولي من إحدى الدول المؤهلة، والدولة العربية الوحيدة بالقائمة هي مصر.
- بتقدّم على بكالوريوس بيبدأ 2027.

شو بتغطي؟
- خصم 3,000 جنيه إسترليني من الرسوم عن كل سنة دراسة.

كيف تقدّم؟
- ما في طلب منفصل: بتنحسب تلقائيًا لما تقدّم عبر UCAS.
- بتنعطى لما تحقق شروط العرض أو تقبل عرض نهائي.

آخر موعد: ما في موعد منفصل للمنحة.',
  'منح دراسية',
  'جامعة لانكستر',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول لدخول 2027',
  true, false, true,
  'https://www.lancaster.ac.uk/study/fees-and-funding/scholarships-and-bursaries/undergraduate-international-regional-scholarship/',
  'https://www.lancaster.ac.uk/study/fees-and-funding/scholarships-and-bursaries/undergraduate-international-regional-scholarship/',
  'Lancaster University', 'https://www.lancaster.ac.uk/study/fees-and-funding/scholarships-and-bursaries/undergraduate-international-regional-scholarship/',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'lancaster-ug-intl-regional-egypt-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'lancaster-ug-intl-regional-egypt-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat) n
where o.slug = 'lancaster-ug-intl-regional-egypt-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة نائب رئيس جامعة وايكاتو للتميّز الدولي في نيوزيلندا 2027 (لحد 15,000 دولار نيوزيلندي) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'waikato-vcies-2027',
  'منحة نائب رئيس جامعة وايكاتو للتميّز الدولي في نيوزيلندا 2027 (لحد 15,000 دولار نيوزيلندي)',
  true,
  'جامعة وايكاتو بنيوزيلندا بتعطي الطلاب الدوليين الجدد لحد 15,000 دولار نيوزيلندي للبكالوريوس ولحد 10,000 للماجستير من الرسوم. لدخول الفصل الثاني 2027 آخر موعد 31 أيار 2027.',
  'منحة Vice-Chancellor''s International Excellence Scholarship من جامعة وايكاتو (University of Waikato) في نيوزيلندا، لسنة 2027.

مين بقدر يقدّم؟
- طالب دولي جديد بدوام كامل ببكالوريوس أو دراسات عليا (مش دكتوراه أو MPhil).
- معه عرض قبول (مشروط أو نهائي) من الجامعة.
- معدل B+ أو ما يعادله بالشهادة اللي بتدخل فيها.
- مش مؤهل لمنحة خاصة ببلده، ومش مموّل من جهة راعية، وما دفع الرسوم أو قدّم على الفيزا لسا.

شو بتغطي؟
- رصيد من الرسوم الدراسية بين 8,000 و15,000 دولار نيوزيلندي للبكالوريوس، ولحد 10,000 للدراسات العليا، بينحسم كامل بأول فصل.
- ما بتغطي معيشة.

كيف تقدّم؟
- أونلاين مع عرض القبول، وتكتب ليش بدك تدرس بوايكاتو وكيف رح تكون سفير للجامعة.
- القرار بياخذ 3-4 أسابيع، والطلبات قبل أقل من 4 أسابيع من بداية الفصل ما بتنقبل.

آخر موعد: للمتقدمين من خارج نيوزيلندا: 31 أيار للفصل B (تموز 2027)، و31 آب للفصل C، و30 تشرين الثاني لفصل شباط 2028.',
  'منح دراسية',
  'جامعة وايكاتو',
  'نيوزيلندا',
  'PARTIALLY_FUNDED',
  '2027-05-31',
  null,
  false, false, true,
  'https://www.waikato.ac.nz/study/scholarships/find-a-scholarship/vice-chancellors-international-excellence-scholarship/',
  'https://www.waikato.ac.nz/study/scholarships/find-a-scholarship/vice-chancellors-international-excellence-scholarship/',
  'University of Waikato', 'https://www.waikato.ac.nz/study/scholarships/find-a-scholarship/vice-chancellors-international-excellence-scholarship/',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'waikato-vcies-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'waikato-vcies-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'waikato-vcies-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التميّز العالمي من جامعة غرب أستراليا 2027 (خصم لحد 20% سنويًا) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'uwa-global-excellence-2027',
  'منحة التميّز العالمي من جامعة غرب أستراليا 2027 (خصم لحد 20% سنويًا)',
  true,
  'جامعة غرب أستراليا (UWA) بتعطي الطلاب الدوليين من كل الدول خصم 10% أو 20% من الرسوم كل سنة للبكالوريوس والماجستير لدخول 2027، تلقائيًا حسب العلامات.',
  'منحة UWA Global Excellence Scholarship من جامعة غرب أستراليا (The University of Western Australia) في بيرث، لدخول 2027.

مين بقدر يقدّم؟
- طلاب من كل الدول معهم عرض قبول لبكالوريوس أو ماجستير مؤهل يبدأ 2027 (التأجيل لـ 2028 أو 2029 مسموح).
- البكالوريوس: ATAR 85 أو ما يعادله لخصم 10%، و90 لخصم 20%.
- الماجستير: معدل جامعي (WAM) 65 لخصم 10%، و75 لخصم 20%.
- مش مشمول: مسار الطب وطب الأسنان، والـ JD والـ MD وبعض البرامج المهنية.

شو بتغطي؟
- خصم سنوي 10% أو 20% من الرسوم طول مدة الدراسة الطبيعية بدوام كامل.
- ما بتنجمع مع خصومات أو منح أكاديمية ثانية من الجامعة.

كيف تقدّم؟
- ما في طلب منفصل: قدّم على البرنامج، والقبول بيقيّم أهليتك تلقائيًا لما ترفع كشف العلامات النهائي.

آخر موعد: ما في موعد منفصل للمنحة، بتنعطى مع عروض القبول لدخول 2027.',
  'منح دراسية',
  'جامعة غرب أستراليا',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول لدخول 2027',
  true, false, true,
  'https://www.uwa.edu.au/study/global-excellence-scholarship',
  'https://www.uwa.edu.au/study/global-excellence-scholarship',
  'The University of Western Australia', 'https://www.uwa.edu.au/study/global-excellence-scholarship',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'uwa-global-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'uwa-global-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'uwa-global-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التميّز من جامعة إكستر للبكالوريوس 2027 (15,000 جنيه بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'exeter-excellence-ug-2027',
  'منحة التميّز من جامعة إكستر للبكالوريوس 2027 (15,000 جنيه بالسنة)',
  true,
  'جامعة إكستر البريطانية بتعطي 150 منحة لطلاب البكالوريوس الدوليين بقيمة 15,000 جنيه خصم كل سنة. الجولة الأولى بتسكّر 4 آذار 2027 والثانية 29 نيسان 2027.',
  'منحة Exeter Excellence Undergraduate Scholarship من جامعة إكستر (University of Exeter) البريطانية، لدخول أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية، معه عرض قبول (مشروط أو نهائي) لسنة أولى ببرنامج بكالوريوس مؤهل.
- علامات AAB بالـ A-level أو ما يعادلها.
- الطب وبرامج التلمذة المهنية وكم برنامج ثاني مش مشمولين، وطلاب مركز الدراسات الدولية (ISC) ما بيحقلهم.

شو بتغطي؟
- خصم 15,000 جنيه إسترليني من الرسوم بالسنة الأولى، وبيتجدد كل سنة فيها رسوم كاملة.
- 150 منحة.

كيف تقدّم؟
- طلب أونلاين من قاعدة المنح بموقع الجامعة، فيه بيان شخصي لحد 300 كلمة على سؤالين (طموحاتك وكيف إكستر بتساعدك، وشو رح تضيف لمجتمع الجامعة).

آخر موعد: الجولة الأولى 4 آذار 2027 (النتائج لحد 6 نيسان)، والثانية 29 نيسان 2027 (النتائج لحد 27 أيار).',
  'منح دراسية',
  'جامعة إكستر',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-29',
  null,
  false, false, true,
  'https://www.exeter.ac.uk/v8media/universityofexeter/funding/documents/Important-information-TsCs-Exeter-Excellence-UG-2027_28.pdf',
  'https://www.exeter.ac.uk/v8media/universityofexeter/funding/documents/Important-information-TsCs-Exeter-Excellence-UG-2027_28.pdf',
  'University of Exeter', 'https://www.exeter.ac.uk/v8media/universityofexeter/funding/documents/Important-information-TsCs-Exeter-Excellence-UG-2027_28.pdf',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'exeter-excellence-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'exeter-excellence-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'exeter-excellence-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة مجموعة جامعة كوفنتري للطلاب الدوليين 2027-2028 (2,000 جنيه بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'coventry-group-scholarship-2027',
  'منحة مجموعة جامعة كوفنتري للطلاب الدوليين 2027-2028 (2,000 جنيه بالسنة)',
  true,
  'جامعة كوفنتري البريطانية بتعطي تلقائيًا الطلاب الدوليين الممولين لحالهم خصم 2,000 جنيه كل سنة للبكالوريوس والماجستير، بكل مواعيد الدخول بسنة 2027-2028.',
  'منحة Coventry University Group Scholarship من مجموعة جامعة كوفنتري في بريطانيا، لكل مواعيد الدخول بالسنتين 2026/27 و2027/28.

مين بقدر يقدّم؟
- طالب دولي (مش من بريطانيا أو الاتحاد الأوروبي) وممول نفسه، مش مبتعث.
- ببرنامج بكالوريوس أو ماجستير تدريسي بدوام كامل بأحد فروع الجامعة ببريطانيا (مش فرع فروتسواف أو أونلاين).

شو بتغطي؟
- خصم 2,000 جنيه إسترليني من الرسوم كل سنة (يعني 6,000 لبكالوريوس 3 سنين).
- ما بتنجمع مع منح أو خصومات ثانية.

كيف تقدّم؟
- ما في طلب منفصل: لازم تدفع عربون الـ CAS كامل بالموعد المكتوب بعرض القبول وتتسجّل.

آخر موعد: حسب موعد دفع العربون بعرض القبول، والجامعة عندها 6 مواعيد دخول بالسنة.',
  'منح دراسية',
  'جامعة كوفنتري',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية لكل مواعيد الدخول 2027-2028 (حسب موعد العربون بعرض القبول)',
  true, false, true,
  'https://www.coventry.ac.uk/international-students-hub/apply-for-a-scholarship/coventry-university-group-scholarship/',
  'https://www.coventry.ac.uk/international-students-hub/apply-for-a-scholarship/coventry-university-group-scholarship/',
  'Coventry University', 'https://www.coventry.ac.uk/international-students-hub/apply-for-a-scholarship/coventry-university-group-scholarship/',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'coventry-group-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'coventry-group-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'coventry-group-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة غريفيث الدولية للتفوق الأكاديمي في أستراليا 2027 (خصم 20%) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'griffith-intl-academic-merit-2027',
  'منحة جامعة غريفيث الدولية للتفوق الأكاديمي في أستراليا 2027 (خصم 20%)',
  true,
  'جامعة غريفيث الأسترالية بتعطي الطلاب الدوليين خصم 20% من الرسوم طول مدة البكالوريوس أو الماجستير، تلقائيًا لمعدل 4.5 من 7 أو أعلى، لكل فصول 2027.',
  'منحة International Academic Merit Scholarship من جامعة غريفيث (Griffith University) في كوينزلاند بأستراليا، لبداية الدراسة بأي فصل من 2027.

مين بقدر يقدّم؟
- مواطن أي دولة غير أستراليا ونيوزيلندا.
- معدل سابق 4.5 من 7 أو ما يعادله (الجامعة نشرت جدول تحويل)، ومحقق شروط القبول واللغة.
- دراسة بدوام كامل ببكالوريوس أو ماجستير تدريسي مؤهل. مش مشمول: الطب وطب الأسنان والـ MBA وبعض البرامج، والدبلومات والدكتوراه البحثية.
- التأجيل لـ 2028 بيلغي المنحة.

شو بتغطي؟
- خصم 20% من الرسوم الدراسية طول مدة البرنامج، طالما محافظ على الشروط.

كيف تقدّم؟
- ما في طلب منفصل: قدّم على البرنامج من صفحة القبول الدولي، والجامعة بتقيّم أهليتك، وإذا انقبلت بتطلع المنحة بعرض القبول.

آخر موعد: ما في موعد منفصل للمنحة، بس لازم تبدأ دراستك خلال 2027.',
  'منح دراسية',
  'جامعة غريفيث',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول لفصول 2027',
  true, false, true,
  'https://www.griffith.edu.au/international/scholarships-finance/scholarships/international-academic-merit-scholarship',
  'https://www.griffith.edu.au/international/scholarships-finance/scholarships/international-academic-merit-scholarship',
  'Griffith University', 'https://www.griffith.edu.au/international/scholarships-finance/scholarships/international-academic-merit-scholarship',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'griffith-intl-academic-merit-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'griffith-intl-academic-merit-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'griffith-intl-academic-merit-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح التميّز من جامعة ولونغونغ الأسترالية للبكالوريوس 2027 (خصم 30%) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'uow-university-excellence-2027',
  'منح التميّز من جامعة ولونغونغ الأسترالية للبكالوريوس 2027 (خصم 30%)',
  true,
  'جامعة ولونغونغ (UOW) بأستراليا بتعطي الطلاب الدوليين المتفوقين خصم 30% من رسوم البكالوريوس طول مدة الدراسة، تلقائيًا مع عرض القبول لبداية 2027.',
  'منحة University Excellence Scholarship من جامعة ولونغونغ (University of Wollongong) في أستراليا، للطلاب اللي بيبدأوا 2027.

مين بقدر يقدّم؟
- طالب دولي بنتائج ممتازة بالثانوية (ATAR أو شهادة ثانوية دولية معادلة)، أو ببرنامج تأسيسي أو دبلوم معتمد للدخول المباشر.
- دراسة بكالوريوس بدوام كامل بأحد فروع الجامعة بأستراليا.
- ما معك منحة أو رعاية أو خصم ثاني على نفس البرنامج.
- بعض التخصصات مش مشمولة، مثل الخدمة الاجتماعية وعلم النفس وعلوم الرياضة.

شو بتغطي؟
- خصم 30% من الرسوم الدراسية طول المدة الدنيا للبرنامج، بشرط معدل تراكمي 50 على الأقل.

كيف تقدّم؟
- ما في طلب منفصل: بتنحسب تلقائيًا، والعروض الصادرة من 12 حزيران 2026 لبداية 2027 بتتضمن المنحة للمؤهلين.

آخر موعد: ما في موعد منفصل للمنحة.',
  'منح دراسية',
  'جامعة ولونغونغ',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول لبداية 2027',
  true, false, true,
  'https://www.uow.edu.au/study/scholarships/international/university-excellence-scholarships/',
  'https://www.uow.edu.au/study/scholarships/international/university-excellence-scholarships/',
  'University of Wollongong', 'https://www.uow.edu.au/study/scholarships/international/university-excellence-scholarships/',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'uow-university-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'uow-university-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'uow-university-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح Think Big من جامعة بريستول للبكالوريوس للطلاب الدوليين 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bristol-think-big-ug-2027',
  'منح Think Big من جامعة بريستول للبكالوريوس للطلاب الدوليين 2027',
  true,
  'جامعة بريستول البريطانية بتفتح منح Think Big للطلاب الدوليين ببرامج البكالوريوس (والماجستير لسنة) لدخول أيلول 2027. ما بتحتاج قبول قبل ما تقدّم، وآخر موعد 19 آذار 2027.',
  'منحة Think Big Scholarships من جامعة بريستول (University of Bristol) البريطانية، لدخول أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية (Overseas)، قدّم أو رح يقدّم على برنامج مؤهل يبدأ أيلول 2027. ما بتحتاج عرض قبول قبل ما تقدّم على المنحة.
- البرامج المؤهلة: بكالوريوس لحد 4 سنين حضوري، أو ماجستير سنة حضوري. البرامج عن بعد أو أونلاين أو بدوام جزئي مش مشمولة.

شو بتغطي؟
- مبلغ من الرسوم الدراسية بيختلف حسب المنحة (الجامعة ما نشرت القيمة على هالصفحة).
- نفس الطلب بيدخلك كمان بمنح GREAT ومنح ثانية بالجامعة.

كيف تقدّم؟
- عبّي نموذج التقديم أونلاين من صفحة المنحة.

آخر موعد: 19 آذار 2027 الساعة 1 الظهر بتوقيت بريطانيا، والنتيجة بآخر أيار 2027.',
  'منح دراسية',
  'جامعة بريستول',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-03-19',
  null,
  false, false, true,
  'https://www.bristol.ac.uk/fees-funding/awards/think-big-undergraduate/',
  'https://www.bristol.ac.uk/fees-funding/awards/think-big-undergraduate/',
  'University of Bristol', 'https://www.bristol.ac.uk/fees-funding/awards/think-big-undergraduate/',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bristol-think-big-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'bristol-think-big-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'bristol-think-big-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة World Changers للتميّز العالمي من جامعة غلاسكو للبكالوريوس 2027 (لحد 40,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'glasgow-world-changers-global-excellence-2027',
  'منحة World Changers للتميّز العالمي من جامعة غلاسكو للبكالوريوس 2027 (لحد 40,000 جنيه)',
  true,
  'جامعة غلاسكو بتعطي طلاب البكالوريوس الدوليين من كل الدول العربية خصم سنوي لحد 10,000 جنيه (لحد 40,000 على 4 سنين)، تلقائيًا مع عرض القبول لدخول 2027.',
  'منحة World Changers Global Excellence Scholarship من جامعة غلاسكو (University of Glasgow) في اسكتلندا، لدخول البكالوريوس 2027.

مين بقدر يقدّم؟
- طالب جديد برسوم دولية (أو من الاتحاد الأوروبي)، وكل الدول العربية بقائمة الدول المؤهلة.
- معه عرض قبول لبكالوريوس 2027، وعلامات فوق حد الكلية: مثلًا AAB أو 36 بالـ IB لأغلب برامج الآداب والطب البيطري وعلوم الحياة، وA*AA أو 39 IB للقانون وبعض الهندسة والحاسوب.

شو بتغطي؟
- خصم سنوي من الرسوم: 10,000 جنيه بكلية الطب والطب البيطري وعلوم الحياة (40,000 على 4 سنين)، و7,000 بكلية الآداب (28,000 على 4 سنين). باقي الكليات حسب الجامعة.
- بتتجدد كل سنة مع تقدم أكاديمي مرضي، وما بتنجمع مع خصومات ثانية.

كيف تقدّم؟
- ما في طلب منفصل: المتقدمين اللي معهم عرض بيتقيّموا تلقائيًا وبيوصلهم القرار خلال أسبوعين من العرض.

آخر موعد: ما في موعد منفصل للمنحة، قدّم على البكالوريوس لدخول 2027.',
  'منح دراسية',
  'جامعة غلاسكو',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول لدخول 2027',
  true, false, true,
  'https://www.gla.ac.uk/scholarships/worldchangersglobalexcellencescholarship',
  'https://www.gla.ac.uk/scholarships/worldchangersglobalexcellencescholarship',
  'University of Glasgow', 'https://www.gla.ac.uk/scholarships/worldchangersglobalexcellencescholarship',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'glasgow-world-changers-global-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'glasgow-world-changers-global-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'glasgow-world-changers-global-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة High Fliers من جامعة برمنغهام للماجستير لطلاب مصر والإمارات 2027 (لحد 7,500 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'birmingham-pg-high-fliers-2027',
  'منحة High Fliers من جامعة برمنغهام للماجستير لطلاب مصر والإمارات 2027 (لحد 7,500 جنيه)',
  true,
  'جامعة برمنغهام بتعطي طلاب الماجستير المقيمين بمصر والإمارات خصم 7,500 جنيه إذا دفعوا العربون لحد 31 آذار 2027، أو 5,000 لحد 31 أيار 2027.',
  'منحة Postgraduate High Fliers Scholarship من جامعة برمنغهام (University of Birmingham) البريطانية، لدخول أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية ومقيم بإحدى الدول المؤهلة. من الدول العربية: مصر والإمارات.
- ماجستير تدريسي بدوام كامل (180 ساعة معتمدة) بحرم برمنغهام ببريطانيا (مش فرع دبي).
- ما معك منحة خارجية كاملة أو جزئية للرسوم.

شو بتغطي؟
- خصم 7,500 جنيه إسترليني من الرسوم إذا دفعت العربون قبل الموعد المبكر.
- خصم 5,000 جنيه إذا دفعت قبل الموعد النهائي.

كيف تقدّم؟
- ما في طلب منفصل: خذ عرض قبول لماجستير مؤهل وادفع عربون الرسوم قبل موعد المنحة.

آخر موعد: 31 آذار 2027 لخصم 7,500، و31 أيار 2027 لخصم 5,000 (الساعة 23:59 بتوقيت بريطانيا).',
  'منح دراسية',
  'جامعة برمنغهام',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-05-31',
  null,
  false, false, true,
  'https://www.birmingham.ac.uk/study/scholarships-funding/postgraduate-high-fliers-scholarship',
  'https://www.birmingham.ac.uk/study/scholarships-funding/postgraduate-high-fliers-scholarship',
  'University of Birmingham', 'https://www.birmingham.ac.uk/study/scholarships-funding/postgraduate-high-fliers-scholarship',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'birmingham-pg-high-fliers-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'birmingham-pg-high-fliers-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat union all select 'الإمارات') n
where o.slug = 'birmingham-pg-high-fliers-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة كلية الهندسة بجامعة ستراثكلايد للبكالوريوس الدولي 2027 (15% من الرسوم سنويًا) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'strathclyde-engineering-intl-ug-2027',
  'منحة كلية الهندسة بجامعة ستراثكلايد للبكالوريوس الدولي 2027 (15% من الرسوم سنويًا)',
  true,
  'جامعة ستراثكلايد بغلاسكو بتعطي طلاب البكالوريوس الدوليين بكلية الهندسة خصم 15% من الرسوم كل سنة (حوالي 4,670 جنيه)، تلقائيًا لدخول أيلول 2027. آخر موعد 13 أيلول 2027.',
  'منحة Faculty of Engineering International Scholarship for Undergraduate Study من جامعة ستراثكلايد (University of Strathclyde) في اسكتلندا، لدخول أيلول 2027.

مين بقدر يقدّم؟
- طالب دولي (من خارج الاتحاد الأوروبي) ممول نفسه، معه عرض قبول لبكالوريوس بدوام كامل بحرم غلاسكو.
- التخصصات: الهندسة بفروعها، العمارة، العمارة البحرية، تصميم المنتجات، الأطراف الصناعية، هندسة الرياضة.
- المبتعثين بالكامل من حكومة أو سفارة مش مؤهلين، ومنحة وحدة من الجامعة بالسنة.

شو بتغطي؟
- خصم 15% من الرسوم كل سنة دراسة (مثلًا حوالي 4,670 جنيه بالسنة الأولى لبرنامج رسومه 31,100).

كيف تقدّم؟
- ما في طلب: بتنعطى تلقائيًا لحاملي العروض المؤهلين، وبتنضاف لسجلك بعد ما تدفع العربون.
- للاستفسار: eng-scholarships@strath.ac.uk

آخر موعد: 13 أيلول 2027.',
  'منح دراسية',
  'جامعة ستراثكلايد',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-09-13',
  null,
  false, false, true,
  'https://www.strath.ac.uk/studywithus/scholarships/facultyofengineeringinternationalscholarship-undergraduate-september2027/',
  'https://www.strath.ac.uk/studywithus/scholarships/facultyofengineeringinternationalscholarship-undergraduate-september2027/',
  'University of Strathclyde', 'https://www.strath.ac.uk/studywithus/scholarships/facultyofengineeringinternationalscholarship-undergraduate-september2027/',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'strathclyde-engineering-intl-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'strathclyde-engineering-intl-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'strathclyde-engineering-intl-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== جائزة عميد كلية إدارة الأعمال بجامعة ستراثكلايد للماجستير الدولي 2027 (لحد 9,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'strathclyde-sbs-deans-excellence-2027',
  'جائزة عميد كلية إدارة الأعمال بجامعة ستراثكلايد للماجستير الدولي 2027 (لحد 9,000 جنيه)',
  true,
  'كلية ستراثكلايد لإدارة الأعمال بتعطي طلاب الماجستير الدوليين المتميزين خصم 7,000 لـ 9,000 جنيه لدخول أيلول 2027، بدون طلب منفصل. آخر موعد 31 تموز 2027.',
  'جائزة Strathclyde Business School Dean''s Excellence Award for International Students من جامعة ستراثكلايد في غلاسكو، لماجستير أيلول 2027.

مين بقدر يقدّم؟
- طالب برسوم دولية، ممول نفسه، معه عرض قبول لماجستير MSc مؤهل بكلية إدارة الأعمال بدوام كامل.
- التخصصات: المحاسبة والمالية، إدارة الأعمال، تحليل البيانات، الاقتصاد، ريادة الأعمال، الموارد البشرية، الإدارة، علم الإدارة، التسويق.
- البرامج أونلاين أو المدمجة مش مشمولة، والاختيار حسب التميّز.

شو بتغطي؟
- خصم بين 7,000 و9,000 جنيه إسترليني حسب رسوم البرنامج.

كيف تقدّم؟
- ما في طلب منفصل: حاملي العروض المؤهلين بيندرسوا تلقائيًا. الجامعة بتنصح ترفق سيرة ذاتية مع طلب القبول.
- المنح بتنعطى أول بأول من تشرين الثاني 2026، فالأحسن تقدّم بكير.

آخر موعد: 31 تموز 2027.',
  'منح دراسية',
  'جامعة ستراثكلايد',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-07-31',
  null,
  false, false, true,
  'https://www.strath.ac.uk/studywithus/scholarships/sbsdeansexcellencescholarshipforinternationalstudents-september2027/',
  'https://www.strath.ac.uk/studywithus/scholarships/sbsdeansexcellencescholarshipforinternationalstudents-september2027/',
  'University of Strathclyde', 'https://www.strath.ac.uk/studywithus/scholarships/sbsdeansexcellencescholarshipforinternationalstudents-september2027/',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'strathclyde-sbs-deans-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'strathclyde-sbs-deans-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'strathclyde-sbs-deans-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح كلية العلوم بجامعة ستراثكلايد للبكالوريوس الدولي 2027 (لحد 8,000 جنيه بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'strathclyde-science-intl-ug-2027',
  'منح كلية العلوم بجامعة ستراثكلايد للبكالوريوس الدولي 2027 (لحد 8,000 جنيه بالسنة)',
  true,
  'جامعة ستراثكلايد بغلاسكو بتعطي لحد 25 منحة بقيمة 7,000 لـ 8,000 جنيه بالسنة لطلاب البكالوريوس الدوليين بكلية العلوم، لدخول 2027/28. آخر موعد 20 آب 2027.',
  'منح Faculty of Science Undergraduate Scholarships for International Students من جامعة ستراثكلايد (University of Strathclyde) في اسكتلندا، للسنة 2027/28.

مين بقدر يقدّم؟
- طالب دولي جديد ممول نفسه، معه عرض قبول للسنة الأولى أو الثانية ببكالوريوس بدوام كامل بكلية العلوم بحرم غلاسكو.
- علامات ممتازة لحد الآن. تأجيل العرض بيلغي الأهلية، والمبتعثين بالكامل مش مؤهلين.
- التخصصات: الكيمياء الحيوية، الأحياء، العلوم الطبية الحيوية، الكيمياء، علوم الحاسوب، العلوم الجنائية، المناعة، الرياضيات والإحصاء، الأحياء الدقيقة، علم الأدوية، الصيدلة.

شو بتغطي؟
- 7,000 لـ 8,000 جنيه إسترليني بالسنة من الرسوم، كل سنين الدراسة بشرط التقدم الأكاديمي.
- لحد 25 منحة.

كيف تقدّم؟
- بعد العرض بيوصلك بالإيميل رابط نموذج المنحة خلال أسبوعين. المنح بتنعطى أول بأول، فقدّم بكير.
- للاستفسار: science-scholarships@strath.ac.uk

آخر موعد: 20 آب 2027.',
  'منح دراسية',
  'جامعة ستراثكلايد',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-08-20',
  null,
  false, false, true,
  'https://www.strath.ac.uk/studywithus/scholarships/facultyofscienceundergraduatescholarshipsforinternationalstudents/',
  'https://www.strath.ac.uk/studywithus/scholarships/facultyofscienceundergraduatescholarshipsforinternationalstudents/',
  'University of Strathclyde', 'https://www.strath.ac.uk/studywithus/scholarships/facultyofscienceundergraduatescholarshipsforinternationalstudents/',
  '2026-12-20 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'strathclyde-science-intl-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'strathclyde-science-intl-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'strathclyde-science-intl-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== زمالات INPhINIT Incoming من "لا كايشا" للدكتوراه بإسبانيا والبرتغال 2027 (ممولة بالكامل) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'inphinit-incoming-2027',
  'زمالات INPhINIT Incoming من "لا كايشا" للدكتوراه بإسبانيا والبرتغال 2027 (ممولة بالكامل)',
  true,
  'مؤسسة "لا كايشا" بتموّل دكتوراه 4 سنين بمراكز بحث متميزة بإسبانيا والبرتغال، لأي جنسية بمجالات STEM والصحة. آخر موعد 12 كانون الثاني 2027.',
  'زمالات Doctoral INPhINIT Fellowships – Incoming من مؤسسة "لا كايشا" (la Caixa Foundation)، لدورة 2027.

مين بقدر يقدّم؟
- باحثين من أي جنسية، بأول مسيرتهم البحثية (أقل من 4 سنين خبرة بحثية بآخر موعد).
- معك شهادة بتأهلك تبدأ دكتوراه بإسبانيا أو البرتغال، وما بلّشت دكتوراه قبل.
- ما عشت أو اشتغلت بإسبانيا أو البرتغال أكثر من 12 شهر بآخر 3 سنين.
- المجالات: العلوم والتكنولوجيا والهندسة والرياضيات (STEM)، ومنها علوم الحياة والصحة.
- لازم إثبات لغة إنجليزية.

شو بتغطي؟
- تمويل كامل لحد 4 سنين: عقد عمل وراتب، تكاليف البحث، والرسوم الدراسية.
- برنامج تدريب متعدد التخصصات.

كيف تقدّم؟
- بتختار مشروع من مراكز البحث المعتمدة وبتقدّم أونلاين من موقع المؤسسة.
- النتائج بتطلع 13 أيار 2027.

آخر موعد: 12 كانون الثاني 2027، الساعة 2 الظهر بتوقيت إسبانيا.',
  'زمالات',
  'مؤسسة لا كايشا',
  'إسبانيا',
  'FULLY_FUNDED',
  '2027-01-12',
  null,
  false, true, true,
  'https://lacaixafoundation.org/en/doctoral-inphinit-fellowships-incoming-call',
  'https://lacaixafoundation.org/en/doctoral-inphinit-fellowships-incoming-call',
  'la Caixa Foundation', 'https://lacaixafoundation.org/en/doctoral-inphinit-fellowships-incoming-call',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'inphinit-incoming-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'inphinit-incoming-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'inphinit-incoming-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح سلام بجامعة ألستر للفلسطينيات 2027 (ممولة بالكامل) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ulster-salam-palestine-2027',
  'منح سلام بجامعة ألستر للفلسطينيات 2027 (ممولة بالكامل)',
  true,
  'جامعة ألستر بإيرلندا الشمالية بتعطي 6 منح كاملة لنساء فلسطينيات من الضفة وغزة للبكالوريوس والماجستير والدكتوراه والطب. آخر موعد 15 كانون الثاني 2027.',
  'منح Salam Scholarships من جامعة ألستر (Ulster University) بإيرلندا الشمالية، لدخول 2027/28.

مين بقدر يقدّم؟
- امرأة فلسطينية مقيمة بالأراضي الفلسطينية ومعها هوية فلسطينية أو مقدسية. الأولوية للضفة وغزة والمخيمات.
- من غزة: مؤهلة إذا لسا ساكنة فيها أو اضطرت تطلع بسبب الحرب.
- محتاجة ماديًا وما بتقدر تدرس برا بدون دعم.
- ما درست بجامعة برا الضفة وغزة وإسرائيل، وما معك شهادة بنفس المستوى اللي بتقدّمي عليه.

شو بتغطي؟
- الرسوم والسكن كاملين، الفيزا ورسوم التأمين الصحي، تذكرة سفر سنوية، وراتب شهري للمعيشة.
- منحة 1,000 جنيه للمواد، و1,000 جنيه بالسنة للبحث (للدكتوراه).
- 6 منح: 2 بكالوريوس، 1 ماجستير، 1 دكتوراه، 2 طب (MBBS).

كيف تقدّمي؟
- عبّي نموذج التقديم أونلاين من صفحة المنحة وأرفقي صفحة الهوية. كشوف العلامات والمالية واللغة بتنطلب بس إذا انختارتي للمقابلة.
- لازم عرض قبول غير مشروط بالتخصص، والجامعة بتنصح تستني نتيجة المنحة قبل ما تقدّمي على التخصص.

آخر موعد: 15 كانون الثاني 2027، الساعة 11:59 بالليل بتوقيت بريطانيا.',
  'منح دراسية',
  'جامعة ألستر',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-01-15',
  null,
  false, true, true,
  'https://www.ulster.ac.uk/scholarships/the-salam-scholarships',
  'https://www.ulster.ac.uk/scholarships/the-salam-scholarships',
  'Ulster University', 'https://www.ulster.ac.uk/scholarships/the-salam-scholarships',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ulster-salam-palestine-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير' union all select 'دكتوراه') d
where o.slug = 'ulster-salam-palestine-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'فلسطين' as nat) n
where o.slug = 'ulster-salam-palestine-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح سانت أندروز للطلاب الفلسطينيين STEPS للماجستير 2027 (ممولة بالكامل) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'st-andrews-steps-palestine-2027',
  'منح سانت أندروز للطلاب الفلسطينيين STEPS للماجستير 2027 (ممولة بالكامل)',
  true,
  'جامعة سانت أندروز باسكتلندا بتعطي منحتين كاملات للفلسطينيين لماجستير سنة، بتغطي الرسوم والسكن وراتب شهري وتذكرة. آخر موعد 8 نيسان 2027.',
  'منح St Andrews Education for Palestinian Students (STEPS) من جامعة سانت أندروز (University of St Andrews) في اسكتلندا، لدخول أيلول 2027.

مين بقدر يقدّم؟
- جنسية فلسطينية، ورسومك "دولية" (Overseas)، ودراسة بدوام كامل.
- ما معك شهادة دراسات عليا ولا عم تدرسها.
- معك عرض قبول بماجستير سنة واحدة بسانت أندروز قبل آخر موعد للمنحة.
- الأولوية لسكان الضفة وغزة والمخيمات، وللي نزحوا من غزة مؤخرًا.

شو بتغطي؟
- الرسوم كاملة، السكن، 450 جنيه راتب شهري، تذكرة ذهاب وإياب، وتكاليف الفيزا والتأمين الصحي.
- منحتين، لمدة سنة.

الأوراق المطلوبة
- شهادة لغة إنجليزية سارية.
- توصيتين: وحدة أكاديمية ووحدة من صاحب عمل أو قائد مجتمعي.

آخر موعد: 8 نيسان 2027. النتائج بأسبوع 3 أيار 2027.',
  'منح دراسية',
  'جامعة سانت أندروز',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-04-08',
  null,
  false, false, true,
  'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/postgraduate-scholarships/st-andrews-education-for-palestinian-students/',
  'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/postgraduate-scholarships/st-andrews-education-for-palestinian-students/',
  'University of St Andrews', 'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/postgraduate-scholarships/st-andrews-education-for-palestinian-students/',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'st-andrews-steps-palestine-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'st-andrews-steps-palestine-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'فلسطين' as nat) n
where o.slug = 'st-andrews-steps-palestine-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة HESPAL بجامعة ساسكس لأساتذة الجامعات الفلسطينية 2027 (ممولة بالكامل) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'sussex-hespal-2027',
  'منحة HESPAL بجامعة ساسكس لأساتذة الجامعات الفلسطينية 2027 (ممولة بالكامل)',
  true,
  'منحة كاملة من برنامج HESPAL (المجلس الثقافي البريطاني) للدراسة بجامعة ساسكس، لموظفي الجامعات الفلسطينية المرشّحين من جامعاتهم. آخر موعد 15 آذار 2027.',
  'منحة HESPAL (Higher Education Scholarships for the Palestinian Territories) بجامعة ساسكس (University of Sussex)، لدخول 2027.

مين بقدر يقدّم؟
- مواطن فلسطيني مقيم بالأراضي الفلسطينية، وموظف حاليًا بجامعة فلسطينية بترشّحك.
- بكالوريوس من جامعة فلسطينية بتقدير "جيد جدًا" على الأقل.
- بتتعهد كتابيًا ترجع على فلسطين وتشتغل بجامعتك بعد الدراسة.

شو بتغطي؟
- إعفاء كامل من الرسوم ومنحة معيشة.
- بدل وصول، بدل رسالة، وراتب شهري للمعيشة.

كيف تقدّم؟
- التفاصيل الكاملة والتقديم عن طريق موقع المجلس الثقافي البريطاني بفلسطين، وبتحتاج ترشيح من جامعتك.

آخر موعد: 15 آذار 2027، الساعة 11:59 بالليل بتوقيت غرينتش.',
  'منح دراسية',
  'جامعة ساسكس',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-03-15',
  null,
  false, false, true,
  'https://www.sussex.ac.uk/study/fees-funding/masters-scholarships/view/2015-HESPAL-Higher-Education-Scholarships-Scheme-for-the-Palestinian-Territories',
  'https://www.sussex.ac.uk/study/fees-funding/masters-scholarships/view/2015-HESPAL-Higher-Education-Scholarships-Scheme-for-the-Palestinian-Territories',
  'University of Sussex', 'https://www.sussex.ac.uk/study/fees-funding/masters-scholarships/view/2015-HESPAL-Higher-Education-Scholarships-Scheme-for-the-Palestinian-Territories',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'sussex-hespal-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'sussex-hespal-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'فلسطين' as nat) n
where o.slug = 'sussex-hespal-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة دعم الخريجين من كلية لندن للاقتصاد LSE للماجستير 2027 (5,000 لـ 20,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'lse-graduate-support-scheme-2027',
  'منحة دعم الخريجين من كلية لندن للاقتصاد LSE للماجستير 2027 (5,000 لـ 20,000 جنيه)',
  true,
  'كلية لندن للاقتصاد بتعطي من 5,000 لـ 20,000 جنيه حسب الحاجة المادية لطلاب الماجستير من كل الجنسيات. آخر موعد 22 نيسان 2027.',
  'منحة Graduate Support Scheme من كلية لندن للاقتصاد والعلوم السياسية (LSE)، لدخول 2027/28.

مين بقدر يقدّم؟
- طلاب الماجستير بالمقررات من كل الجنسيات (محليين ودوليين).
- البرامج: الماجستير العادي، الماجستير المزدوج وماجستير السنتين، وبرامج MPA.
- المنحة على أساس الحاجة المادية مش التفوق الأكاديمي.

شو بتغطي؟
- مبلغ من 5,000 لـ 20,000 جنيه إسترليني حسب حاجتك.

كيف تقدّم؟
- قدّم على القبول أول، بعدين بتوصلك بوابة الطلبات (GAP) وفيها نموذج الدعم المالي (GFSA). عبّيه مع قسم البيان الشخصي.
- التمويل محدود، فقدّم بكير. الردود من أيار 2027، وإذا ما وصلك شي لـ 31 تموز 2027 فالطلب ما انقبل.

آخر موعد: 22 نيسان 2027.',
  'منح دراسية',
  'كلية لندن للاقتصاد',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-22',
  null,
  false, false, true,
  'https://www.lse.ac.uk/study-at-lse/graduate/fees-and-funding/graduate-support-scheme',
  'https://www.lse.ac.uk/study-at-lse/graduate/fees-and-funding/graduate-support-scheme',
  'London School of Economics', 'https://www.lse.ac.uk/study-at-lse/graduate/fees-and-funding/graduate-support-scheme',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'lse-graduate-support-scheme-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'lse-graduate-support-scheme-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'lse-graduate-support-scheme-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح Imperial Inspires للبكالوريوس الدولي بإمبريال كوليدج 2027 (15,000 جنيه بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'imperial-inspires-ug-2027',
  'منح Imperial Inspires للبكالوريوس الدولي بإمبريال كوليدج 2027 (15,000 جنيه بالسنة)',
  true,
  'إمبريال كوليدج لندن بتعطي 150 منحة بقيمة 15,000 جنيه بالسنة لطلاب البكالوريوس الدوليين بالهندسة والعلوم والطب والأعمال. آخر موعد 5 شباط 2027.',
  'منح Imperial Inspires Scholarships للبكالوريوس من إمبريال كوليدج لندن (Imperial College London)، لدخول 2027/28.

مين بقدر يقدّم؟
- أي طالب بيدفع الرسوم الدولية (Overseas)، بغض النظر عن الجنسية.
- طالب جديد بيقدّم بدوام كامل على بكالوريوس بالهندسة أو العلوم الطبيعية أو الطب أو كلية الأعمال.

شو بتغطي؟
- 15,000 جنيه إسترليني بالسنة لكل سنين الدراسة.
- 150 منحة.

كيف تقدّم؟
1. قدّم على إمبريال عن طريق UCAS لحد 13 كانون الثاني 2027.
2. إذا كنت مؤهل بتوصلك دعوة لتقديم المنحة، مع بيان دافع اختياري (250 كلمة).
3. النتائج بالإيميل لحد 30 نيسان 2027.

آخر موعد: 5 شباط 2027 لطلب المنحة (وطلب UCAS لازم يكون قبل 13 كانون الثاني).',
  'منح دراسية',
  'إمبريال كوليدج لندن',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-02-05',
  null,
  false, false, true,
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/imperial-inspires-scholarships-undergraduate-20272028.php',
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/imperial-inspires-scholarships-undergraduate-20272028.php',
  'Imperial College London', 'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/imperial-inspires-scholarships-undergraduate-20272028.php',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'imperial-inspires-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'imperial-inspires-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'imperial-inspires-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة إكستر للماجستير للطلاب المصريين 2027 (خصم 10,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'exeter-pgt-egypt-2027',
  'منحة جامعة إكستر للماجستير للطلاب المصريين 2027 (خصم 10,000 جنيه)',
  true,
  'جامعة إكستر البريطانية بتخصم 10,000 جنيه من رسوم السنة الأولى للماجستير للطلاب المصريين، تلقائيًا مع القبول. آخر موعد 31 آب 2027.',
  'منحة University of Exeter Postgraduate Taught Scholarships 2027/28 for Egypt من جامعة إكستر (University of Exeter).

مين بقدر يقدّم؟
- مواطن مصري أو حامل جواز مصري، ورسومك دولية.
- معك عرض قبول بماجستير بالمقررات بأحد الأقسام المؤهلة، يبدأ أيلول 2027 أو كانون الثاني 2028.
- ممول نفسك، وما بتنجمع مع منح إكستر الثانية.
- مستثنى: الدبلومات والشهادات العليا، والبرامج أونلاين أو عن بعد، وبعض البرامج المسمّاة.

شو بتغطي؟
- خصم 10,000 جنيه إسترليني من رسوم السنة الأولى.

كيف تقدّم؟
- ما في طلب منفصل: المنحة بتنعطى تلقائيًا للمؤهلين لما يحققوا شروط العرض ويدفعوا العربون ويسجلوا.

آخر موعد: 31 آب 2027.',
  'منح دراسية',
  'جامعة إكستر',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-08-31',
  null,
  false, false, true,
  'https://www.exeter.ac.uk/study/funding/award/?id=5962',
  'https://www.exeter.ac.uk/study/funding/award/?id=5962',
  'University of Exeter', 'https://www.exeter.ac.uk/study/funding/award/?id=5962',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'exeter-pgt-egypt-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'exeter-pgt-egypt-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat) n
where o.slug = 'exeter-pgt-egypt-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة نائب الرئيس بجامعة دندي للبكالوريوس لطلاب الشرق الأوسط، دخول كانون الثاني 2027 (4,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'dundee-vc-middle-east-ug-jan-2027',
  'منحة نائب الرئيس بجامعة دندي للبكالوريوس لطلاب الشرق الأوسط، دخول كانون الثاني 2027 (4,000 جنيه)',
  true,
  'جامعة دندي باسكتلندا بتعطي 4,000 جنيه لطلاب البكالوريوس الدوليين المقيمين بدول غرب آسيا، لدخول كانون الثاني 2027. آخر موعد 31 كانون الثاني 2027.',
  'منحة Vice Chancellor''s Middle East Undergraduate Scholarship (January 2027) من جامعة دندي (University of Dundee) في اسكتلندا.

مين بقدر يقدّم؟
- رسومك دولية، ومقيم بدولة من دول غرب آسيا (الشرق الأوسط).
- معك عرض قبول ببكالوريوس مؤهل يبدأ كانون الثاني 2027 (مش الطب وطب الأسنان).
- كل منحة إلها شروط تفصيلية بصفحتها، فراجعها قبل التقديم.

شو بتغطي؟
- 4,000 جنيه إسترليني من الرسوم.

ملاحظة: إذا بدك دخول أيلول 2027، في منح ثانية بنفس الصفحة (3,000 و1,000 جنيه) بمواعيد بتشرين الأول 2027.

آخر موعد: 31 كانون الثاني 2027.',
  'منح دراسية',
  'جامعة دندي',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-01-31',
  null,
  false, false, true,
  'https://www.dundee.ac.uk/scholarships/undergraduate-middle-east',
  'https://www.dundee.ac.uk/scholarships/undergraduate-middle-east',
  'University of Dundee', 'https://www.dundee.ac.uk/scholarships/undergraduate-middle-east',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'dundee-vc-middle-east-ug-jan-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'dundee-vc-middle-east-ug-jan-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat union all select 'فلسطين' union all select 'سوريا' union all select 'لبنان' union all select 'العراق' union all select 'السعودية' union all select 'الإمارات' union all select 'الكويت' union all select 'قطر' union all select 'البحرين' union all select 'عُمان' union all select 'اليمن') n
where o.slug = 'dundee-vc-middle-east-ug-jan-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة World Changers Glasgow للماجستير بجامعة غلاسكو 2027 (خصم 5,000 جنيه للأردن ولبنان وفلسطين وسوريا) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'glasgow-world-changers-glasgow-2027',
  'منحة World Changers Glasgow للماجستير بجامعة غلاسكو 2027 (خصم 5,000 جنيه للأردن ولبنان وفلسطين وسوريا)',
  true,
  'جامعة غلاسكو بتخصم 5,000 جنيه من رسوم الماجستير لطلاب من دول محددة منها الأردن ولبنان وفلسطين وسوريا، تلقائيًا ومن غير عدد محدد.',
  'منحة World Changers Glasgow Scholarship من جامعة غلاسكو (University of Glasgow)، لدخول أيلول 2027 أو كانون الثاني 2028.

مين بقدر يقدّم؟
- مواطن من دولة من الدول المحددة، ومنها من الدول العربية: الأردن، لبنان، فلسطين، سوريا.
- رسومك دولية، ومسجل ببرنامج ماجستير مؤهل (القائمة بصفحة المنحة).

شو بتغطي؟
- خصم 5,000 جنيه إسترليني من الرسوم.
- عدد المنح مفتوح.

كيف تقدّم؟
- ما في طلب منفصل: المنحة تلقائية وبتنطبق عند التسجيل، وبيوصلك تأكيد بعد عرض القبول بفترة قصيرة.
- ما بتنجمع مع منحة ثانية من الجامعة، وبتنسحب إذا عندك ممول خارجي كامل.

آخر موعد: تلقائية مع عرض القبول (دخول أيلول 2027 أو كانون الثاني 2028).',
  'منح دراسية',
  'جامعة غلاسكو',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027)',
  true, false, true,
  'https://www.gla.ac.uk/scholarships/worldchangersglasgowscholarship',
  'https://www.gla.ac.uk/scholarships/worldchangersglasgowscholarship',
  'University of Glasgow', 'https://www.gla.ac.uk/scholarships/worldchangersglasgowscholarship',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'glasgow-world-changers-glasgow-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'glasgow-world-changers-glasgow-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat union all select 'لبنان' union all select 'فلسطين' union all select 'سوريا') n
where o.slug = 'glasgow-world-changers-glasgow-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== جائزة العميد للتميّز بكلية الهندسة بجامعة ستراثكلايد للماجستير الدولي 2027 (9,000 لـ 12,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'strathclyde-eng-deans-excellence-pgt-2027',
  'جائزة العميد للتميّز بكلية الهندسة بجامعة ستراثكلايد للماجستير الدولي 2027 (9,000 لـ 12,000 جنيه)',
  true,
  'جامعة ستراثكلايد بتخصم من 9,000 لـ 12,000 جنيه من رسوم ماجستير الهندسة للطلاب الدوليين المتفوقين، تلقائيًا. آخر موعد 30 تموز 2027.',
  'جائزة Faculty of Engineering: Dean''s International Excellence Award for Masters Study (September 2027) من جامعة ستراثكلايد (University of Strathclyde) بغلاسكو.

مين بقدر يقدّم؟
- طالب دولي (مش من الاتحاد الأوروبي) ممول نفسه، معه عرض قبول بماجستير هندسة بدوام كامل بحرم غلاسكو لدخول أيلول 2027.
- عادة لازم معدل يعادل مرتبة الشرف الأولى البريطانية (First Class).
- المبتعثين بالكامل من حكومة أو سفارة مش مؤهلين.

شو بتغطي؟
- خصم من 9,000 لـ 12,000 جنيه إسترليني من الرسوم.

كيف تقدّم؟
- ما في طلب: كل حاملي العروض المؤهلين بينأخذوا بعين الاعتبار تلقائيًا، والمنحة بتظهر بسجلك بعد ما تدفع العربون.
- منحة وحدة بس من ستراثكلايد بالسنة.

آخر موعد: 30 تموز 2027.',
  'منح دراسية',
  'جامعة ستراثكلايد',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-07-30',
  null,
  false, false, true,
  'https://www.strath.ac.uk/studywithus/scholarships/engineeringdeansinternationalexcellenceaward-september2027/',
  'https://www.strath.ac.uk/studywithus/scholarships/engineeringdeansinternationalexcellenceaward-september2027/',
  'University of Strathclyde', 'https://www.strath.ac.uk/studywithus/scholarships/engineeringdeansinternationalexcellenceaward-september2027/',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'strathclyde-eng-deans-excellence-pgt-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'strathclyde-eng-deans-excellence-pgt-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'strathclyde-eng-deans-excellence-pgt-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التميّز الدولية بكلية العلوم بجامعة ستراثكلايد للماجستير 2027 (8,000 أو 10,000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'strathclyde-science-intl-excellence-pgt-2027',
  'منحة التميّز الدولية بكلية العلوم بجامعة ستراثكلايد للماجستير 2027 (8,000 أو 10,000 جنيه)',
  true,
  'جامعة ستراثكلايد بتخصم 8,000 أو 10,000 جنيه من رسوم ماجستير العلوم للطلاب الدوليين الجدد لدخول أيلول 2027. آخر موعد 29 تموز 2027.',
  'منحة Faculty of Science International Excellence Scholarship for Postgraduate Taught Masters Students من جامعة ستراثكلايد (University of Strathclyde)، لدخول أيلول 2027.

مين بقدر يقدّم؟
- طالب دولي جديد (مش من الاتحاد الأوروبي) ممول نفسه، معه عرض قبول بماجستير بكلية العلوم بدوام كامل بالحرم.
- المبتعثين بالكامل مش مؤهلين، وماجستير Drug Discovery with AI مستثنى.

شو بتغطي؟
- خصم 8,000 أو 10,000 جنيه إسترليني من الرسوم (ما بينحسب من العربون).
- عدد كبير من المنح.

كيف تقدّم؟
- من رابط التقديم اللي بيجي مع عرض القبول. المنح بتنعطى أول بأول، فقدّم بكير.
- للاستفسار: science-scholarships@strath.ac.uk

آخر موعد: 29 تموز 2027.',
  'منح دراسية',
  'جامعة ستراثكلايد',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-07-29',
  null,
  false, false, true,
  'https://www.strath.ac.uk/studywithus/scholarships/facultyofscienceinternationalexcellencescholarshipforpostgraduatetaughtmastersstudents/',
  'https://www.strath.ac.uk/studywithus/scholarships/facultyofscienceinternationalexcellencescholarshipforpostgraduatetaughtmastersstudents/',
  'University of Strathclyde', 'https://www.strath.ac.uk/studywithus/scholarships/facultyofscienceinternationalexcellencescholarshipforpostgraduatetaughtmastersstudents/',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'strathclyde-science-intl-excellence-pgt-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'strathclyde-science-intl-excellence-pgt-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'strathclyde-science-intl-excellence-pgt-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح ماجستير إدارة الأعمال MBA بكلية ستراثكلايد للأعمال 2027 (خصم 35% لـ 45%) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'strathclyde-sbs-mba-2027',
  'منح ماجستير إدارة الأعمال MBA بكلية ستراثكلايد للأعمال 2027 (خصم 35% لـ 45%)',
  true,
  'كلية ستراثكلايد للأعمال بتخصم من 35% لـ 45% من رسوم الـ MBA بدوام كامل لدخول أيلول 2027، تلقائيًا بعد مقابلة القبول. آخر موعد 31 تموز 2027.',
  'منح Strathclyde Business School Full Time MBA Scholarships (September 2027) من جامعة ستراثكلايد (University of Strathclyde).

مين بقدر يقدّم؟
- أي طالب (ومنهم الدوليين) ممول نفسه، معه عرض قبول بالـ MBA بدوام كامل لأيلول 2027.
- المبتعثين بالكامل من حكومة أو سفارة مش مؤهلين، والبرامج أونلاين والمدمجة مستثناة.

شو بتغطي؟
- خصم من 35% لـ 45% من رسوم سنة 2027/28 حسب قوة ملفك.

كيف تقدّم؟
- ما في طلب منفصل: إذا معك عرض ونجحت بمقابلة القبول، بتنأخذ بعين الاعتبار تلقائيًا.
- المنح بتنعطى أول بأول من 12 تشرين الثاني 2026. للاستفسار: sbs.admissions@strath.ac.uk

آخر موعد: 31 تموز 2027.',
  'منح دراسية',
  'جامعة ستراثكلايد',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-07-31',
  null,
  false, false, true,
  'https://www.strath.ac.uk/studywithus/scholarships/sbsfulltimembascholarshipsseptember2027/',
  'https://www.strath.ac.uk/studywithus/scholarships/sbsfulltimembascholarshipsseptember2027/',
  'University of Strathclyde', 'https://www.strath.ac.uk/studywithus/scholarships/sbsfulltimembascholarshipsseptember2027/',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'strathclyde-sbs-mba-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'strathclyde-sbs-mba-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'strathclyde-sbs-mba-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح التفوق الدولية بجامعة هدرسفيلد 2027 (لحد 4,000 جنيه بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'huddersfield-intl-merit-2027',
  'منح التفوق الدولية بجامعة هدرسفيلد 2027 (لحد 4,000 جنيه بالسنة)',
  true,
  'جامعة هدرسفيلد البريطانية بتخصم لحد 4,000 جنيه بالسنة لطلاب البكالوريوس والماجستير الدوليين حسب علاماتهم، تلقائيًا مع عرض القبول.',
  'منح Merit-based Scholarships للطلاب الدوليين من جامعة هدرسفيلد (University of Huddersfield)، لدخول أيلول 2027 أو كانون الثاني 2028.

مين بقدر يقدّم؟
- طالب دولي بيدفع الرسوم الدولية وممول نفسه، ببكالوريوس أو ماجستير بالمقررات أو PGCE بدوام كامل بالحرم.
- مستثنى: ماجستير البحث، الدراسة عن بعد، وبعض البرامج اللي فيها سنة تدريب.

شو بتغطي؟
- البكالوريوس: 4,000 جنيه بالسنة (AAB)، 2,500 (ABB)، أو 1,500 للقبول العادي.
- الماجستير: 4,000 جنيه (مرتبة أولى)، 2,500 (2:1)، أو 1,500 للقبول العادي.
- ما بتنجمع مع منح ثانية. وفي كمان خصم دفع مبكر لحد 1,000 جنيه إذا دفعت العربون قبل 2 أيار 2027.

كيف تقدّم؟
- قدّم على التخصص بس، وبتنأخذ بعين الاعتبار تلقائيًا وبيوصلك القرار برسالة العرض.

آخر موعد: تلقائية مع عرض القبول (دخول 2027).',
  'منح دراسية',
  'جامعة هدرسفيلد',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027)',
  true, false, true,
  'https://www.hud.ac.uk/international/scholarships/',
  'https://www.hud.ac.uk/international/scholarships/',
  'University of Huddersfield', 'https://www.hud.ac.uk/international/scholarships/',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'huddersfield-intl-merit-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'huddersfield-intl-merit-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'huddersfield-intl-merit-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الملاذ بجامعة برونيل للبكالوريوس 2027 (رسوم وسكن مجاني للاجئين وطالبي اللجوء ببريطانيا) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'brunel-sanctuary-2027',
  'منحة الملاذ بجامعة برونيل للبكالوريوس 2027 (رسوم وسكن مجاني للاجئين وطالبي اللجوء ببريطانيا)',
  true,
  'جامعة برونيل بلندن بتعفي اللاجئين وطالبي اللجوء ببريطانيا من رسوم البكالوريوس وبتعطيهم سكن مجاني بالحرم. آخر موعد 23 نيسان 2027.',
  'منحة Brunel Sanctuary Scholarship 2027/8 من جامعة برونيل (Brunel University London).

مين بقدر يقدّم؟
- مقيم ببريطانيا ومعك وضع لجوء معترف فيه: طالب لجوء مسموحلك تدرس، لاجئ (ومنهم برنامج إعادة توطين السوريين)، حماية إنسانية، إقامة تقديرية، لمّ شمل، أو إقامة لأسباب حقوق الإنسان.
- رسومك "محلية" (Home)، ومعك عرض قبول غير مشروط ومؤكد لحد 31 آب 2027.
- بكالوريوس بدوام كامل (مع سنة تأسيسية) يبدأ أيلول 2027.

شو بتغطي؟
- إعفاء كامل من الرسوم لكل سنين البكالوريوس (لحد 4 سنين، أو 5 للطب).
- سكن مجاني بالحرم (غرفة مفردة بحمام) لحد 52 أسبوع بالسنة.

ملاحظة: المنحة مش لجنسية معينة، بس لازم تكون ببريطانيا وعندك هالوضع القانوني.

آخر موعد: 23 نيسان 2027.',
  'منح دراسية',
  'جامعة برونيل',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-23',
  null,
  false, false, true,
  'https://brunel.ac.uk/scholarships/brunel-sanctuary-scholarship-terms-and-conditions',
  'https://brunel.ac.uk/scholarships/brunel-sanctuary-scholarship-terms-and-conditions',
  'Brunel University London', 'https://brunel.ac.uk/scholarships/brunel-sanctuary-scholarship-terms-and-conditions',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'brunel-sanctuary-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'brunel-sanctuary-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'brunel-sanctuary-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الملاذ بجامعة سانت أندروز 2027 (للاجئين وطالبي اللجوء ببريطانيا، ممولة بالكامل) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'st-andrews-sanctuary-2027',
  'منحة الملاذ بجامعة سانت أندروز 2027 (للاجئين وطالبي اللجوء ببريطانيا، ممولة بالكامل)',
  true,
  'جامعة سانت أندروز بتعطي 5 منح كاملة على الأقل للاجئين وطالبي اللجوء ببريطانيا، بكالوريوس وماجستير ودكتوراه. آخر موعد 21 نيسان 2027.',
  'منحة St Andrews Sanctuary Scholarship من جامعة سانت أندروز (University of St Andrews)، لدخول 2027.

مين بقدر يقدّم؟
- معك وضع رسمي من وزارة الداخلية البريطانية: طالب لجوء، لاجئ، حماية إنسانية، أو إقامة محدودة أو تقديرية، مع خلفية هجرة قسرية.
- رسومك محلية (Home)، ومحتاج ماديًا (بتنفحص حالتك المادية).
- المنحة مش لجنسية معينة، بس لازم تكون ببريطانيا وعندك هالوضع.

شو بتغطي؟
- الرسوم اللي ما بيغطيها التمويل الحكومي.
- السكن لحد قيمة غرفة مفردة بوجبات.
- 110 جنيه بالأسبوع للمعيشة (39 أسبوع للبكالوريوس، 52 للدراسات العليا).
- 5 منح كاملة على الأقل، وممكن تنقسم لمنح 50%.

آخر موعد: 21 نيسان 2027. النتائج بأسبوع 24 أيار 2027.',
  'منح دراسية',
  'جامعة سانت أندروز',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-04-21',
  null,
  false, false, true,
  'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/undergraduate-and-postgraduate-scholarships/st-andrews-sanctuary-scholarship/',
  'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/undergraduate-and-postgraduate-scholarships/st-andrews-sanctuary-scholarship/',
  'University of St Andrews', 'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/undergraduate-and-postgraduate-scholarships/st-andrews-sanctuary-scholarship/',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'st-andrews-sanctuary-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير' union all select 'دكتوراه') d
where o.slug = 'st-andrews-sanctuary-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'st-andrews-sanctuary-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الملاذ بجامعة إكستر 2027 (للاجئين وطالبي اللجوء ببريطانيا، بكالوريوس ودكتوراه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'exeter-sanctuary-2027',
  'منحة الملاذ بجامعة إكستر 2027 (للاجئين وطالبي اللجوء ببريطانيا، بكالوريوس ودكتوراه)',
  true,
  'جامعة إكستر بتعطي 3 منح كاملة للاجئين وطالبي اللجوء ببريطانيا: إعفاء من الرسوم ومنحة معيشة للبكالوريوس والدكتوراه. آخر موعد 30 نيسان 2027.',
  'منحة Sanctuary Scholarship من جامعة إكستر (University of Exeter)، لدخول 2027/28.

مين بقدر يقدّم؟
- موجود ببريطانيا، وطالب لجوء أو معك وضع محدد (إقامة محدودة، لاجئ، حماية إنسانية)، ومش مؤهل لتمويل Student Finance England. أفراد عائلة المؤهلين كمان بقدروا يقدّموا.
- بكالوريوس أو دكتوراه بدوام كامل. الطب والماجستير مستثنيين.
- المنحة مش لجنسية معينة.

شو بتغطي؟
- البكالوريوس: إعفاء كامل من الرسوم، 11,500 جنيه بالسنة للمعيشة، و2,300 جنيه منحة إضافية.
- الدكتوراه: إعفاء من الرسوم، منحة معيشة 21,805 جنيه بالسنة (رح تزيد بـ 2027/28)، ومخصص بحث.
- 3 منح.

مواعيد مهمة
- طلب القبول: لحد 16 نيسان 2027.
- النتائج: 4 حزيران 2027 للبكالوريوس، و25 حزيران للدكتوراه.

آخر موعد: 30 نيسان 2027.',
  'منح دراسية',
  'جامعة إكستر',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-04-30',
  null,
  false, false, true,
  'https://www.exeter.ac.uk/study/funding/award/?id=2750',
  'https://www.exeter.ac.uk/study/funding/award/?id=2750',
  'University of Exeter', 'https://www.exeter.ac.uk/study/funding/award/?id=2750',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'exeter-sanctuary-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'دكتوراه') d
where o.slug = 'exeter-sanctuary-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'exeter-sanctuary-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الملاذ بجامعة كينغستون للبكالوريوس 2027 (رسوم مغطاة و6,900 جنيه بالسنة لطالبي اللجوء) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'kingston-sanctuary-2027',
  'منح الملاذ بجامعة كينغستون للبكالوريوس 2027 (رسوم مغطاة و6,900 جنيه بالسنة لطالبي اللجوء)',
  true,
  'جامعة كينغستون بلندن بتعطي 4 منح لطالبي اللجوء ببريطانيا: إعفاء من رسوم البكالوريوس و6,900 جنيه بالسنة للمعيشة. آخر موعد 31 آذار 2027.',
  'منح Sanctuary Scholarships من جامعة كينغستون (Kingston University London)، لدخول أيلول 2027.

مين بقدر يقدّم؟
- طالب لجوء ببريطانيا بسبب هجرة قسرية، ومش مؤهل لتمويل Student Finance بسبب وضعك.
- معك عرض قبول ببكالوريوس بكينغستون للسنة الجاية.
- المنحة مش لجنسية معينة، بس لازم تكون ببريطانيا وعندك هالوضع.

شو بتغطي؟
- إعفاء من الرسوم الدراسية.
- 6,900 جنيه بالسنة للمعيشة.
- 4 منح بالسنة.

آخر موعد: 31 آذار 2027.',
  'منح دراسية',
  'جامعة كينغستون',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-03-31',
  null,
  false, false, true,
  'https://www.kingston.ac.uk/study/fees-and-funding/sanctuary-scholarships',
  'https://www.kingston.ac.uk/study/fees-and-funding/sanctuary-scholarships',
  'Kingston University', 'https://www.kingston.ac.uk/study/fees-and-funding/sanctuary-scholarships',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'kingston-sanctuary-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'kingston-sanctuary-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'kingston-sanctuary-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة القبول الدولية بجامعة أوتاوا للبرامج الإنجليزية (7,500 دولار كندي بالفصل، لحد 60,000) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'uottawa-intl-english-admission-2027',
  'منحة القبول الدولية بجامعة أوتاوا للبرامج الإنجليزية (7,500 دولار كندي بالفصل، لحد 60,000)',
  true,
  'جامعة أوتاوا بكندا بتعطي تلقائيًا 7,500 دولار كندي بكل فصل (لحد 60,000 على 4 سنين) لطلاب البكالوريوس الدوليين بمعدل 80% وفوق.',
  'منحة International English Admission Scholarship من جامعة أوتاوا (University of Ottawa) بكندا، للطلاب اللي بيبدأوا من فصل شتاء 2026 وبعده.

مين بقدر يقدّم؟
- طالب دولي معه تصريح دراسة، مقبول جديد ببكالوريوس بالإنجليزي بكليات الآداب، الهندسة، العلوم الصحية، العلوم، العلوم الاجتماعية، أو كلية تيلفر للإدارة.
- معدل قبول 80% على الأقل، ودراسة بدوام كامل (مش بمسار الانغماس الفرنسي).
- مستثنى: حاملي الجنسية الكندية المزدوجة واللي بيدفعوا رسوم محلية.

شو بتغطي؟
- 7,500 دولار كندي بكل فصل، بتتجدد لحد 12 دفعة (حوالي 60,000 على شهادة 4 سنين) طول ما أنت بدوام كامل بنفس الكليات.
- عدد المنح مفتوح.
- إذا معدلك 95% وفوق، في كمان منحة التميّز الأكاديمي (10,000 دولار لمرة وحدة، 100 منحة) وبتنجمع معها.

كيف تقدّم؟
- المنحة تلقائية، بس قدّم على القبول بالبرنامج.

آخر موعد: تلقائية مع عرض القبول (حسب مواعيد القبول بالجامعة).',
  'منح دراسية',
  'جامعة أوتاوا',
  'كندا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول',
  true, false, true,
  'https://www.uottawa.ca/study/fees-financial-support/international-english-scholarship',
  'https://www.uottawa.ca/study/fees-financial-support/international-english-scholarship',
  'University of Ottawa', 'https://www.uottawa.ca/study/fees-financial-support/international-english-scholarship',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'uottawa-intl-english-admission-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'uottawa-intl-english-admission-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'uottawa-intl-english-admission-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== جائزة التميّز في الرسوم الدولية بجامعة كونكورديا للدكتوراه (تخفيض الرسوم لمستوى كيبك، حوالي 47,000 دولار) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'concordia-intl-tuition-award-phd-2027',
  'جائزة التميّز في الرسوم الدولية بجامعة كونكورديا للدكتوراه (تخفيض الرسوم لمستوى كيبك، حوالي 47,000 دولار)',
  true,
  'جامعة كونكورديا بمونتريال بتنزّل رسوم كل طلاب الدكتوراه الدوليين لمستوى رسوم سكان كيبك تلقائيًا مع القبول، يعني توفير حوالي 47,000 دولار كندي.',
  'جائزة International Tuition Award of Excellence من جامعة كونكورديا (Concordia University) بمونتريال، كندا.

مين بقدر يقدّم؟
- طالب دولي جديد مقبول ببرنامج دكتوراه بكونكورديا.
- مش مؤهل إذا عندك تمويل ثاني بنزّل رسومك لمستوى كيبك (مثل ابتعاث من جهة ثانية أو بعض منح الحكومات).

شو بتغطي؟
- بتنزّل رسومك لمستوى رسوم سكان كيبك، وقيمتها حوالي 47,463 دولار كندي.
- بتضل تدفع رسوم كيبك والرسوم الإضافية والتأمين الصحي.

كيف تقدّم؟
- طلب القبول نفسه هو طلب الجائزة. كل طلاب الدكتوراه الدوليين بياخذوها مع القبول، إلا اللي رسومهم مدفوعة من جهات خارجية.

آخر موعد: تلقائية مع القبول (حسب موعد القبول ببرنامج الدكتوراه).',
  'منح دراسية',
  'جامعة كونكورديا',
  'كندا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع القبول بالدكتوراه',
  true, false, true,
  'https://www.concordia.ca/gradstudies/funding/entrance-awards/international-tuition-award-of-excellence.html',
  'https://www.concordia.ca/gradstudies/funding/entrance-awards/international-tuition-award-of-excellence.html',
  'Concordia University', 'https://www.concordia.ca/gradstudies/funding/entrance-awards/international-tuition-award-of-excellence.html',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'concordia-intl-tuition-award-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'concordia-intl-tuition-award-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'concordia-intl-tuition-award-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التفوق الدولية بجامعة كوينزلاند للتكنولوجيا QUT (خصم 25% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'qut-international-merit-2027',
  'منحة التفوق الدولية بجامعة كوينزلاند للتكنولوجيا QUT (خصم 25% من الرسوم)',
  true,
  'جامعة QUT ببريسبن بتخصم 25% من الرسوم بكل فصل لطلاب البكالوريوس والماجستير الدوليين المتفوقين، تلقائيًا مع عرض القبول.',
  'منحة QUT International Merit Scholarship من جامعة كوينزلاند للتكنولوجيا (Queensland University of Technology) بأستراليا.

مين بقدر يقدّم؟
- طالب دولي جديد ببكالوريوس أو ماجستير بالمقررات، بكل المجالات (الأعمال والقانون، الصناعات الإبداعية والتعليم، الهندسة، الصحة، العلوم).
- محقق شروط القبول الأكاديمية واللغة، ومعك عرض قبول ببرنامج مؤهل.
- الحد الأدنى للمعدل بيختلف حسب البلد. للماجستير: معدل 5.5 من 7 لبكالوريوس غير أسترالي.
- المنحة على أساس العلامات بس.

شو بتغطي؟
- 25% من الرسوم بكل فصل طول الدراسة، بشرط تحافظ على المستوى الأكاديمي.
- ممكن تشمل عضوية كلية التميّز بالجامعة.

كيف تقدّم؟
- ما في طلب منفصل: الجامعة بتقيّم شهاداتك مع طلب القبول، وبتوصلك المنحة مع عرض القبول. إذا ما وصلتك، بتقدر تطلب مراجعة قبل ما تبلّش.

آخر موعد: تلقائية مع عرض القبول (دخول 2027).',
  'منح دراسية',
  'جامعة كوينزلاند للتكنولوجيا',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027)',
  true, false, true,
  'https://www.qut.edu.au/study/fees-and-scholarships/scholarships/international-merit-scholarship',
  'https://www.qut.edu.au/study/fees-and-scholarships/scholarships/international-merit-scholarship',
  'Queensland University of Technology', 'https://www.qut.edu.au/study/fees-and-scholarships/scholarships/international-merit-scholarship',
  '2026-12-23 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'qut-international-merit-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'qut-international-merit-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'qut-international-merit-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة القادة العالميين بجامعة لينكولن (خصم 50% من رسوم سنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'lincoln-global-leaders-2027',
  'منحة القادة العالميين بجامعة لينكولن (خصم 50% من رسوم سنة)',
  true,
  'جامعة لينكولن البريطانية بتخصم نص رسوم السنة الأولى لطلاب البكالوريوس والماجستير الدوليين المتميزين، بطلب منفصل لدخول سبتمبر 2027.',
  'منحة Global Leaders Scholarship من جامعة لينكولن (University of Lincoln) ببريطانيا.

مين بقدر يقدّم؟
- طالب دولي (رسوم دولية، مش Home fee) معه عرض قبول ببرنامج بكالوريوس أو ماجستير بالمقررات يبلّش سبتمبر 2027 أو يناير 2028.
- للبكالوريوس: علامات ثانوية بتعادل 128 نقطة UCAS أو أكثر.
- للماجستير: بكالوريوس بتقدير جيد جدًا (2:1) أو ما يعادله.
- المنحة تنافسية: بتنحكم على تميّزك الأكاديمي والشخصي ونشاطاتك.

شو بتغطي؟
- خصم 50% من الرسوم الدراسية لسنة دراسية وحدة.

الأوراق المطلوبة
- نموذج طلب المنحة على موقع الجامعة.
- آخر كشف علامات إذا لسا بتدرس.

آخر موعد: 7 يونيو 2027 لدخول سبتمبر 2027 (ولدخول يناير 2028: 18 أكتوبر 2027). الجامعة بترد خلال 10 أيام عمل تقريبًا.',
  'منح دراسية',
  'جامعة لينكولن',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-06-07',
  '7 يونيو 2027 (دخول سبتمبر 2027)',
  false, false, true,
  'https://www.lincoln.ac.uk/studywithus/scholarshipsandbursaries/thelincolngloballeadersscholarship/',
  'https://www.lincoln.ac.uk/studywithus/scholarshipsandbursaries/thelincolngloballeadersscholarship/',
  'University of Lincoln', 'https://www.lincoln.ac.uk/studywithus/scholarshipsandbursaries/thelincolngloballeadersscholarship/',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'lincoln-global-leaders-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'lincoln-global-leaders-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'lincoln-global-leaders-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة كيل العالمية للماجستير (خصم لحد 5000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'keele-pg-global-2027',
  'منحة كيل العالمية للماجستير (خصم لحد 5000 جنيه)',
  true,
  'جامعة كيل البريطانية بتخصم 3000 لـ 5000 جنيه من رسوم الماجستير للطلاب الدوليين حسب تقدير البكالوريوس، تلقائيًا لدخول 2027/28.',
  'منحة Postgraduate Global Scholarship من جامعة كيل (Keele University) ببريطانيا، لدخول السنة الدراسية 2027/28.

مين بقدر يقدّم؟
- طالب دولي بيدفع رسومه بنفسه (مش ممول من حكومة أو جهة).
- مقبول ببرنامج ماجستير أو دبلوم عالي بالمقررات مدته سنة أو أكثر بدوام كامل، بحرم الجامعة.
- مش مشمول: الدكتوراه والـ MPhil والشهادات القصيرة والـ PGCE والبرامج أونلاين.

شو بتغطي؟
- خصم لمرة وحدة من الرسوم حسب تقدير البكالوريوس: امتياز (First) = 5000 جنيه، جيد جدًا (2:1) = 4000، جيد (2:2) = 3000.
- ما بتنجمع مع منح أو خصومات ثانية من الجامعة.

كيف تقدّم؟
- ما في طلب منفصل: الجامعة بتقيّمك تلقائيًا لما تقدّم على البرنامج.

آخر موعد: تلقائية مع عرض القبول (دخول 2027/28).',
  'منح دراسية',
  'جامعة كيل',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027/28)',
  true, false, true,
  'https://www.keele.ac.uk/study/postgraduatestudy/tuitionfeesandfunding/postgraduatefunding/postgraduatebursariesandscholarshipsinternational/postgraduateglobalscholarshipinternational2027',
  'https://www.keele.ac.uk/study/postgraduatestudy/tuitionfeesandfunding/postgraduatefunding/postgraduatebursariesandscholarshipsinternational/postgraduateglobalscholarshipinternational2027',
  'Keele University', 'https://www.keele.ac.uk/study/postgraduatestudy/tuitionfeesandfunding/postgraduatefunding/postgraduatebursariesandscholarshipsinternational/postgraduateglobalscholarshipinternational2027',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'keele-pg-global-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'keele-pg-global-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'keele-pg-global-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة كيل العالمية للبكالوريوس (3000 جنيه بكل سنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'keele-ug-global-2027',
  'منحة كيل العالمية للبكالوريوس (3000 جنيه بكل سنة)',
  true,
  'جامعة كيل البريطانية بتخصم 3000 جنيه من رسوم كل سنة دراسية لطلاب البكالوريوس الدوليين اللي بحققوا شروط القبول، تلقائيًا لدخول سبتمبر 2027.',
  'منحة Undergraduate Global Scholarship من جامعة كيل (Keele University) ببريطانيا.

مين بقدر يقدّم؟
- طالب دولي بيدفع رسومه بنفسه، مقبول ببكالوريوس بدوام كامل يبلّش سبتمبر 2027 (أو سنة تكميلية Top-up).
- لازم تحقق أو تتجاوز شروط القبول المنشورة لتخصصك.
- مش مشمول: السنة التأسيسية، الطب، الطب البيطري، والبرامج أونلاين.

شو بتغطي؟
- خصم 3000 جنيه من الرسوم بكل سنة دراسية، لحد 4 سنين (من غير سنة التدريب).

كيف تقدّم؟
- ما في طلب منفصل: بتنعطى تلقائيًا بعد ما توصل الجامعة شهاداتك الرسمية.

آخر موعد: تلقائية مع عرض القبول (دخول سبتمبر 2027).',
  'منح دراسية',
  'جامعة كيل',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول سبتمبر 2027)',
  true, false, true,
  'https://www.keele.ac.uk/study/undergraduate/tuitionfeesandfunding/undergraduatefunding/undergraduatebursariesandscholarshipsinternationalstudents/thekeeleugglobalscholarship2027/',
  'https://www.keele.ac.uk/study/undergraduate/tuitionfeesandfunding/undergraduatefunding/undergraduatebursariesandscholarshipsinternationalstudents/thekeeleugglobalscholarship2027/',
  'Keele University', 'https://www.keele.ac.uk/study/undergraduate/tuitionfeesandfunding/undergraduatefunding/undergraduatebursariesandscholarshipsinternationalstudents/thekeeleugglobalscholarship2027/',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'keele-ug-global-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'keele-ug-global-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'keele-ug-global-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الملاذ (Article 26) بجامعة كيل لطالبي اللجوء ببريطانيا =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'keele-article26-sanctuary-2027',
  'منحة الملاذ (Article 26) بجامعة كيل لطالبي اللجوء ببريطانيا',
  true,
  'إعفاء كامل من الرسوم ومصروف سنوي لطالبي اللجوء وأصحاب الإقامة المؤقتة ببريطانيا اللي ما بقدروا ياخدوا تمويل حكومي، للبكالوريوس والماجستير.',
  'منحة Article 26 Sanctuary Scholarship من جامعة كيل (Keele University) ببريطانيا، لدخول 2027.

مين بقدر يقدّم؟
- طالب لجوء قدّم على صفة لاجئ ببريطانيا، أو صاحب إقامة مؤقتة (مثل Limited Leave to Remain)، أو تابع لهم.
- ما بتقدر تاخد تمويل حكومي بريطاني بسبب وضع إقامتك، ومعك إثبات.
- الأولوية للي ساكنين قريب من الجامعة.
- مناسبة مثلًا للسوريين واليمنيين والسودانيين والفلسطينيين المقيمين ببريطانيا بهالأوضاع.

شو بتغطي؟
- إعفاء كامل من الرسوم لحد 4 سنين.
- 1200 جنيه نقدًا بالسنة للمعيشة، و250 جنيه بالسنة لمصاريف الدراسة.
- دعم شخصي طول الدراسة.
- ما بتغطي كل مصاريف المعيشة، فلازم تثبت إنك بتقدر تغطي الباقي.
- العدد: منحتين للبكالوريوس ووحدة للماجستير.

الأوراق المطلوبة
- نموذج الطلب أونلاين مع بيان عن وضعك المادي.
- بيان دعم من شخص مرجعي وإثبات لوضعك.
- طلب قبول بالبرنامج عن طريق قسم القبول.

آخر موعد: التقديم بيفتح 18 يناير 2027 وبيسكّر 23 أبريل 2027. المقابلات بصيف 2027.',
  'منح دراسية',
  'جامعة كيل',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-23',
  '23 أبريل 2027 (التقديم بيفتح 18 يناير 2027)',
  false, false, true,
  'https://www.keele.ac.uk/study/postgraduatestudy/tuitionfeesandfunding/postgraduatefunding/postgraduatebursariesandscholarshipsinternational/article26sanctuaryscholarships2027/',
  'https://www.keele.ac.uk/study/postgraduatestudy/tuitionfeesandfunding/postgraduatefunding/postgraduatebursariesandscholarshipsinternational/article26sanctuaryscholarships2027/',
  'Keele University', 'https://www.keele.ac.uk/study/postgraduatestudy/tuitionfeesandfunding/postgraduatefunding/postgraduatebursariesandscholarshipsinternational/article26sanctuaryscholarships2027/',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'keele-article26-sanctuary-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'keele-article26-sanctuary-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'keele-article26-sanctuary-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التميّز العالمية بجامعة تيسايد (2000 جنيه) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'teesside-global-excellence-2027',
  'منحة التميّز العالمية بجامعة تيسايد (2000 جنيه)',
  true,
  'جامعة تيسايد البريطانية بتخصم 2000 جنيه من رسوم السنة الأولى للطلاب الدوليين بالبكالوريوس والماجستير، بدون طلب منفصل، لدخول سبتمبر 2027.',
  'منحة Global Excellence Scholarship من جامعة تيسايد (Teesside University) ببريطانيا.

مين بقدر يقدّم؟
- طالب دولي بدوام كامل، معه عرض قبول ببكالوريوس أو ماجستير بالمقررات بحرم ميدلزبره أو دارلينغتون.
- مش مشمول: السنة التأسيسية والدكتوراه والبرامج أونلاين أو خارج بريطانيا.
- لازم تقبل العرض وتدفع العربون قبل ما تنضاف المنحة.

شو بتغطي؟
- خصم 2000 جنيه من رسوم أول سنة دراسية كاملة.
- الأعداد محدودة، وما بتنجمع مع منحة ثانية من الجامعة.

كيف تقدّم؟
- ما في طلب منفصل: لجنة المنح بتقيّمك من طلب القبول (وممكن مقابلة).

آخر موعد: لازم يكون معك عرض قبول قبل 25 أبريل 2027 لدخول سبتمبر 2027 (و28 فبراير 2027 لدخول مايو 2027).',
  'منح دراسية',
  'جامعة تيسايد',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-25',
  'عرض قبول قبل 25 أبريل 2027 (دخول سبتمبر 2027)',
  false, false, true,
  'https://www.tees.ac.uk/sections/international/global_excellence_scholarship.cfm',
  'https://www.tees.ac.uk/sections/international/global_excellence_scholarship.cfm',
  'Teesside University', 'https://www.tees.ac.uk/sections/international/global_excellence_scholarship.cfm',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'teesside-global-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'teesside-global-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'teesside-global-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة المدير للتميّز بجامعة أبرتاي (لحد 7000 جنيه بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'abertay-principals-excellence-global-2027',
  'منحة المدير للتميّز بجامعة أبرتاي (لحد 7000 جنيه بالسنة)',
  true,
  'جامعة أبرتاي باسكتلندا بتخصم لحد 7000 جنيه بالسنة من رسوم الطلاب الدوليين بالبكالوريوس والماجستير، تقييم تلقائي لدخول 2027/28.',
  'منحة Principal''''s Excellence Scholarship - Global من جامعة أبرتاي (Abertay University) بمدينة دندي باسكتلندا.

مين بقدر يقدّم؟
- طالب برسوم دولية، معه عرض قبول ببكالوريوس أو ماجستير بالمقررات بدوام كامل بالحرم، ومحقق كل شروط العرض.
- الطلاب اللي بدخلوا مباشرة على السنة الثانية أو أعلى كمان مؤهلين.
- الجامعة بتستهدف طلاب من أفريقيا والأمريكيتين وآسيا وأوروبا والشرق الأوسط.

شو بتغطي؟
- لحد 7000 جنيه بالسنة من الرسوم، لحد 4 سنين.
- إذا انجمعت مع منحة أبرتاي الدولية: 4000 من هاي و3000 من الثانية، فالمجموع 7000 بالسنة.

كيف تقدّم؟
- ما في طلب منفصل: بيقيّموك من طلب القبول والبيان الشخصي، وبتوصلك النتيجة بالإيميل بعد العرض.

آخر موعد: تقييم تلقائي مع عرض القبول (دخول 2027/28). للاستفسار: international@abertay.ac.uk.',
  'منح دراسية',
  'جامعة أبرتاي',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027/28)',
  true, false, true,
  'https://www.abertay.ac.uk/study-apply/money-fees-and-funding/scholarships/principals-excellence-scholarship-global',
  'https://www.abertay.ac.uk/study-apply/money-fees-and-funding/scholarships/principals-excellence-scholarship-global',
  'Abertay University', 'https://www.abertay.ac.uk/study-apply/money-fees-and-funding/scholarships/principals-excellence-scholarship-global',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'abertay-principals-excellence-global-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'abertay-principals-excellence-global-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'abertay-principals-excellence-global-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الرئيس للتميّز الدولي بجامعة ألبرتا (لحد 120 ألف دولار كندي) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ualberta-presidents-intl-distinction-2027',
  'منحة الرئيس للتميّز الدولي بجامعة ألبرتا (لحد 120 ألف دولار كندي)',
  true,
  'جامعة ألبرتا الكندية بتمنح 25 طالب دولي جديد لحد 120 ألف دولار كندي على 4 سنين للبكالوريوس. آخر موعد 10 يناير 2027.',
  'منحة President''''s International Distinction Scholarship من جامعة ألبرتا (University of Alberta) بكندا، لدخول سبتمبر 2027.

مين بقدر يقدّم؟
- طالب دولي جديد بيدخل سنة أولى بكالوريوس بفيزا دراسة.
- لازم تقدّم أول على برنامج بكالوريوس بالجامعة، بعدين تعبّي طلب المنح الموحّد.
- الاختيار على التفوق الأكاديمي والقيادة والإنجازات.

شو بتغطي؟
- لحد 120,000 دولار كندي على 4 سنين، لـ 25 طالب بالسنة.
- نفس الطلب الموحّد بيدخّلك على منح ثانية للدوليين مثل منحة القائد الدولي (لحد 15,000).

كيف تقدّم؟
- قدّم على البكالوريوس، بعدين على طلب المنح عن طريق بوابة Awards Hub بالجامعة.

آخر موعد: 10 يناير 2027 (نافذة طلبات المنح من 1 أكتوبر 2026). العروض بتبلّش أول الشتاء.',
  'منح دراسية',
  'جامعة ألبرتا',
  'كندا',
  'PARTIALLY_FUNDED',
  '2027-01-10',
  '10 يناير 2027',
  false, false, true,
  'https://www.ualberta.ca/en/admissions/tuition-and-scholarships/international-entrance-scholarships/index.html',
  'https://www.ualberta.ca/en/admissions/tuition-and-scholarships/international-entrance-scholarships/index.html',
  'University of Alberta', 'https://www.ualberta.ca/en/admissions/tuition-and-scholarships/international-entrance-scholarships/index.html',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ualberta-presidents-intl-distinction-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'ualberta-presidents-intl-distinction-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ualberta-presidents-intl-distinction-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة القائد الدولي بجامعة ألبرتا (لحد 15 ألف دولار كندي) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ualberta-intl-leader-2027',
  'منحة القائد الدولي بجامعة ألبرتا (لحد 15 ألف دولار كندي)',
  true,
  'منحة لحد 15 ألف دولار كندي لطلاب البكالوريوس الدوليين الجدد بجامعة ألبرتا، على أساس القيادة والإنجاز. آخر موعد 10 يناير 2027.',
  'منحة University of Alberta International Leader Scholarship من جامعة ألبرتا بكندا، لدخول سبتمبر 2027.

مين بقدر يقدّم؟
- طالب دولي جديد بيدخل سنة أولى بكالوريوس.
- الاختيار على أساس القيادة (بالمدرسة أو المجتمع) والإنجاز الأكاديمي.
- لازم تقدّم على برنامج بكالوريوس قبل ما تقدّم على المنح.

شو بتغطي؟
- لحد 15,000 دولار كندي.
- غير هيك، الجامعة بتعطي تلقائيًا منحة القبول الدولية (لحد 10,000) حسب معدل القبول.

كيف تقدّم؟
- طلب المنح الموحّد على بوابة Awards Hub، مع مقالات عن قيادتك ونشاطاتك.

آخر موعد: 10 يناير 2027.',
  'منح دراسية',
  'جامعة ألبرتا',
  'كندا',
  'PARTIALLY_FUNDED',
  '2027-01-10',
  '10 يناير 2027',
  false, false, true,
  'https://www.ualberta.ca/en/admissions/tuition-and-scholarships/international-entrance-scholarships/index.html',
  'https://www.ualberta.ca/en/admissions/tuition-and-scholarships/international-entrance-scholarships/index.html',
  'University of Alberta', 'https://www.ualberta.ca/en/admissions/tuition-and-scholarships/international-entrance-scholarships/index.html',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ualberta-intl-leader-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'ualberta-intl-leader-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ualberta-intl-leader-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة بادوفا للتميّز الدولي (8000 يورو بالسنة + إعفاء من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'padova-intl-excellence-2027',
  'منحة بادوفا للتميّز الدولي (8000 يورو بالسنة + إعفاء من الرسوم)',
  true,
  'جامعة بادوفا الإيطالية بتعطي الطلاب الدوليين المتفوقين 8000 يورو بالسنة وإعفاء من الرسوم للبكالوريوس والماجستير بالإنجليزي، تلقائيًا مع طلب القبول 2027/28.',
  'برنامج Padua International Excellence Scholarship من جامعة بادوفا (University of Padova) بإيطاليا، للسنة الدراسية 2027/28.

مين بقدر يقدّم؟
- طالب مش إيطالي (إلا إذا معه جنسية ثانية) ومش مقيم بإيطاليا.
- بيقدّم على بكالوريوس أو ماجستير بيندرّس بالإنجليزي.
- للبكالوريوس: شهادة ثانوية أجنبية. للماجستير: شهادة جامعية أجنبية.

شو بتغطي؟
- 8000 يورو إجمالي بالسنة (على دفعتين 4000).
- إعفاء من الرسوم الجامعية (بتدفع بس الضريبة الإقليمية والطوابع).
- لحد 3 سنين للبكالوريوس وسنتين للماجستير، حسب استمرار الشروط.

كيف تقدّم؟
- ما في طلب منفصل: لما تقدّم على برنامج مؤهل عن طريق apply.unipd.it بتدخل تلقائيًا بالمنافسة.

آخر موعد: نافذة التقديم الثانية لمعظم البرامج بتسكّر 1 مارس 2027.',
  'منح دراسية',
  'جامعة بادوفا',
  'إيطاليا',
  'PARTIALLY_FUNDED',
  '2027-03-01',
  '1 مارس 2027 (نافذة التقديم الثانية)',
  false, false, true,
  'https://www.unipd.it/en/padua-international-excellence-scholarship-programme',
  'https://www.unipd.it/en/padua-international-excellence-scholarship-programme',
  'University of Padova', 'https://www.unipd.it/en/padua-international-excellence-scholarship-programme',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'padova-intl-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'padova-intl-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'padova-intl-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة جامعة سنغافورة الوطنية NUS للطلاب الدوليين (بكالوريوس) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'nus-intl-undergrad-2027',
  'منحة جامعة سنغافورة الوطنية NUS للطلاب الدوليين (بكالوريوس)',
  true,
  'منحة NUS بتغطي رسوم البكالوريوس المدعومة ومصروف معيشة وسكن سنوي للطلاب الدوليين المتفوقين. التقديم على القبول لحد 17 فبراير 2027.',
  'منحة NUS International Undergraduate Scholarship من جامعة سنغافورة الوطنية (National University of Singapore)، للسنة الدراسية 2027/28.

مين بقدر يقدّم؟
- طالب من أي جنسية غير سنغافورة، بيدخل بكالوريوس بدوام كامل (مش طالب تحويل).
- علامات ثانوية ممتازة، نشاطات لامنهجية قوية، وروح قيادية.

شو بتغطي؟
- 100% من الرسوم المدعومة (بعد منحة وزارة التعليم Tuition Grant، واللازم تقبلها).
- 5800 دولار سنغافوري بالسنة للمعيشة، و5000 بالسنة للسكن، و1750 مرة وحدة للكمبيوتر.

انتبه
- المنحة نفسها ما عليها التزام، بس منحة الوزارة بتلزمك تشتغل 3 سنين بشركة مسجلة بسنغافورة بعد التخرج (للطب وطب الأسنان التزام أطول مع وزارة الصحة).

كيف تقدّم؟
- ما في طلب منفصل: بتنعتبر تلقائيًا مع طلب القبول. المرشحين بتوصلهم مقابلات من يناير لـ يوليو، والنتائج قبل منتصف يوليو.

آخر موعد: طلب القبول بالشهادات الدولية (ومنها IB) من 16 ديسمبر 2026 لـ 17 فبراير 2027.',
  'منح دراسية',
  'جامعة سنغافورة الوطنية',
  'سنغافورة',
  'FULLY_FUNDED',
  '2027-02-17',
  '17 فبراير 2027 (طلب القبول)',
  false, true, true,
  'https://nus.edu.sg/oam/scholarships/scholarships-for-freshmen-international-students/nus-international-undergraduate-scholarship',
  'https://nus.edu.sg/oam/scholarships/scholarships-for-freshmen-international-students/nus-international-undergraduate-scholarship',
  'National University of Singapore', 'https://nus.edu.sg/oam/scholarships/scholarships-for-freshmen-international-students/nus-international-undergraduate-scholarship',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'nus-intl-undergrad-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'nus-intl-undergrad-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'nus-intl-undergrad-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة تخفيض الرسوم بجامعة ريتسوميكان آسيا والمحيط الهادئ APU باليابان (30% لـ 100%) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'apu-tuition-reduction-sept-2027',
  'منحة تخفيض الرسوم بجامعة ريتسوميكان آسيا والمحيط الهادئ APU باليابان (30% لـ 100%)',
  true,
  'جامعة APU اليابانية بتخفض رسوم البكالوريوس للطلاب الدوليين من 30% لـ 100% طول الدراسة، مع طلب القبول لدخول سبتمبر 2027.',
  'منحة APU Tuition Reduction Scholarship من جامعة ريتسوميكان آسيا والمحيط الهادئ (Ritsumeikan Asia Pacific University) بمدينة بيبو باليابان. الدراسة بالإنجليزي.

مين بقدر يقدّم؟
- طالب دولي بيقدّم على بكالوريوس من برّا اليابان.
- لازم تكون إقامتك باليابان "طالب" (Student) وقت الدراسة.
- الاختيار على الأوراق والمقابلة المسجّلة والوضع المادي للعائلة.

شو بتغطي؟
- تخفيض 100% أو 80% أو 65% أو 50% أو 30% من الرسوم، للمدة الأصلية للدراسة (لحد 8 فصول)، بشرط النجاح بالمراجعة الأكاديمية كل فصل.

الأوراق المطلوبة
- طلب القبول أونلاين مع مقالين (200 كلمة لكل واحد).
- رسالة توصية من أستاذ بيعرفك من 6 شهور على الأقل.
- مقابلة مسجّلة.

آخر موعد (دخول سبتمبر 2027، من خارج اليابان): الجولة الرابعة لحد 20 يناير 2027، والخامسة لحد 3 مارس 2027. التقديم بكير بيزيد فرصك.',
  'منح دراسية',
  'جامعة ريتسوميكان آسيا والمحيط الهادئ',
  'اليابان',
  'PARTIALLY_FUNDED',
  '2027-03-03',
  '20 يناير 2027 أو 3 مارس 2027 (دخول سبتمبر 2027)',
  false, false, true,
  'https://admissions.apu.ac.jp/costs_scholarships/before_enrollment',
  'https://admissions.apu.ac.jp/costs_scholarships/before_enrollment',
  'Ritsumeikan Asia Pacific University', 'https://admissions.apu.ac.jp/costs_scholarships/before_enrollment',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'apu-tuition-reduction-sept-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'apu-tuition-reduction-sept-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'apu-tuition-reduction-sept-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة TaiwanICDF للدراسات العليا بتايوان (ممولة بالكامل) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'taiwanicdf-higher-education-2027',
  'منحة TaiwanICDF للدراسات العليا بتايوان (ممولة بالكامل)',
  true,
  'منحة تايوانية ممولة بالكامل للماجستير والدكتوراه ببرامج إنجليزية، متاحة من الدول العربية للأردنيين والجيبوتيين. آخر موعد 15 مارس 2027.',
  'منحة TaiwanICDF International Higher Education Scholarship من صندوق التعاون والتنمية الدولي التايواني، للسنة الدراسية 2027.

مين بقدر يقدّم؟
- مواطنين 52 دولة محددة، ومن الدول العربية: الأردن وجيبوتي (لدول محددة).
- للماجستير والدكتوراه (البكالوريوس بس لمواطني الدول الحليفة لتايوان، وما فيها دول عربية).
- 35 برنامج بالإنجليزي بجامعات تايوانية مختارة.

شو بتغطي؟
- الرسوم الدراسية والرسوم الإلزامية.
- مصروف شهري حسب الدرجة، وسكن من الجامعة.
- تأمين صحي وتذكرة طيران دولية حسب الأنظمة.
- المنحة للطالب بس (مش للعائلة).

الأوراق المطلوبة
- جواز السفر والشهادات وكشوف العلامات، خطة دراسة، رسائل توصية، وإثبات لغة.

كيف تقدّم؟
- قدّم على طلب TaiwanICDF أونلاين، وقدّم بشكل منفصل على الجامعة (انتبه: بعض الجامعات موعدها أبكر، من 28 يناير 2027).
- اتبع تعليمات مكتب تايوان المختص ببلدك.

آخر موعد: 15 مارس 2027 (التقديم من 1 ديسمبر 2026).',
  'منح دراسية',
  'صندوق التعاون والتنمية الدولي التايواني TaiwanICDF',
  'تايوان',
  'FULLY_FUNDED',
  '2027-03-15',
  '15 مارس 2027 (بعض الجامعات أبكر)',
  false, true, true,
  'https://www.icdf.org.tw/wSite/ct?xItem=12505&ctNode=31562&mp=2',
  'https://www.icdf.org.tw/wSite/ct?xItem=12505&ctNode=31562&mp=2',
  'TaiwanICDF', 'https://www.icdf.org.tw/wSite/ct?xItem=12505&ctNode=31562&mp=2',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'taiwanicdf-higher-education-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'taiwanicdf-higher-education-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat union all select 'جيبوتي') n
where o.slug = 'taiwanicdf-higher-education-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح جامعة كونستركتور ببريمن لألمانيا (لحد 11 ألف يورو بالسنة أو رسوم كاملة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'constructor-academic-achievement-2027',
  'منح جامعة كونستركتور ببريمن لألمانيا (لحد 11 ألف يورو بالسنة أو رسوم كاملة)',
  true,
  'جامعة كونستركتور الخاصة بألمانيا بتعطي كل المقبولين منحة تفوق لحد 11 ألف يورو بالسنة تلقائيًا، ومنح رسوم كاملة بالمنافسة، للبكالوريوس والماجستير خريف 2027.',
  'منح جامعة كونستركتور (Constructor University، جامعة جاكوبس سابقًا) الخاصة بمدينة بريمن بألمانيا، للدخول بخريف 2027. الدراسة بالإنجليزي.

مين بقدر يقدّم؟
- طلاب البكالوريوس والماجستير الجدد من كل الجنسيات.
- لازم يكون معك عرض قبول.

شو بتغطي؟
- منحة التفوق الأكاديمي (Academic Achievement Scholarship): لحد 11,000 يورو بالسنة، تلقائية حسب معدلك، وبتعرف قيمتها مع القبول.
- منحة المواهب بالرسوم الكاملة (Full Tuition Talent Scholarship): 100% من الرسوم بالمنافسة.
- ما في منحة بتغطي مصاريف المعيشة، فلازم تحسب حسابها.

كيف تقدّم؟
- قدّم على البرنامج، والجامعة بتقيّمك لمنحة التفوق تلقائيًا. منح المواهب بتحتاج عملية اختيار.

آخر موعد: تلقائية مع القبول (خريف 2027). موعد طلبات القبول بيتعلن على موقع الجامعة.',
  'منح دراسية',
  'جامعة كونستركتور',
  'ألمانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع القبول (خريف 2027)',
  true, false, true,
  'https://constructor.university/scholarships',
  'https://constructor.university/scholarships',
  'Constructor University', 'https://constructor.university/scholarships',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'constructor-academic-achievement-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'constructor-academic-achievement-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'constructor-academic-achievement-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة القادة العالميين الكاملة بجامعة ديوك كونشان بالصين =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'dku-global-leaders-full-2027',
  'منحة القادة العالميين الكاملة بجامعة ديوك كونشان بالصين',
  true,
  'جامعة ديوك كونشان (شراكة مع ديوك الأمريكية) بتغطي الرسوم والسكن والطيران لـ 3 طلاب دوليين محتاجين ومتميزين. التقديم لحد 4 يناير 2027.',
  'منحة DKU Global Leaders Full Scholarship من جامعة ديوك كونشان (Duke Kunshan University) بالصين، لدفعة 2031 (دخول خريف 2027).

مين بقدر يقدّم؟
- طالب دولي بيقدّم على السنة الأولى بكالوريوس لخريف 2027.
- دخل عائلي منخفض وضائقة مادية واضحة.
- إنجازات بتبيّن قدرة قيادية عالمية، وسجل أكاديمي قوي (ضمن أعلى 10% من المتقدمين).

شو بتغطي؟
- الرسوم الكاملة لـ 4 سنين.
- دعم للكتب والسكن والتأمين، ومصروف أكل، وتذكرة طيران ذهاب وإياب كل سنة، ومصروف لابتوب.
- فصل دراسي بجامعة ديوك بأمريكا بالسنة الثالثة مع دعم الفيزا والطيران.
- العدد: لحد 3 منح.

الأوراق المطلوبة
- طلب Common Application، مع اختيار "نعم" لسؤال المساعدة المالية.
- CSS PROFILE ووثائق الوضع المادي.
- نموذج المنحة مع مقال 250 لـ 500 كلمة.

آخر موعد (القرار العادي): طلب القبول 4 يناير 2027، الوثائق المالية 15 يناير، نموذج المنحة 1 فبراير 2027.
انتبه: اللي بحقق شرط الحاجة وما بياخد المنحة ما بينقبل.',
  'منح دراسية',
  'جامعة ديوك كونشان',
  'الصين',
  'FULLY_FUNDED',
  '2027-01-04',
  '4 يناير 2027 (طلب القبول) و1 فبراير 2027 (نموذج المنحة)',
  false, false, true,
  'https://admissions.dukekunshan.edu.cn/en/duke-kunshan-university-full-scholarship/',
  'https://admissions.dukekunshan.edu.cn/en/duke-kunshan-university-full-scholarship/',
  'Duke Kunshan University', 'https://admissions.dukekunshan.edu.cn/en/duke-kunshan-university-full-scholarship/',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'dku-global-leaders-full-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'dku-global-leaders-full-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'dku-global-leaders-full-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح جامعة فكتوريا بولنغتون للطلاب الدوليين (لحد 15 ألف دولار نيوزيلندي) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'vuw-intl-scholarships-2027',
  'منح جامعة فكتوريا بولنغتون للطلاب الدوليين (لحد 15 ألف دولار نيوزيلندي)',
  true,
  'جامعة فكتوريا بولنغتون بنيوزيلندا بتخصم 15 ألف دولار نيوزيلندي لطلاب البكالوريوس و10 آلاف للماجستير الدوليين الجدد، تلقائيًا مع عرض القبول.',
  'منحتي VUW Undergraduate International Scholarship وVUW Postgraduate International Scholarship من جامعة فكتوريا بولنغتون (Te Herenga Waka - Victoria University of Wellington) بنيوزيلندا.

مين بقدر يقدّم؟
- طالب دولي جديد بيدفع رسوم دولية كاملة، ومعه عرض قبول مشروط أو غير مشروط.
- للبكالوريوس: أي بكالوريوس بالجامعة.
- للماجستير: ماجستير (120 أو 180 أو 240 نقطة) أو دبلوم عالي (120 نقطة).
- مش مشمول: الممولين من حكومات، طلاب التبادل، واللي معهم معادلة مواد.

شو بتغطي؟
- البكالوريوس: 15,000 دولار نيوزيلندي من رسوم سنة وحدة.
- الماجستير/الدبلوم العالي: 10,000 دولار نيوزيلندي من رسوم سنة وحدة.

كيف تقدّم؟
- ما في طلب منفصل: بيقيّموك مع طلب القبول، وبتنذكر المنحة بعرض القبول.

آخر موعد: نفس موعد التقديم على البرنامج (دخول 2027).',
  'منح دراسية',
  'جامعة فكتوريا بولنغتون',
  'نيوزيلندا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027)',
  true, false, true,
  'https://www.wgtn.ac.nz/scholarships/current/vuw-undergraduate-international-scholarship',
  'https://www.wgtn.ac.nz/scholarships/current/vuw-undergraduate-international-scholarship',
  'Victoria University of Wellington', 'https://www.wgtn.ac.nz/scholarships/current/vuw-undergraduate-international-scholarship',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'vuw-intl-scholarships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'vuw-intl-scholarships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'vuw-intl-scholarships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة نائب الرئيس بجامعة لاتروب (50% أو 100% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'latrobe-vc-scholarship-2027',
  'منحة نائب الرئيس بجامعة لاتروب (50% أو 100% من الرسوم)',
  true,
  'جامعة لاتروب الأسترالية بتغطي نص الرسوم أو كلها طول الدراسة للطلاب الدوليين المتفوقين (معدل 80+)، لدخول 2027. أقرب موعد جاي 17 مايو 2027.',
  'منحة La Trobe Vice-Chancellor Scholarship من جامعة لاتروب (La Trobe University) بأستراليا.

مين بقدر يقدّم؟
- طالب دولي (مش أسترالي ولا نيوزيلندي) بيدفع رسومه بنفسه، بيقدّم دخول مباشر على برنامج مؤهل ويبلّش بحرم أسترالي سنة 2027.
- معدل أكاديمي 80 أو أكثر، ومحقق شروط اللغة، ومعك عرض قبول.

شو بتغطي؟
- خصم 50% أو 100% من رسوم البرنامج كاملة.
- ما بتنجمع مع منحة ثانية من الجامعة.

الأوراق المطلوبة
- نموذج طلب منحة 2027، مع بيان مكتوب لحد 250 كلمة.
- عرض قبول بالبرنامج.

آخر موعد (للمقدّمين من برّا أستراليا): الفصل الثاني 2027 لحد 17 مايو 2027 (فصل 1 سكّر 14 ديسمبر 2026). للمقيمين بأستراليا: 17 فبراير 2027 للفصل الأول و1 يوليو 2027 للثاني.',
  'منح دراسية',
  'جامعة لاتروب',
  'أستراليا',
  'PARTIALLY_FUNDED',
  '2027-05-17',
  '17 مايو 2027 (الفصل الثاني 2027، من خارج أستراليا)',
  false, false, true,
  'https://www.latrobe.edu.au/study/scholarships/other/la-trobe-vice-chancellor-scholarship',
  'https://www.latrobe.edu.au/study/scholarships/other/la-trobe-vice-chancellor-scholarship',
  'La Trobe University', 'https://www.latrobe.edu.au/study/scholarships/other/la-trobe-vice-chancellor-scholarship',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'latrobe-vc-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'latrobe-vc-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'latrobe-vc-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة المتفوقين بجامعة لاتروب (خصم 20% لـ 25%) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'latrobe-high-achiever-2027',
  'منحة المتفوقين بجامعة لاتروب (خصم 20% لـ 25%)',
  true,
  'جامعة لاتروب الأسترالية بتخصم 20% أو 25% من الرسوم السنوية طول الدراسة للطلاب الدوليين حسب معدلهم، تلقائيًا مع عرض القبول.',
  'منحة La Trobe High Achiever Scholarship من جامعة لاتروب (La Trobe University) بأستراليا، لدخول 2026/2027.

مين بقدر يقدّم؟
- طالب دولي جديد بيدفع رسومه بنفسه، بيبلّش بكالوريوس أو ماجستير بالمقررات ببرنامج مؤهل بحرم أسترالي.

شو بتغطي؟
- معدل 60 لـ 74.9: خصم 20% من الرسوم السنوية.
- معدل 75 أو أكثر: خصم 25%.
- الخصم طول مدة البرنامج، بشرط الدوام الكامل والتقدم الأكاديمي.

كيف تقدّم؟
- ما في طلب منفصل: بتنعتبر تلقائيًا لما تقدّم على برنامج مؤهل، وبتظهر المنحة بعرض القبول.

آخر موعد: تلقائية مع عرض القبول (مفتوحة لحد 31 ديسمبر 2027).',
  'منح دراسية',
  'جامعة لاتروب',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (دخول 2027)',
  true, false, true,
  'https://www.latrobe.edu.au/study/scholarships/other/la-trobe-high-achiever-scholarship',
  'https://www.latrobe.edu.au/study/scholarships/other/la-trobe-high-achiever-scholarship',
  'La Trobe University', 'https://www.latrobe.edu.au/study/scholarships/other/la-trobe-high-achiever-scholarship',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'latrobe-high-achiever-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'latrobe-high-achiever-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'latrobe-high-achiever-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح التميّز لماجستير الهندسة بجامعة لوفان الكاثوليكية UCLouvain ببلجيكا =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'uclouvain-epl-excellence-2027',
  'منح التميّز لماجستير الهندسة بجامعة لوفان الكاثوليكية UCLouvain ببلجيكا',
  true,
  'كلية الهندسة بجامعة UCLouvain البلجيكية بتغطي رسوم الماجستير كاملة لسنتين للطلاب الدوليين المتفوقين بالهندسة وعلوم الحاسوب والبيانات. آخر موعد 31 مارس.',
  'منح EPL Excellence Scholarships من كلية الهندسة (École polytechnique de Louvain) بجامعة لوفان الكاثوليكية (UCLouvain) ببلجيكا.

مين بقدر يقدّم؟
- طالب دولي مقبول ببرنامج ماجستير بالكلية: الهندسة، علوم الحاسوب، أو علوم البيانات.
- معدل 3.2 من 4 (حوالي 80%) أو من أعلى 10% بدفعتك، وبتنحسب سمعة جامعة البكالوريوس.
- رسالة توصية من أستاذ ضمن طلب القبول.

شو بتغطي؟
- الرسوم الكاملة لماجستير السنتين، بشرط تنجح بكل مواد السنة الأولى بمعدل 13 من 20 على الأقل.
- ما بتغطي المعيشة.

كيف تقدّم؟
- قدّم أول على الماجستير ببوابة الجامعة مع رسالة التوصية.
- لما يفتح نداء المنح، عبّي نموذج EPL Excellence Scholarships. الطلبات بتنفحص أول بأول، فقدّم بكير.

آخر موعد: 31 مارس 2027 لغير مواطني الاتحاد الأوروبي.',
  'منح دراسية',
  'جامعة لوفان الكاثوليكية UCLouvain',
  'بلجيكا',
  'PARTIALLY_FUNDED',
  '2027-03-31',
  '31 مارس 2027 (لغير الأوروبيين)',
  false, false, true,
  'https://www.uclouvain.be/fr/facultes/epl/epl-excellence-scholarships-masters-programme',
  'https://www.uclouvain.be/fr/facultes/epl/epl-excellence-scholarships-masters-programme',
  'UCLouvain', 'https://www.uclouvain.be/fr/facultes/epl/epl-excellence-scholarships-masters-programme',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'uclouvain-epl-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'uclouvain-epl-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'uclouvain-epl-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح VLIR-UOS (ICP Connect) للماجستير ببلجيكا للمغاربة والفلسطينيين =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'vliruos-icp-connect-2027',
  'منح VLIR-UOS (ICP Connect) للماجستير ببلجيكا للمغاربة والفلسطينيين',
  true,
  'منح بلجيكية ممولة بالكامل لبرامج ماجستير دولية بجامعات فلاندرز، ومن الدول العربية متاحة لمواطني المغرب وفلسطين. آخر موعد 28 فبراير 2027.',
  'منح ICP Connect Scholarships من VLIR-UOS (التعاون الجامعي البلجيكي الفلمنكي) للسنة الدراسية 2027-2028.

مين بقدر يقدّم؟
- مواطنين 27 دولة بأفريقيا وآسيا وأمريكا اللاتينية، ومن الدول العربية: المغرب وفلسطين بس (لدول محددة).
- لازم تكون مقيم بإحدى الدول المؤهلة وقت التقديم.
- العمر: 35 سنة أو أقل لأول ماجستير، و45 أو أقل للماجستير المتقدم.
- الأفضلية للي ما درسوا قبل بدولة عالية الدخل. الخبرة العملية مفضّلة.

شو بتغطي؟
- منحة كاملة: مصروف شهري بيغطي المعيشة والرسوم، مع التأمين والسكن حسب الجامعة.
- ما في رسوم تقديم.

كيف تقدّم؟
- اختار برنامج من قائمة برامج ICP على موقع VLIR-UOS (مثل علوم المياه، الأمن الغذائي، الصحة، النقل)، وقدّم على البرنامج والمنحة حسب تعليماته.

آخر موعد: 28 فبراير 2027 بشكل عام، وبعض البرامج موعدها أبكر، فتأكد من صفحة البرنامج.',
  'منح دراسية',
  'VLIR-UOS',
  'بلجيكا',
  'FULLY_FUNDED',
  '2027-02-28',
  '28 فبراير 2027 (بعض البرامج أبكر)',
  false, false, true,
  'https://www.vliruos.be/get-funded/calls/icp-connect-scholarships-2026-2027',
  'https://www.vliruos.be/get-funded/calls/icp-connect-scholarships-2026-2027',
  'VLIR-UOS', 'https://www.vliruos.be/get-funded/calls/icp-connect-scholarships-2026-2027',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'vliruos-icp-connect-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'vliruos-icp-connect-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'المغرب' as nat union all select 'فلسطين') n
where o.slug = 'vliruos-icp-connect-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة الدخول الدولية بجامعة واترلو (10 آلاف دولار كندي) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'waterloo-intl-entrance-2027',
  'منحة الدخول الدولية بجامعة واترلو (10 آلاف دولار كندي)',
  true,
  'جامعة واترلو الكندية بتعطي كل طالب دولي مقبول بسنة أولى بكالوريوس 10 آلاف دولار كندي تلقائيًا، وكلية الرياضيات بتعطي منح أكبر للمتفوقين.',
  'منحة 10,000 International Student Entrance Scholarship من جامعة واترلو (University of Waterloo) بكندا.

مين بقدر يقدّم؟
- طالب دولي برسوم دولية، مقبول بسنة أولى ببرنامج بكالوريوس بدوام كامل.
- مش مشمول: العلوم الطبية والطب، الخدمة الاجتماعية، البصريات، الصيدلة، طلاب التحويل بمعادلة، واللي أجّلوا عرض من سنة سابقة.

شو بتغطي؟
- 10,000 دولار كندي للسنة الأولى، على دفعتين 5000 (أواخر يوليو وأواخر نوفمبر) من الرسوم.
- كمان: منح كلية الرياضيات العالمية (لحد 10 منح من 12,000 لـ 40,000) تلقائية لمعظم برامج الكلية.

كيف تقدّم؟
- ما في طلب منفصل: بتظهر المنحة بتبويب Awards and financial aid ببوابة المتقدمين من منتصف أبريل.

آخر موعد: تلقائية مع القبول (دخول سبتمبر 2027). قدّم على البرنامج حسب مواعيد القبول بالجامعة.',
  'منح دراسية',
  'جامعة واترلو',
  'كندا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع القبول (دخول سبتمبر 2027)',
  true, false, true,
  'https://uwaterloo.ca/future-students/financing/international-scholarships',
  'https://uwaterloo.ca/future-students/financing/international-scholarships',
  'University of Waterloo', 'https://uwaterloo.ca/future-students/financing/international-scholarships',
  '2026-12-25 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'waterloo-intl-entrance-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'waterloo-intl-entrance-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'waterloo-intl-entrance-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الرئيس الدولية لدخول جامعة ويسترن (100 ألف دولار كندي) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'western-intl-presidents-entrance-2027',
  'منح الرئيس الدولية لدخول جامعة ويسترن (100 ألف دولار كندي)',
  true,
  'جامعة ويسترن الكندية بتقدّم 3 منح بقيمة 100 ألف دولار كندي ومنحة رابعة لحد 100 ألف للطلاب الدوليين المتفوقين اللي داخلين سنة أولى بكالوريوس.',
  'منح International President''s Entrance Scholarships ومنحة Neen Hodgins President''s International Entrance Scholarship من جامعة ويسترن (Western University) بكندا، ضمن برنامج المنح الوطني.

مين بقدر يقدّم؟
- طالب دولي (تأشيرة دراسة) داخل سنة أولى بكالوريوس بدوام كامل بالحرم الرئيسي.
- معدل 90% أو أكثر بصف 12 أو ما يعادله (مقبول IB كمان).
- لازم مدرستك ترشّحك (المدرسة بتقدر ترشّح لحد 5 طلاب وبيصير فيهم طلاب دوليين).

شو بتغطي؟
- 3 منح دولية بقيمة 100,000 دولار كندي لكل وحدة.
- منحة Neen Hodgins: لحد 100,000 دولار كندي (25,000 بالسنة لأربع سنين).
- المبلغ كبير بس مش بالضرورة بيغطي كل الرسوم والمعيشة.

كيف تقدّم؟
- قدّم على القبول بويسترن، وبعدين عبّي طلب المنح الوطني الخاص بالطلاب الدوليين أونلاين مع ترشيح المدرسة.

آخر موعد: 14 فبراير 2027 (11:59 مساءً بتوقيت شرق كندا).',
  'منح دراسية',
  'جامعة ويسترن',
  'كندا',
  'PARTIALLY_FUNDED',
  '2027-02-14',
  '14 فبراير 2027',
  false, false, true,
  'https://www.registrar.uwo.ca/Student_finances/scholarships_awards/admission/national_scholarship_program.html',
  'https://www.registrar.uwo.ca/Student_finances/scholarships_awards/admission/national_scholarship_program.html',
  'Western University', 'https://www.registrar.uwo.ca/Student_finances/scholarships_awards/admission/national_scholarship_program.html',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'western-intl-presidents-entrance-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'western-intl-presidents-entrance-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'western-intl-presidents-entrance-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح كلية الدكتوراه بجامعة إدنبرة (رسوم كاملة وراتب) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'edinburgh-doctoral-college-phd-2027',
  'منح كلية الدكتوراه بجامعة إدنبرة (رسوم كاملة وراتب)',
  true,
  'جامعة إدنبرة بتقدّم منح دكتوراه بتغطي الرسوم كاملة وراتب شهري بمستوى UKRI، مفتوحة لكل الجنسيات للبدء بسنة 2027-2028.',
  'منح Edinburgh Doctoral College Scholarships من جامعة إدنبرة (University of Edinburgh) ببريطانيا.

مين بقدر يقدّم؟
- طلاب من كل الجنسيات (بريطانيين ودوليين) بادئين سنة أولى دكتوراه بالحرم سنة 2027-2028.
- لازم تكون قدّمت على القبول بالدكتوراه قبل طلب المنحة.
- درجة أولى أو 2:1 بريطانية أو ما يعادلها، وتميّز أكاديمي وقدرة بحثية. الجنسية والوضع المادي ما بيأثروا.

شو بتغطي؟
- رسوم الجامعة كاملة.
- راتب سنوي بمستوى UKRI (21,805 جنيه بسنة 2026-27).
- لمدة 3 لـ 4 سنين حسب التقدّم.

كيف تقدّم؟
- قدّم على الدكتوراه أولًا، وبعدين قدّم على المنحة من نظام EUCLID عن طريق MyEd. بعض الأقسام (المعلوماتية، الفيزياء) بتقيّمك تلقائيًا، وعلوم الأحياء بتقدّم عن طريق القسم.

آخر موعد: حسب الكلية؛ 2 فبراير 2027 لكلية الآداب والعلوم الإنسانية والاجتماعية، و30 أبريل 2027 لكلية الطب والطب البيطري. تأكد من موعد قسمك.',
  'منح دراسية',
  'جامعة إدنبرة',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-02-02',
  '2 فبراير 2027 (يختلف حسب الكلية، لحد 30 أبريل)',
  false, true, true,
  'https://registryservices.ed.ac.uk/student-funding/postgraduate/international/doctoral-college',
  'https://registryservices.ed.ac.uk/student-funding/postgraduate/international/doctoral-college',
  'University of Edinburgh', 'https://registryservices.ed.ac.uk/student-funding/postgraduate/international/doctoral-college',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'edinburgh-doctoral-college-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'edinburgh-doctoral-college-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'edinburgh-doctoral-college-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدكتوراه بكلية علوم الحاسوب بجامعة سانت أندروز =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'st-andrews-cs-phd-scholarships-2027',
  'منح الدكتوراه بكلية علوم الحاسوب بجامعة سانت أندروز',
  true,
  'كلية علوم الحاسوب بجامعة سانت أندروز بتقدّم منح دكتوراه بتغطي الرسوم كليًا أو جزئيًا مع راتب سنوي، مفتوحة للطلاب الدوليين لسنة 2027.',
  'منح School of Computer Science Scholarships من جامعة سانت أندروز (University of St Andrews) بإسكتلندا.

مين بقدر يقدّم؟
- المتقدمين لدكتوراه بعلوم الحاسوب، بريطانيين ودوليين، بدوام كامل أو جزئي.
- الاختيار على أساس التميّز الأكاديمي، وفي مقابلة للمرشحين.

شو بتغطي؟
- رسوم كاملة أو جزئية، وراتب سنوي (20,467 جنيه بسنة 2026-27).
- مدة المنحة عادة 3.5 سنين.

كيف تقدّم؟
- جهّز مقترح بحث ولاقي مشرف من الكلية.
- قدّم على الدكتوراه، وبقسم Bursaries and Scholarships اكتب إنك بتقدّم على School of Computer Science Scholarship.

آخر موعد: 1 فبراير 2027. النتائج بأسبوع 22 مارس 2027.',
  'منح دراسية',
  'جامعة سانت أندروز',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-02-01',
  '1 فبراير 2027',
  false, false, true,
  'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/school-of-computer-science/school-of-computer-science-pgr-scholarships/',
  'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/school-of-computer-science/school-of-computer-science-pgr-scholarships/',
  'University of St Andrews', 'https://www.st-andrews.ac.uk/study/scholarships/scholarships-catalogue/school-of-computer-science/school-of-computer-science-pgr-scholarships/',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'st-andrews-cs-phd-scholarships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'st-andrews-cs-phd-scholarships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'st-andrews-cs-phd-scholarships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التحديات العالمية الكبرى للدكتوراه بجامعة دورهام =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'durham-global-grand-challenges-2027',
  'منحة التحديات العالمية الكبرى للدكتوراه بجامعة دورهام',
  true,
  'جامعة دورهام بتقدّم منحة دكتوراه ممولة بالكامل لطالب دولي (وطالب محلي) بمجال التعليم الجيد (هدف التنمية المستدامة 4) للبدء أكتوبر 2027.',
  'منح Global Grand Challenges Studentships من جامعة دورهام (Durham University) ببريطانيا، بموضوع هدف التنمية المستدامة الرابع: التعليم الجيد.

مين بقدر يقدّم؟
- حامل درجة أولى أو 2:1 أو خبرة مكافئة، مع مقترح دكتوراه مرتبط بالتعليم الجيد.
- في منحة لطالب محلي ومنحة لطالب دولي.
- مش مؤهل إذا مسجّل دكتوراه أصلًا أو عندك تمويل ثاني.

شو بتغطي؟
- الرسوم كاملة (حتى بالسعر الدولي).
- راتب سنوي معفى من الضريبة بمستوى UKRI.
- 5,000 جنيه لدعم البحث والتدريب، لمدة 3.5 سنين.

كيف تقدّم؟
- قدّم على برنامج الدكتوراه واذكر إنك بدك تنافس على المنحة، وبعدين ابعث نموذج الترشيح والأوراق لقسمك أو أرفق نموذج المنحة بطلبك.

آخر موعد: 8 فبراير 2027 (5 مساءً بتوقيت غرينتش).',
  'منح دراسية',
  'جامعة دورهام',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-02-08',
  '8 فبراير 2027',
  false, false, true,
  'https://dur.ac.uk/study/scholarships/postgraduate/global-grand-challenges-studentships-/',
  'https://dur.ac.uk/study/scholarships/postgraduate/global-grand-challenges-studentships-/',
  'Durham University', 'https://dur.ac.uk/study/scholarships/postgraduate/global-grand-challenges-studentships-/',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'durham-global-grand-challenges-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'durham-global-grand-challenges-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'durham-global-grand-challenges-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== زمالة محكمة العدل الدولية للخريجين القانونيين 2027-2028 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'icj-judicial-fellowship-2027',
  'زمالة محكمة العدل الدولية للخريجين القانونيين 2027-2028',
  true,
  'زمالة لمدة 10 أشهر بمحكمة العدل الدولية بلاهاي لخريجي القانون الشباب، بترشيح من الجامعة، مع راتب شهري لا يقل عن 3,500 يورو.',
  'برنامج Judicial Fellowship Programme من محكمة العدل الدولية (ICJ) بلاهاي، هولندا.

مين بقدر يقدّم؟
- خريج قانون عمره 31 سنة أو أقل، بنتائج ممتازة وإنجليزي أو فرنسي ممتاز.
- ما في تقديم فردي: لازم جامعتك ترشّحك.
- المحكمة بتدوّر على تنوّع بالجنسيات.

شو بتغطي؟
- من 2027-2028، الجامعة الراعية بتدفع راتب شهري 3,500 يورو على الأقل صافي، مع التأمين الصحي والسفر.
- في صندوق خاص بيدعم مرشحين من دول نامية تخرّجوا من جامعات بدول نامية ما بتقدر تموّلهم.

كيف تقدّم؟
- تواصل مع كلية القانون بجامعتك عشان ترشّحك حسب تعليمات المحكمة.

آخر موعد: 5 فبراير 2027. القرار متوقع بأبريل 2027.',
  'زمالات',
  'محكمة العدل الدولية',
  'هولندا',
  'FULLY_FUNDED',
  '2027-02-05',
  '5 فبراير 2027 (بترشيح الجامعة)',
  false, false, true,
  'https://www.icj-cij.org/judicial-fellows-program',
  'https://www.icj-cij.org/judicial-fellows-program',
  'International Court of Justice', 'https://www.icj-cij.org/judicial-fellows-program',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'icj-judicial-fellowship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'icj-judicial-fellowship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'icj-judicial-fellowship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدكتوراه لمرشحي الجنوب العالمي بجامعة غنت =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ugent-bof-doctoral-global-south-2027',
  'منح الدكتوراه لمرشحي الجنوب العالمي بجامعة غنت',
  true,
  'جامعة غنت البلجيكية بتموّل دكتوراه مشتركة (ساندويتش) لمدة 4 سنين لمواطني دول الجنوب العالمي، ومنها 14 دولة عربية.',
  'منح Doctoral Scholarships for Candidates from the Global South (صندوق البحث الخاص BOF) من جامعة غنت (Ghent University) ببلجيكا، دعوة 2027.

مين بقدر يقدّم؟
- لازم تحمل جنسية وحدة من الدول بالقائمة وتكون جاي منها. من الدول العربية: الجزائر، جزر القمر، جيبوتي، مصر، الأردن، لبنان، موريتانيا، المغرب، الصومال، السودان، سوريا، تونس، اليمن، وفلسطين.
- لازم مشرف بجامعة غنت ومشرف بجامعة أو مركز بحث شريك ببلدك.

شو بتغطي؟
- دكتوراه 48 شهر: 24 شهر بتموّلها جامعة غنت (فترات بحث بغنت)، و24 شهر لازم تموّلها الجهة الشريكة ببلدك بدوام كامل.
- ميزانية سفر 8,000 يورو ومصاريف بحث للمشرف.

كيف تقدّم؟
- لاقي مشرف بغنت ومشرف ببلدك، وخذ تعهد التمويل من الجهة الشريكة، وابعث النموذج بالإيميل لـ BOFapplication@ugent.be.

آخر موعد: 9 فبراير 2027 (طلب الاستثناء إذا لزم: 15 يناير 2027). البداية 1 أكتوبر 2027.',
  'منح دراسية',
  'جامعة غنت',
  'بلجيكا',
  'PARTIALLY_FUNDED',
  '2027-02-09',
  '9 فبراير 2027',
  false, false, true,
  'https://www.ugent.be/en/research/funding/bof/dos',
  'https://www.ugent.be/en/research/funding/bof/dos',
  'Ghent University', 'https://www.ugent.be/en/research/funding/bof/dos',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ugent-bof-doctoral-global-south-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'ugent-bof-doctoral-global-south-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الجزائر' as nat union all select 'جزر القمر' union all select 'جيبوتي' union all select 'مصر' union all select 'الأردن' union all select 'لبنان' union all select 'موريتانيا' union all select 'المغرب' union all select 'الصومال' union all select 'السودان' union all select 'سوريا' union all select 'تونس' union all select 'اليمن' union all select 'فلسطين') n
where o.slug = 'ugent-bof-doctoral-global-south-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== مدرسة بيرغن الصيفية للبحث 2027 (منح سفر وسكن) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bergen-summer-research-school-2027',
  'مدرسة بيرغن الصيفية للبحث 2027 (منح سفر وسكن)',
  true,
  'جامعة بيرغن بالنرويج بتنظم مدرسة بحثية صيفية من 7 لـ 17 يونيو 2027 لطلاب الدكتوراه والباحثين الشباب، مع منح بتغطي السفر والسكن.',
  'Bergen Summer Research School (BSRS) من جامعة بيرغن (University of Bergen) بالنرويج.

مين بقدر يقدّم؟
- طلاب الدكتوراه، والباحثين الشباب (ومنهم اللي قرّبوا يخلصوا ماجستير مع خبرة عملية)، وحديثي التخرج من الدكتوراه وباحثي ما بعد الدكتوراه.
- إنجليزي قوي.
- المنح بس لطلاب الدكتوراه المسجّلين بمؤسسة معتمدة.

شو بتغطي؟
- ما في رسوم تسجيل.
- عدد محدود من المنح على أساس الجدارة: المنحة الكاملة بتغطي السفر والسكن، والجزئية بتغطي وحدة منهم. المبلغ حسب بلد الإقامة.
- التأمين والفيزا على حسابك.

كيف تقدّم؟
- عبّي طلب من جزئين على موقع المدرسة واختار مساق وحدة من المساقات.

آخر موعد: 1 فبراير 2027.',
  'منح دراسية',
  'جامعة بيرغن',
  'النرويج',
  'PARTIALLY_FUNDED',
  '2027-02-01',
  '1 فبراير 2027',
  false, false, true,
  'https://www.uib.no/en/research/research-schools/bergen-summer-research-school/apply-to-participate',
  'https://www.uib.no/en/research/research-schools/bergen-summer-research-school/apply-to-participate',
  'University of Bergen', 'https://www.uib.no/en/research/research-schools/bergen-summer-research-school/apply-to-participate',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bergen-summer-research-school-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl union all select 'بحث وما بعد الدكتوراه') d
where o.slug = 'bergen-summer-research-school-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'bergen-summer-research-school-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدكتوراه الدولية بجامعة ريدينغ =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'reading-intl-phd-studentships-2027',
  'منح الدكتوراه الدولية بجامعة ريدينغ',
  true,
  'جامعة ريدينغ البريطانية بتغطي الرسوم الدولية كاملة وراتب سنوي للطلاب الدوليين المقبولين بالدكتوراه، للبدء سبتمبر 2027.',
  'منح International PhD Studentships من جامعة ريدينغ (University of Reading) ببريطانيا.

مين بقدر يقدّم؟
- طالب دولي من ناحية الرسوم، قدّم على دكتوراه بالجامعة قبل الموعد (مش لازم يكون معك قبول).
- مش مشمولة الدكتوراه المهنية (مثل DBA وEdD).

شو بتغطي؟
- الرسوم الدولية كاملة لحد 4 سنين دوام كامل.
- 1,000 جنيه بالسنة للتدريب والتطوير.
- راتب للي بيدرسوا بريدينغ (21,805 جنيه بسنة 2026-27). ما في راتب للدراسة عن بعد، وما بتغطي تكاليف الفيزا.

كيف تقدّم؟
- قدّم على الدكتوراه واكتب International Research Studentship Competition بخانة المنح، وعبّي نموذج المنحة القصير. كل كلية بترشّح مرشح واحد.

آخر موعد: 15 يناير 2027.',
  'منح دراسية',
  'جامعة ريدينغ',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-01-15',
  '15 يناير 2027',
  false, false, true,
  'https://www.reading.ac.uk/doctoral-researcher-college/funding/phd-studentships/international-phd-studentships',
  'https://www.reading.ac.uk/doctoral-researcher-college/funding/phd-studentships/international-phd-studentships',
  'University of Reading', 'https://www.reading.ac.uk/doctoral-researcher-college/funding/phd-studentships/international-phd-studentships',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'reading-intl-phd-studentships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'reading-intl-phd-studentships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'reading-intl-phd-studentships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منتدى هايدلبرغ للحائزين على الجوائز 2027 للباحثين الشباب =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'heidelberg-laureate-forum-2027',
  'منتدى هايدلبرغ للحائزين على الجوائز 2027 للباحثين الشباب',
  true,
  'فرصة تلتقي فيها بحائزين على جوائز تورينغ وفيلدز وآبل بألمانيا لمدة أسبوع، للطلاب والباحثين بالرياضيات وعلوم الحاسوب، مع سكن ووجبات مجانية.',
  'Heidelberg Laureate Forum (HLF) الرابع عشر بهايدلبرغ، ألمانيا، من 11 لـ 18 سبتمبر 2027.

مين بقدر يقدّم؟
- طلاب الرياضيات وعلوم الحاسوب أو تخصصات قريبة: بكالوريوس أو ماجستير، دكتوراه، أو ما بعد الدكتوراه (الدكتوراه خلال آخر 5 سنين).
- من كل الجنسيات.

شو بتغطي؟
- السكن بالفندق مع الفطور، والغدا والعشا خلال الأسبوع.
- السفر مش مغطى تلقائيًا: لازم تطلب تمويل من جامعتك أولًا، وإذا انرفضت بتقدر تطلب منحة سفر من المنتدى (بتغطي السفر والفيزا).
- رسالة دعوة وتأمين صحي للسفر لمساعدة الفيزا.

كيف تقدّم؟
- قدّم أونلاين على موقع المنتدى.

آخر موعد: 11 فبراير 2027 (11:59 مساءً بتوقيت برلين). النتائج آخر أبريل 2027.',
  'زمالات',
  'مؤسسة منتدى هايدلبرغ للحائزين على الجوائز',
  'ألمانيا',
  'PARTIALLY_FUNDED',
  '2027-02-11',
  '11 فبراير 2027',
  false, false, true,
  'https://www.heidelberg-laureate-forum.org/faq',
  'https://www.heidelberg-laureate-forum.org/faq',
  'Heidelberg Laureate Forum Foundation', 'https://www.heidelberg-laureate-forum.org/faq',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'heidelberg-laureate-forum-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير' union all select 'دكتوراه' union all select 'بحث وما بعد الدكتوراه') d
where o.slug = 'heidelberg-laureate-forum-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'heidelberg-laureate-forum-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدخول الدولية بجامعة ترينت (لحد 15 ألف دولار كندي بالسنة) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'trent-intl-entrance-scholarships-2027',
  'منح الدخول الدولية بجامعة ترينت (لحد 15 ألف دولار كندي بالسنة)',
  true,
  'جامعة ترينت الكندية بتعطي كل طالب دولي منحة دخول تلقائية من 2,500 لـ 5,500 دولار بالسنة، ومنح مرموقة لحد 15 ألف بالسنة بطلب.',
  'منح International Entrance Scholarships وPrestigious Trent International Scholarships من جامعة ترينت (Trent University) بكندا.

مين بقدر يقدّم؟
- كل طالب دولي متقدم لبكالوريوس بيتقيّم تلقائيًا لمنحة الدخول حسب معدله (80% وأكثر).
- المنح المرموقة بطلب، ومش متاحة للي بيبدأوا بالفصل الشتوي.

شو بتغطي؟
- منحة الدخول التلقائية بالسنة: 5,500 (95-100%)، 4,500 (90-94.9%)، 3,500 (85-89.9%)، 2,500 (80-84.9%)، وبتتجدد إذا حافظت على 80%.
- المنح المرموقة: لحد 15,000 دولار بالسنة (60,000 على 4 سنين)، منها منحة Moore Family لطلاب من خارج أمريكا الشمالية لحد 12,000 بالسنة.

كيف تقدّم؟
- قدّم على القبول، وللمنح المرموقة قدّم مرة وحدة من بوابة المتقدمين (Finances ثم International).

آخر موعد: 15 فبراير 2027 للمنح المرموقة (دخول خريف 2027). منحة الدخول تلقائية.',
  'منح دراسية',
  'جامعة ترينت',
  'كندا',
  'PARTIALLY_FUNDED',
  '2027-02-15',
  '15 فبراير 2027 (المنح المرموقة)',
  false, false, true,
  'https://www.trentu.ca/international/discover-trent/tuition-scholarships/scholarships',
  'https://www.trentu.ca/international/discover-trent/tuition-scholarships/scholarships',
  'Trent University', 'https://www.trentu.ca/international/discover-trent/tuition-scholarships/scholarships',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'trent-intl-entrance-scholarships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'trent-intl-entrance-scholarships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'trent-intl-entrance-scholarships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== برنامج الدكتوراه الممول بالكامل بمعهد العلوم والتكنولوجيا النمساوي (ISTA) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ista-austria-phd-2027',
  'برنامج الدكتوراه الممول بالكامل بمعهد العلوم والتكنولوجيا النمساوي (ISTA)',
  true,
  'معهد ISTA بالنمسا بيقبل طلاب دكتوراه من كل العالم بعقد عمل 5 سنين وراتب منافس، بالعلوم والرياضيات وعلوم الحاسوب، للبدء سبتمبر 2027.',
  'برنامج الدكتوراه بمعهد العلوم والتكنولوجيا النمساوي (Institute of Science and Technology Austria – ISTA) قرب فيينا.

مين بقدر يقدّم؟
- حامل بكالوريوس أو ماجستير، من أي جنسية.
- المجالات: الأحياء، الكيمياء، علم الأعصاب، الرياضيات، علوم الحاسوب، الفيزياء، علوم البيانات والحوسبة العلمية، الفلك، علوم الأرض.

شو بتغطي؟
- عقد عمل 5 سنين براتب منافس دوليًا وتأمين اجتماعي كامل.
- التمويل مستمر لحد مناقشة الرسالة إذا تقدّمك معقول.

كيف تقدّم؟
- قدّم أونلاين على موقع برنامج الدكتوراه، والمراجعين لازم يبعثوا رسائلهم قبل 12 يناير 2027.

آخر موعد: 8 يناير 2027 (3 مساءً بتوقيت وسط أوروبا). البداية 15 سبتمبر 2027.',
  'منح دراسية',
  'معهد العلوم والتكنولوجيا النمساوي',
  'النمسا',
  'FULLY_FUNDED',
  '2027-01-08',
  '8 يناير 2027',
  false, true, true,
  'https://phd.ista.ac.at/phd-application-admission/',
  'https://phd.ista.ac.at/phd-application-admission/',
  'ISTA', 'https://phd.ista.ac.at/phd-application-admission/',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ista-austria-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'ista-austria-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ista-austria-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الإعفاء الكامل من الرسوم بمدرسة هيرتي ببرلين (ماجستير) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'hertie-full-scholarships-2027',
  'منح الإعفاء الكامل من الرسوم بمدرسة هيرتي ببرلين (ماجستير)',
  true,
  'مدرسة هيرتي للحوكمة ببرلين بتقدّم منح بتغطي 100% من رسوم ماجستير السياسات العامة والشؤون الدولية وعلوم البيانات، ومنها برنامج للطلاب الأفارقة.',
  'المنح الكاملة (Full Scholarships) من مدرسة هيرتي (Hertie School) ببرلين، ألمانيا، لدخول خريف 2027.

مين بقدر يقدّم؟
- المقبولين ببرامج ماجستير السياسات العامة (MPP) والشؤون الدولية (MIA) وعلوم البيانات للسياسات العامة (MDS).
- الاختيار حسب التميّز الأكاديمي والدافع والحاجة المادية. في منح موضوعية (الأمن الدولي، حقوق الإنسان، العمل المناخي، الحوكمة الرقمية، Data for Good) وبرنامج للطلاب الأفارقة (African Scholars Programme).

شو بتغطي؟
- 100% من الرسوم الدراسية. ما بتغطي المعيشة.
- في كمان منح جزئية.

كيف تقدّم؟
- قدّم على البرنامج أولًا، وبعد القبول عندك أسبوعين تعبّي طلب التمويل (مع مقال إضافي لمعظم المنح، وممكن مقابلة).

آخر موعد: 15 يناير 2027 للي بيحتاجوا فيزا ألمانية (من خارج أوروبا)، و15 فبراير 2027 للي ما بيحتاجوا فيزا.',
  'منح دراسية',
  'مدرسة هيرتي',
  'ألمانيا',
  'PARTIALLY_FUNDED',
  '2027-01-15',
  '15 يناير 2027 (للمحتاجين فيزا)',
  false, false, true,
  'https://hertie-school.org/en/study/funding/full-scholarships',
  'https://hertie-school.org/en/study/funding/full-scholarships',
  'Hertie School', 'https://hertie-school.org/en/study/funding/full-scholarships',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'hertie-full-scholarships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'hertie-full-scholarships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'hertie-full-scholarships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== زمالات الدكتوراه الخاصة بالمعهد الجامعي الأوروبي بفلورنسا =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'eui-special-doctoral-fellowships-2027',
  'زمالات الدكتوراه الخاصة بالمعهد الجامعي الأوروبي بفلورنسا',
  true,
  'المعهد الجامعي الأوروبي بإيطاليا بيموّل دكتوراه بالتاريخ والقانون والاقتصاد والعلوم السياسية والاجتماعية لمواطني 109 دول، منها 14 دولة عربية، براتب 1,685 يورو بالشهر.',
  'زمالات EUI Special Doctoral Fellowships من المعهد الجامعي الأوروبي (European University Institute) بفلورنسا، إيطاليا، لسنة 2027-2028.

مين بقدر يقدّم؟
- مواطني الدول المدرجة. من الدول العربية: الجزائر، جزر القمر، جيبوتي، العراق، الأردن، لبنان، ليبيا، موريتانيا، المغرب، فلسطين، الصومال، السودان، سوريا، اليمن.
- ماجستير مناسب أو ما يعادله قبل 31 أغسطس 2027.
- بالتاريخ والقانون والعلوم السياسية والاجتماعية، في استثناء لجنسيات ثانية إذا الحرب أثّرت على دراستهم.

شو بتغطي؟
- منحة شهرية 1,685 يورو (من يناير 2027)، مع بدل عائلي وبدل سفر وتأمين.

كيف تقدّم؟
- قدّم على برنامج الدكتوراه بالمعهد واختار EUI Special Doctoral Fellowship Programme بنموذج الطلب.

آخر موعد: 15 يناير 2027 (2 ظهرًا بتوقيت وسط أوروبا).',
  'منح دراسية',
  'المعهد الجامعي الأوروبي',
  'إيطاليا',
  'FULLY_FUNDED',
  '2027-01-15',
  '15 يناير 2027',
  false, false, true,
  'https://www.eui.eu/en/services/academic-service/doctoral-programme/funding-information/eui-special-doctoral-fellowships',
  'https://www.eui.eu/en/services/academic-service/doctoral-programme/funding-information/eui-special-doctoral-fellowships',
  'European University Institute', 'https://www.eui.eu/en/services/academic-service/doctoral-programme/funding-information/eui-special-doctoral-fellowships',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'eui-special-doctoral-fellowships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'eui-special-doctoral-fellowships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الجزائر' as nat union all select 'جزر القمر' union all select 'جيبوتي' union all select 'العراق' union all select 'الأردن' union all select 'لبنان' union all select 'ليبيا' union all select 'موريتانيا' union all select 'المغرب' union all select 'فلسطين' union all select 'الصومال' union all select 'السودان' union all select 'سوريا' union all select 'اليمن') n
where o.slug = 'eui-special-doctoral-fellowships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح وزارة الخارجية الإيطالية للدكتوراه بالمعهد الجامعي الأوروبي (مصر وتونس) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'eui-italy-mfa-grants-phd-2027',
  'منح وزارة الخارجية الإيطالية للدكتوراه بالمعهد الجامعي الأوروبي (مصر وتونس)',
  true,
  'منحة دكتوراه بالمعهد الجامعي الأوروبي بفلورنسا للطلاب المصريين والتونسيين (ودول ثانية)، براتب 1,685 يورو بالشهر لأربع سنين.',
  'منح Italian Ministry of Foreign Affairs Grants for Foreigners Programme للدكتوراه بالمعهد الجامعي الأوروبي (EUI) بفلورنسا، إيطاليا.

مين بقدر يقدّم؟
- مواطني دول محددة، منها من الدول العربية: مصر وتونس (والقائمة فيها كمان ألبانيا، تركيا، الصين، أوكرانيا وغيرها).
- اللي معهم جنسية أوروبية كمان مش مؤهلين.

شو بتغطي؟
- 1,685 يورو بالشهر (من يناير 2027) لأول 3 سنين من وزارة الخارجية الإيطالية، والسنة الرابعة بنفس المبلغ من المعهد.
- تأمين صحي وبدل سفر.

كيف تقدّم؟
- قدّم على الدكتوراه بالمعهد واختار Grants for Foreigners بخانة جهة التمويل، وإلا ما بتنحسب.

آخر موعد: 15 يناير 2027 (موعد التقديم على دكتوراه المعهد).',
  'منح دراسية',
  'المعهد الجامعي الأوروبي ووزارة الخارجية الإيطالية',
  'إيطاليا',
  'FULLY_FUNDED',
  '2027-01-15',
  '15 يناير 2027',
  false, false, true,
  'https://www.eui.eu/en/services/academic-service/doctoral-programme/funding-information/italian-ministry-of-foreign-affairs-grants-for-foreigners-programme',
  'https://www.eui.eu/en/services/academic-service/doctoral-programme/funding-information/italian-ministry-of-foreign-affairs-grants-for-foreigners-programme',
  'European University Institute', 'https://www.eui.eu/en/services/academic-service/doctoral-programme/funding-information/italian-ministry-of-foreign-affairs-grants-for-foreigners-programme',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'eui-italy-mfa-grants-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'eui-italy-mfa-grants-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat union all select 'تونس') n
where o.slug = 'eui-italy-mfa-grants-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدكتوراه من شراكة وايت روز للعلوم الاجتماعية (ESRC) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'white-rose-esrc-dtp-2027',
  'منح الدكتوراه من شراكة وايت روز للعلوم الاجتماعية (ESRC)',
  true,
  'شراكة وايت روز (ليدز وشيفيلد ويورك وغيرها) بتقدّم منح دكتوراه بالعلوم الاجتماعية من مجلس ESRC، مفتوحة للطلاب الدوليين، للبدء 2027.',
  'منح ESRC White Rose Doctoral Training Partnership Studentships 2027-28، بجامعات ليدز وشيفيلد ويورك وبرادفورد وشيفيلد هالام وهَل ومانشستر متروبوليتان ببريطانيا.

مين بقدر يقدّم؟
- طلاب بريطانيين ودوليين، بدرجة أولى أو 2:1 أو ما يعادلها، وIELTS 6.0 (ولا أقل من 5.5 بكل مهارة).
- لازم تسكن قريب من الجامعة خلال المنحة.

شو بتغطي؟
- الرسوم بسعر UKRI القياسي، وراتب معيشة (21,805 جنيه بسنة 2026-27) ومنحة دعم بحث.
- ما بتغطي الفيزا والسفر. تأكد من الجامعة إذا بتغطي فرق الرسوم الدولية.

كيف تقدّم؟
- المرحلة 1: قدّم على الدكتوراه بالكلية (ويفضّل قبل 6 يناير 2027).
- المرحلة 2: برقم الطلب، عبّي نموذج WRDTP أونلاين.

آخر موعد: 20 يناير 2027 (5 مساءً بتوقيت بريطانيا).',
  'منح دراسية',
  'شراكة وايت روز للتدريب الدكتورالي',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-01-20',
  '20 يناير 2027',
  false, false, true,
  'https://phd.leeds.ac.uk/funding/470-esrc-white-rose-dtp-studentships-2027-28',
  'https://phd.leeds.ac.uk/funding/470-esrc-white-rose-dtp-studentships-2027-28',
  'University of Leeds', 'https://phd.leeds.ac.uk/funding/470-esrc-white-rose-dtp-studentships-2027-28',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'white-rose-esrc-dtp-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'white-rose-esrc-dtp-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'white-rose-esrc-dtp-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدكتوراه بكلية العلوم الإنسانية والفنون والاجتماعية بجامعة لانكستر =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'lancaster-ahrc-fhass-doctoral-2027',
  'منح الدكتوراه بكلية العلوم الإنسانية والفنون والاجتماعية بجامعة لانكستر',
  true,
  'جامعة لانكستر بتقدّم منح دكتوراه كاملة (AHRC وFHASS) بتغطي الرسوم والراتب، وبتدفع فرق الرسوم الدولية للطلاب الدوليين، للبدء أكتوبر 2027.',
  'منح AHRC Studentships وFHASS Doctoral Studentships من جامعة لانكستر (Lancaster University) ببريطانيا.

مين بقدر يقدّم؟
- طلاب بريطانيين ودوليين. لحد 30% من المنح للطلاب الدوليين وبنفس المعايير.
- عادة درجة أولى أو 2:1، ويفضّل ماجستير أو بتدرسه.

شو بتغطي؟
- راتب معيشة ورسوم بسعر UKRI، والجامعة بتدفع فرق الرسوم الدولية للفائزين الدوليين.

كيف تقدّم؟
- قدّم على دكتوراه بالكلية قبل 5 فبراير 2027 واذكر المنحة بخانة مصدر التمويل.
- عبّي نموذج Funding Starter قبل 11 مارس 2027 (مع مراجعَين).
- ارفع باقي الأوراق قبل 18 مارس 2027.

آخر موعد: 5 فبراير 2027 لطلب الدكتوراه (والأوراق النهائية 18 مارس 2027).',
  'منح دراسية',
  'جامعة لانكستر',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-02-05',
  '5 فبراير 2027',
  false, false, true,
  'https://www.lancaster.ac.uk/humanities-arts-and-social-sciences/postgraduate-funding/ahrc-studentships-and-fhass-doctoral-studentships/',
  'https://www.lancaster.ac.uk/humanities-arts-and-social-sciences/postgraduate-funding/ahrc-studentships-and-fhass-doctoral-studentships/',
  'Lancaster University', 'https://www.lancaster.ac.uk/humanities-arts-and-social-sciences/postgraduate-funding/ahrc-studentships-and-fhass-doctoral-studentships/',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'lancaster-ahrc-fhass-doctoral-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'lancaster-ahrc-fhass-doctoral-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'lancaster-ahrc-fhass-doctoral-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدكتوراه من مجلس AHRC بجامعة نوتنغهام (الآداب والعلوم الإنسانية) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'nottingham-ahrc-dla-2027',
  'منح الدكتوراه من مجلس AHRC بجامعة نوتنغهام (الآداب والعلوم الإنسانية)',
  true,
  'جامعة نوتنغهام بتقدّم منح دكتوراه بالآداب والعلوم الإنسانية من مجلس AHRC لمشاريع بيقترحها الطالب، مفتوحة للدوليين، للبدء أكتوبر 2027.',
  'منح AHRC Doctoral Landscape Award (DLA) من جامعة نوتنغهام (University of Nottingham) ببريطانيا.

مين بقدر يقدّم؟
- حامل ماجستير (أو بيخلّصه قبل البداية) أو خبرة مهنية أو إبداعية مكافئة.
- طلاب بريطانيين ودوليين؛ لحد 30% من المنح للدوليين، ولازم يسكنوا ببريطانيا.
- مش مؤهل إذا معك دكتوراه أو بتدرسها.

شو بتغطي؟
- الرسوم بسعر UKRI، وراتب معيشة، ومنحة دعم بحث، لمدة 42 شهر.
- UKRI ما بيغطي فرق الرسوم الدولية، والجامعة ممكن تغطيه لدخول 2027.

كيف تقدّم؟
- اختار 2-3 مشرفين، وقدّم على الدكتوراه بنوتنغهام (يفضّل قبل 1 ديسمبر)، وبعدين عبّي نموذج التمويل مع مقترح المشروع ونموذج دعم المشرف.

آخر موعد: 19 يناير 2027 (12 ظهرًا بتوقيت بريطانيا).',
  'منح دراسية',
  'جامعة نوتنغهام',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-01-19',
  '19 يناير 2027',
  false, false, true,
  'https://www.nottingham.ac.uk/arts/documents/ahrc-studentships/2027-ahrc-dla-applicant-guidance-notes.pdf',
  'https://www.nottingham.ac.uk/arts/documents/ahrc-studentships/2027-ahrc-dla-applicant-guidance-notes.pdf',
  'University of Nottingham', 'https://www.nottingham.ac.uk/arts/documents/ahrc-studentships/2027-ahrc-dla-applicant-guidance-notes.pdf',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'nottingham-ahrc-dla-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'nottingham-ahrc-dla-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'nottingham-ahrc-dla-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== دكتوراه ممولة بمدرسة ماكس بلانك الدولية لعلوم الجينوم بغوتنغن =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'imprs-genome-science-gottingen-2027',
  'دكتوراه ممولة بمدرسة ماكس بلانك الدولية لعلوم الجينوم بغوتنغن',
  true,
  'مدرسة IMPRS لعلوم الجينوم بغوتنغن، ألمانيا، بتقدّم وظائف دكتوراه ممولة بالكامل بالجينوم والبيولوجيا الجزيئية، للبدء صيف أو خريف 2027.',
  'International Max Planck Research School for Genome Science (IMPRS-GS) بجامعة غوتنغن ومعهد ماكس بلانك، ألمانيا.

مين بقدر يقدّم؟
- حاملي ماجستير بمجالات قريبة (أحياء، بيوكيمياء، معلوماتية حيوية...)، والمدرسة دولية وبتستقبل متقدمين من كل العالم.
- بتختار لحد 5 مشرفين ومشاريع، وكل مشروع إله متطلبات.

شو بتغطي؟
- وظائف دكتوراه ممولة بالكامل حسب الإعلان الرسمي.
- من المشاريع: الطب الدقيق، الخلايا الجذعية، السرطان، التنظيم الجيني والوراثي، الشيخوخة الخلوية.

كيف تقدّم؟
- عن طريق أداة التقديم الأونلاين على صفحة البرنامج. للاستفسار: imprs-gs@mpinat.mpg.de.

آخر موعد: 15 يناير 2027.',
  'منح دراسية',
  'مدرسة ماكس بلانك الدولية لعلوم الجينوم',
  'ألمانيا',
  'FULLY_FUNDED',
  '2027-01-15',
  '15 يناير 2027',
  false, false, true,
  'https://www.uni-goettingen.de/de/557720.html',
  'https://www.uni-goettingen.de/de/557720.html',
  'University of Göttingen / IMPRS-GS', 'https://www.uni-goettingen.de/de/557720.html',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'imprs-genome-science-gottingen-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'imprs-genome-science-gottingen-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'imprs-genome-science-gottingen-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== دكتوراه ممولة بمدرسة ماكس بلانك الدولية لعلوم النبات بكولونيا =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'imprs-plant-sciences-cologne-2027',
  'دكتوراه ممولة بمدرسة ماكس بلانك الدولية لعلوم النبات بكولونيا',
  true,
  'مدرسة IMPRS لعلوم النبات بكولونيا، ألمانيا، بتقدّم وظائف دكتوراه ممولة بالكامل لـ 3 سنين لمتقدمين من كل الدول.',
  'International Max Planck Research School (IMPRS) for Plant Sciences، بمعهد ماكس بلانك لأبحاث تربية النبات وجامعة كولونيا، ألمانيا (دعوة 2027).

مين بقدر يقدّم؟
- المدرسة بتشجّع متقدمين من كل الدول.
- ماجستير أو ما يعادله (4-5 سنين دراسة جامعية بمجال قريب)، ومش لازم يكون خلص وقت التقديم بس قبل البداية.
- إنجليزي جيد، وشهادة TOEFL أو IELTS مفضّلة مش إجبارية.

شو بتغطي؟
- وظائف دكتوراه ممولة بالكامل لمدة 3 سنين مع إمكانية تمديد.

كيف تقدّم؟
- بس عن طريق بوابة gradschool.mpipz.mpg.de، والمراجعين بيبعثوا رسائلهم قبل 19 يناير 2027.

آخر موعد: 5 يناير 2027 (11:59 مساءً بتوقيت وسط أوروبا). الموعد قريب، فقدّم بسرعة.',
  'منح دراسية',
  'مدرسة ماكس بلانك الدولية لعلوم النبات',
  'ألمانيا',
  'FULLY_FUNDED',
  '2027-01-05',
  '5 يناير 2027',
  false, false, true,
  'https://www.mpipz.mpg.de/imprs/imprs-application',
  'https://www.mpipz.mpg.de/imprs/imprs-application',
  'Max Planck Institute for Plant Breeding Research', 'https://www.mpipz.mpg.de/imprs/imprs-application',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'imprs-plant-sciences-cologne-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'imprs-plant-sciences-cologne-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'imprs-plant-sciences-cologne-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدكتوراه من الحكومة الإيرلندية وHardiman بجامعة غالواي =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'galway-goi-hardiman-phd-2027',
  'منح الدكتوراه من الحكومة الإيرلندية وHardiman بجامعة غالواي',
  true,
  'جامعة غالواي بإيرلندا بتقدّم منح دكتوراه لكل الجنسيات بتغطي الرسوم كاملة وراتب 25 ألف يورو بالسنة لأربع سنين، للبدء سبتمبر 2027.',
  'برنامج University of Galway Government of Ireland Scholarships PhD (ومنح Hardiman) من جامعة غالواي (University of Galway) بإيرلندا، لسنة 2027.

مين بقدر يقدّم؟
- كل الجنسيات، بكل التخصصات.
- لازم مشرف بجامعة غالواي، ودرجة أولى أو 2:1 أو ماجستير (أو ما يعادلها)، وشروط اللغة الإنجليزية.

شو بتغطي؟
- راتب 25,000 يورو بالسنة لأربع سنين.
- إعفاء كامل من الرسوم (للأوروبيين وغير الأوروبيين) وتكاليف بحث. رسوم الطالب السنوية (levy) على حسابك.

كيف تقدّم؟
- تواصل مع مشرف مبكرًا: إبداء الاهتمام قبل 8 يناير 2027، والنماذج للمشرف قبل 2 فبراير 2027، والمشرف بيقدّم الطلب على نظام CRIS.

آخر موعد: 5 فبراير 2027 (5 مساءً بتوقيت إيرلندا) لتقديم المشرف. البداية 1 سبتمبر 2027.',
  'منح دراسية',
  'جامعة غالواي',
  'إيرلندا',
  'FULLY_FUNDED',
  '2027-02-05',
  '5 فبراير 2027 (إبداء الاهتمام 8 يناير)',
  false, false, true,
  'https://universityofgalway.ie/galwayphd/',
  'https://universityofgalway.ie/galwayphd/',
  'University of Galway', 'https://universityofgalway.ie/galwayphd/',
  '2026-12-26 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'galway-goi-hardiman-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'galway-goi-hardiman-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'galway-goi-hardiman-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدكتوراه EMPOWER من الحكومة الإيرلندية بكلية ترينيتي دبلن 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'tcd-empower-phd-2027',
  'منح الدكتوراه EMPOWER من الحكومة الإيرلندية بكلية ترينيتي دبلن 2027',
  true,
  'كلية ترينيتي دبلن بتقدّم منح دكتوراه لكل الجنسيات: راتب 25 ألف يورو بالسنة لأربع سنين ومساهمة بالرسوم وتكاليف البحث، للبدء سبتمبر 2027.',
  'برنامج Trinity EMPOWER Government of Ireland PhD Scholarships من كلية ترينيتي دبلن (Trinity College Dublin) بإيرلندا، لسنة 2027.

مين بقدر يقدّم؟
- كل الجنسيات، وما في حد للعمر، وبكل التخصصات.
- لازم تكون حاصل (أو متوقع تحصل قبل 30 يونيو 2027) على درجة أولى أو 2:1 أو ما يعادلها، وتنقبل بالدكتوراه بدوام كامل بترينيتي.

شو بتغطي؟
- راتب 25,000 يورو بالسنة لحد أربع سنين.
- لحد 5,750 يورو بالسنة من الرسوم، و3,000 يورو بالسنة لتكاليف البحث.
- تغطية فرق رسوم الطلاب من خارج أوروبا بتعتمد على قرار الكلية (بينعرف تقريبًا بأوائل آذار).

كيف تقدّم؟
- تواصل مع مشرف بترينيتي، وقدّم طلب المنحة على صفحة البرنامج قبل الموعد. الطلبات المتأخرة ما بتنقبل.

آخر موعد: 29 يناير 2027 (12 الظهر بتوقيت إيرلندا). النتائج بأبريل 2027، والبداية 1 سبتمبر 2027.',
  'منح دراسية',
  'كلية ترينيتي دبلن',
  'إيرلندا',
  'FULLY_FUNDED',
  '2027-01-29',
  '29 يناير 2027',
  false, false, true,
  'https://www.tcd.ie/graduatestudies/awards/empower/',
  'https://www.tcd.ie/graduatestudies/awards/empower/',
  'Trinity College Dublin', 'https://www.tcd.ie/graduatestudies/awards/empower/',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'tcd-empower-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'tcd-empower-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'tcd-empower-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الحكومة التركية (Türkiye Bursları) 2027 للبكالوريوس والماجستير والدكتوراه =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'turkiye-burslari-2027',
  'منح الحكومة التركية (Türkiye Bursları) 2027 للبكالوريوس والماجستير والدكتوراه',
  true,
  'منح الحكومة التركية الممولة بالكامل لكل الجنسيات: رسوم وسكن وراتب شهري وتأمين صحي وتذكرة طيران وسنة لغة تركية. التقديم من 10 يناير لحد 20 فبراير 2027.',
  'منح Türkiye Bursları من الحكومة التركية (رئاسة أتراك المهجر والمجتمعات ذات القربى YTB)، للدراسة بالجامعات التركية بالسنة الدراسية 2027-2028.

مين بقدر يقدّم؟
- طلاب من كل الدول (ما عدا حاملي الجنسية التركية)، للبكالوريوس والماجستير والدكتوراه.
- في حدود عمر ومعدلات دنيا حسب المرحلة، مفصلة على موقع المنحة.

شو بتغطي؟
- رسوم الدراسة كاملة وسكن جامعي.
- راتب شهري وتأمين صحي.
- تذكرة طيران ذهاب وعودة مرة وحدة.
- سنة تحضيرية لتعلّم اللغة التركية.

كيف تقدّم؟
- التقديم إلكتروني ومجاني على موقع Türkiye Scholarships الرسمي بس، وبتقدر تختار لحد 12 برنامج.

آخر موعد: فترة التقديم العامة من 10 يناير لحد 20 فبراير 2027 حسب التقويم الرسمي للمنحة.',
  'منح دراسية',
  'منح الحكومة التركية (YTB)',
  'تركيا',
  'FULLY_FUNDED',
  '2027-02-20',
  'التقديم من 10 يناير لحد 20 فبراير 2027',
  false, true, true,
  'https://www.turkiyeburslari.gov.tr/calendar',
  'https://www.turkiyeburslari.gov.tr/calendar',
  'Türkiye Scholarships', 'https://www.turkiyeburslari.gov.tr/calendar',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'turkiye-burslari-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير' union all select 'دكتوراه') d
where o.slug = 'turkiye-burslari-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'turkiye-burslari-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة YTB وبنك التنمية الإسلامي المشتركة للدراسة بتركيا 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ytb-isdb-joint-scholarship-2027',
  'منحة YTB وبنك التنمية الإسلامي المشتركة للدراسة بتركيا 2027',
  true,
  'برنامج مشترك بين منح تركيا وبنك التنمية الإسلامي لطلاب الدول الأعضاء بالبنك (ومنها كل الدول العربية): رسوم وسكن وراتب وتأمين وطيران. التقديم من 10 يناير لحد 20 فبراير 2027.',
  'برنامج YTB – Islamic Development Bank (IsDB) Joint Scholarship Program 2027، بين منح الحكومة التركية (Türkiye Bursları) وبنك التنمية الإسلامي.

مين بقدر يقدّم؟
- طلاب متفوقين من الدول الأعضاء ببنك التنمية الإسلامي (والدول العربية كلها أعضاء) ومن المجتمعات المسلمة حول العالم.
- للدبلوم المشارك والبكالوريوس والماجستير والدكتوراه، بتخصصات مرتبطة بأهداف التنمية المستدامة (القائمة بملف PDF على صفحة الإعلان).

شو بتغطي؟
- رسوم الدراسة ودعم سكن.
- راتب شهري وتأمين صحي.
- سنة لغة تركية وتذكرة طيران ذهاب وعودة مرة وحدة.

كيف تقدّم؟
- قدّم على موقع Türkiye Scholarships الرسمي، وبقسم "Joint Scholarship Programs" اختار "Yes" للبرنامج المشترك.

آخر موعد: التقديم من 10 يناير لحد 20 فبراير 2027.',
  'منح دراسية',
  'منح تركيا وبنك التنمية الإسلامي',
  'تركيا',
  'FULLY_FUNDED',
  '2027-02-20',
  'التقديم من 10 يناير لحد 20 فبراير 2027',
  false, false, true,
  'https://turkiyeburslari.gov.tr/duyurular/ytb-islam-kalkinma-bankasi-isdb-ortak-burs-programi-2027-basvuru-donemi-128',
  'https://turkiyeburslari.gov.tr/duyurular/ytb-islam-kalkinma-bankasi-isdb-ortak-burs-programi-2027-basvuru-donemi-128',
  'Türkiye Scholarships', 'https://turkiyeburslari.gov.tr/duyurular/ytb-islam-kalkinma-bankasi-isdb-ortak-burs-programi-2027-basvuru-donemi-128',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ytb-isdb-joint-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير' union all select 'دكتوراه') d
where o.slug = 'ytb-isdb-joint-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ytb-isdb-joint-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدكتوراه من كلية اللاهوت والدراسات الدينية بجامعة إدنبرة 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'edinburgh-divinity-phd-2027',
  'منح الدكتوراه من كلية اللاهوت والدراسات الدينية بجامعة إدنبرة 2027',
  true,
  'كلية Divinity بجامعة إدنبرة بتقدّم منح دكتوراه للطلاب البريطانيين والدوليين بتغطي الرسوم وراتب بمعدل UKRI لثلاث سنين، للبدء سبتمبر 2027.',
  'منح School of Divinity PhD Research Scholarships من جامعة إدنبرة (University of Edinburgh) ببريطانيا، لدخول سبتمبر 2027.

مين بقدر يقدّم؟
- الطلاب البريطانيين والدوليين، بدوام كامل أو جزئي أو عن بُعد.
- لازم تقدّم على الدكتوراه بكلية Divinity (الدراسات الدينية، اللاهوت، تاريخ الأديان...) قبل ما تقدّم على المنحة.

شو بتغطي؟
- رسوم الدراسة كاملة.
- راتب سنوي بمعدل UKRI (21,805 جنيه بسنة 2026-27) لثلاث سنين.

كيف تقدّم؟
- قدّم على الدكتوراه أول، وبعدين عبّي نموذج المنحة الإلكتروني.

آخر موعد: 2 فبراير 2027 (23:59 بتوقيت بريطانيا). النتائج آخر مايو 2027.',
  'منح دراسية',
  'جامعة إدنبرة',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-02-02',
  '2 فبراير 2027',
  false, false, true,
  'https://registryservices.ed.ac.uk/student-funding/postgraduate/international/humanities/divinity/school-scholarships',
  'https://registryservices.ed.ac.uk/student-funding/postgraduate/international/humanities/divinity/school-scholarships',
  'University of Edinburgh', 'https://registryservices.ed.ac.uk/student-funding/postgraduate/international/humanities/divinity/school-scholarships',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'edinburgh-divinity-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'edinburgh-divinity-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'edinburgh-divinity-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== زمالة Iso Lomso للباحثين الأفارقة بمعهد ستيلينبوش للدراسات المتقدمة 2028 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'stias-iso-lomso-2028',
  'زمالة Iso Lomso للباحثين الأفارقة بمعهد ستيلينبوش للدراسات المتقدمة 2028',
  true,
  'زمالة لثلاث سنين للباحثين الأفارقة بعد الدكتوراه بمعهد STIAS بجنوب أفريقيا: طيران وسكن وراتب شهري لفترات إقامة مجموعها عشر شهور.',
  'زمالة Iso Lomso من معهد ستيلينبوش للدراسات المتقدمة (STIAS) بجنوب أفريقيا، دورة 2028.

مين بقدر يقدّم؟
- مواطني الدول الأفريقية (ومنها الدول العربية بأفريقيا)، بكل التخصصات.
- عمرك 42 سنة أو أقل بتاريخ 1 يناير 2027، وأخذت الدكتوراه بعد 1 يناير 2019.

شو بتغطي؟
- ارتباط بالمعهد لثلاث سنين، فيها فترات إقامة مجموعها عشر شهور (كل فترة بين عشر أسابيع وخمس شهور).
- تذكرة طيران اقتصادية ذهاب وعودة، وسكن قريب من المعهد، وراتب شهري للمعيشة.
- مكتب وكمبيوتر ومكتبة وغدا يومي، ودعم لرعاية الأطفال الصغار.

كيف تقدّم؟
- عبّي نموذج الطلب على موقع STIAS مع مقترح بحثك.

آخر موعد: 15 فبراير 2027 (12 الظهر UTC).',
  'زمالات',
  'معهد ستيلينبوش للدراسات المتقدمة STIAS',
  'جنوب أفريقيا',
  'FULLY_FUNDED',
  '2027-02-15',
  '15 فبراير 2027',
  false, false, true,
  'https://www.stias.ac.za/fellowships/apply/iso-lomso/',
  'https://www.stias.ac.za/fellowships/apply/iso-lomso/',
  'STIAS', 'https://www.stias.ac.za/fellowships/apply/iso-lomso/',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'stias-iso-lomso-2028');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بحث وما بعد الدكتوراه' as lvl) d
where o.slug = 'stias-iso-lomso-2028'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'stias-iso-lomso-2028'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة التميّز الأفريقي من جامعة غلاسكو للماجستير 2027 (خصم 75% من الرسوم) =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'glasgow-african-excellence-2027',
  'منحة التميّز الأفريقي من جامعة غلاسكو للماجستير 2027 (خصم 75% من الرسوم)',
  true,
  'جامعة غلاسكو بتقدّم لحد 21 منحة بتخصم 75% من رسوم الماجستير لطلاب أفريقيا، ومنهم مصر والمغرب وتونس والجزائر وليبيا والسودان وموريتانيا.',
  'منحة University of Glasgow African Excellence Award من جامعة غلاسكو (University of Glasgow) ببريطانيا، لسنة 2027-28 (دخول سبتمبر 2027).

مين بقدر يقدّم؟
- مقيم بأفريقيا وحامل جواز من الدول المؤهلة، ومنها: الجزائر ومصر وليبيا والمغرب وتونس والسودان وموريتانيا.
- علامات بتعادل الدرجة الأولى البريطانية (First Class)، ورسومك دولية، وعندك قبول بماجستير تدريسي لسنة وحدة.
- الدبلومات والشهادات العليا (PgDip/PgCert) مش مشمولة.

شو بتغطي؟
- خصم 75% من رسوم الماجستير (مثلًا 20,542.50 جنيه لتخصصات الآداب، والقيمة الفعلية حسب رسالة القبول).
- مصاريف المعيشة على حسابك.

كيف تقدّم؟
- قدّم على الماجستير وخذ قبول، وبعدين قدّم على المنحة من صفحتها.

آخر موعد: 31 مارس 2027 (23:59 بتوقيت بريطانيا). المرشحين النهائيين بيوصلهم رد لحد 7 مايو 2027.',
  'منح دراسية',
  'جامعة غلاسكو',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-03-31',
  '31 مارس 2027',
  false, false, true,
  'https://www.gla.ac.uk/scholarships/universityofglasgowafricanexcellenceaward',
  'https://www.gla.ac.uk/scholarships/universityofglasgowafricanexcellenceaward',
  'University of Glasgow', 'https://www.gla.ac.uk/scholarships/universityofglasgowafricanexcellenceaward',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'glasgow-african-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'glasgow-african-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الجزائر' as nat union all select 'مصر' union all select 'ليبيا' union all select 'المغرب' union all select 'تونس' union all select 'السودان' union all select 'موريتانيا') n
where o.slug = 'glasgow-african-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة نائب الرئيس (Vice-Chancellor's Scholarship) للبكالوريوس بجامعة بريستول 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bristol-vc-scholarship-ug-2027',
  'منحة نائب الرئيس (Vice-Chancellor''s Scholarship) للبكالوريوس بجامعة بريستول 2027',
  true,
  'جامعة بريستول بتقدّم منحة 1,552 جنيه لطلاب البكالوريوس البريطانيين والدوليين المتفوقين اللي بيبدوا سنة 2027-28.',
  'منحة Vice-Chancellor''s Scholarship من جامعة بريستول (University of Bristol) ببريطانيا، لدخول البكالوريوس 2027-28.

مين بقدر يقدّم؟
- الطلاب الدوليين والبريطانيين اللي ناويين يبدوا البكالوريوس ببريستول بسنة 2027-28.

شو بتغطي؟
- مبلغ 1,552 جنيه إسترليني بينصرف على ثلاث دفعات لسنة وحدة.
- المنحة مش مبنية على الحاجة المادية، وهي دعم جزئي وما بتغطي الرسوم.

كيف تقدّم؟
- قدّم من صفحة المنحة على موقع الجامعة (الطلبات مفتوحة لدخول 2027-28).

آخر موعد: 7 مارس 2027 (11:59 بالليل).',
  'منح دراسية',
  'جامعة بريستول',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-03-07',
  '7 مارس 2027',
  false, false, true,
  'https://bristol.ac.uk/students/support/finances/scholarships/vc-scholarship',
  'https://bristol.ac.uk/students/support/finances/scholarships/vc-scholarship',
  'University of Bristol', 'https://bristol.ac.uk/students/support/finances/scholarships/vc-scholarship',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bristol-vc-scholarship-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'bristol-vc-scholarship-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'bristol-vc-scholarship-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدكتوراه من كلية القانون بجامعة إدنبرة (Ewen Cameron) 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'edinburgh-law-ewen-cameron-phd-2027',
  'منح الدكتوراه من كلية القانون بجامعة إدنبرة (Ewen Cameron) 2027',
  true,
  'كلية القانون بجامعة إدنبرة بتقدّم منحتين دكتوراه كاملتين للبريطانيين والدوليين: الرسوم وراتب بمعدل UKRI لثلاث سنين.',
  'منح Edinburgh Law School and Ewen Cameron Studentships من جامعة إدنبرة (University of Edinburgh) ببريطانيا، للسنة 2027/2028.

مين بقدر يقدّم؟
- الطلاب البريطانيين والدوليين اللي بيبدوا دكتوراه بكلية القانون (سبتمبر 2027 أو يناير 2028).
- اللي عندهم تمويل من جهة ثانية مش مؤهلين، والطلاب اللي بدهم فيزا لازم يدرسوا بدوام كامل.

شو بتغطي؟
- رسوم الدراسة كاملة.
- راتب سنوي بمعدل UKRI (21,805 جنيه بسنة 2026-27) لثلاث سنين.
- عدد المنح: اثنتين.

كيف تقدّم؟
- قدّم على الدكتوراه قبل الموعد بعشر أيام عمل على الأقل، وبعدين عبّي نموذج المنحة.

آخر موعد: 2 فبراير 2027 (23:59 بتوقيت بريطانيا). النتائج آخر أبريل 2027.',
  'منح دراسية',
  'جامعة إدنبرة',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-02-02',
  '2 فبراير 2027',
  false, false, true,
  'https://registryservices.ed.ac.uk/student-funding/postgraduate/international/humanities/law/law-cameron',
  'https://registryservices.ed.ac.uk/student-funding/postgraduate/international/humanities/law/law-cameron',
  'University of Edinburgh', 'https://registryservices.ed.ac.uk/student-funding/postgraduate/international/humanities/law/law-cameron',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'edinburgh-law-ewen-cameron-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'edinburgh-law-ewen-cameron-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'edinburgh-law-ewen-cameron-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدكتوراه من كلية إدنبرة للفنون (ECA) 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'edinburgh-eca-phd-scholarships-2027',
  'منح الدكتوراه من كلية إدنبرة للفنون (ECA) 2027',
  true,
  'كلية إدنبرة للفنون بتقدّم منح دكتوراه للطلاب البريطانيين والدوليين بتغطي الرسوم وراتب بمعدل UKRI لثلاث سنين، للبدء سبتمبر 2027.',
  'منح Edinburgh College of Art PhD Scholarships من جامعة إدنبرة (University of Edinburgh) ببريطانيا، لدخول سبتمبر 2027.

مين بقدر يقدّم؟
- طلاب الدكتوراه الجداد برسوم محلية أو دولية، بدوام كامل أو جزئي، بالحرم أو عن بُعد.
- تخصصات الكلية: الفن، التصميم، العمارة، تاريخ الفن، الموسيقى وغيرها.

شو بتغطي؟
- رسوم الدراسة كاملة (محلية أو دولية).
- راتب سنوي بمعدل UKRI لسنة 2027-28 لثلاث سنين (21,805 جنيه بسنة 2026-27).

كيف تقدّم؟
- قدّم طلب الدكتوراه كامل قبل 19 يناير 2027، وبعدين قدّم على المنحة.

آخر موعد: 2 فبراير 2027 (23:59 بتوقيت بريطانيا). النتائج بنص أبريل 2027.',
  'منح دراسية',
  'جامعة إدنبرة',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-02-02',
  '2 فبراير 2027 (طلب الدكتوراه قبل 19 يناير)',
  false, false, true,
  'https://registryservices.ed.ac.uk/student-funding/postgraduate/international/humanities/edinburgh-college-of-art/school-scholarships',
  'https://registryservices.ed.ac.uk/student-funding/postgraduate/international/humanities/edinburgh-college-of-art/school-scholarships',
  'University of Edinburgh', 'https://registryservices.ed.ac.uk/student-funding/postgraduate/international/humanities/edinburgh-college-of-art/school-scholarships',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'edinburgh-eca-phd-scholarships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'edinburgh-eca-phd-scholarships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'edinburgh-eca-phd-scholarships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح البحث من كلية الآداب والعلوم الإنسانية والاجتماعية بجامعة إدنبرة 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'edinburgh-cahss-research-awards-2027',
  'منح البحث من كلية الآداب والعلوم الإنسانية والاجتماعية بجامعة إدنبرة 2027',
  true,
  'جامعة إدنبرة بتقدّم منح دكتوراه كاملة للطلاب البريطانيين والدوليين بكليات الأعمال واللغات والفلسفة وعلم النفس واللاهوت: الرسوم وراتب لثلاث سنين.',
  'منح College of Arts, Humanities and Social Sciences Research Awards من جامعة إدنبرة (University of Edinburgh) ببريطانيا، لسنة 2027/2028.

مين بقدر يقدّم؟
- المتقدمين للدكتوراه من بريطانيا ومن كل العالم، بأربع كليات: كلية الأعمال (Business School)، كلية Divinity، كلية الآداب واللغات والثقافات، وكلية الفلسفة وعلم النفس وعلوم اللغة.
- برامج الماجستير البحثي (MSc by Research) مش مشمولة.

شو بتغطي؟
- رسوم الدراسة كاملة.
- راتب سنوي بمعدل UKRI لثلاث سنين (أربع سنين لبرنامج الدكتوراه المتكامل بكلية الأعمال).

كيف تقدّم؟
- قدّم على الدكتوراه قبل الموعد بخمس أيام عمل على الأقل، وبعدين عبّي نموذج المنحة.

آخر موعد: 2 فبراير 2027 (23:59 بتوقيت بريطانيا).',
  'منح دراسية',
  'جامعة إدنبرة',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-02-02',
  '2 فبراير 2027',
  false, false, true,
  'https://registryservices.ed.ac.uk/student-funding/postgraduate/international/humanities/cross-disciplinary/college-awards',
  'https://registryservices.ed.ac.uk/student-funding/postgraduate/international/humanities/cross-disciplinary/college-awards',
  'University of Edinburgh', 'https://registryservices.ed.ac.uk/student-funding/postgraduate/international/humanities/cross-disciplinary/college-awards',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'edinburgh-cahss-research-awards-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'edinburgh-cahss-research-awards-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'edinburgh-cahss-research-awards-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منحة ماجستير الذكاء الاصطناعي للعلوم بمعهد AIMS جنوب أفريقيا (بدعم Google DeepMind) 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'aims-ai-for-science-masters-2027',
  'منحة ماجستير الذكاء الاصطناعي للعلوم بمعهد AIMS جنوب أفريقيا (بدعم Google DeepMind) 2027',
  true,
  'معهد AIMS بجنوب أفريقيا بيقدّم حوالي 40 منحة كاملة لماجستير الذكاء الاصطناعي للعلوم لطلاب أفريقيا، بدعم من Google DeepMind، للبدء سبتمبر 2027.',
  'برنامج AI for Science Master''s من المعهد الأفريقي للعلوم الرياضية (AIMS South Africa)، بدعم من Google DeepMind، دفعة 2027-28 (وهي آخر دفعة بالبرنامج).

مين بقدر يقدّم؟
- طلاب من كل أفريقيا (ومنها الدول العربية بأفريقيا) مهتمين بالرياضيات والذكاء الاصطناعي وتعلّم الآلة.

شو بتغطي؟
- منحة كاملة، مع أجهزة وتكاليف حوسبة.
- حوالي 40 منحة بالسنة.

كيف تقدّم؟
- التقديم بيفتح 4 يناير 2027 على موقع البرنامج.

آخر موعد: الجولة الأولى 8 مارس 2027 (11:59 بالليل بتوقيت جنوب أفريقيا). البداية سبتمبر 2027.',
  'منح دراسية',
  'المعهد الأفريقي للعلوم الرياضية AIMS',
  'جنوب أفريقيا',
  'FULLY_FUNDED',
  '2027-03-08',
  '8 مارس 2027 (التقديم بيفتح 4 يناير)',
  false, false, true,
  'https://ai.aims.ac.za/',
  'https://ai.aims.ac.za/',
  'AIMS South Africa', 'https://ai.aims.ac.za/',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'aims-ai-for-science-masters-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'aims-ai-for-science-masters-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'aims-ai-for-science-masters-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح Global Talent Fund BIG للبكالوريوس بالرياضيات بجامعة إدنبرة لأصحاب ميداليات الأولمبياد =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'edinburgh-gtf-big-maths-2027',
  'منح Global Talent Fund BIG للبكالوريوس بالرياضيات بجامعة إدنبرة لأصحاب ميداليات الأولمبياد',
  true,
  'جامعة إدنبرة بتقدّم منح بكالوريوس رياضيات لأي جنسية للحاصلين على ميداليات بأولمبياد الرياضيات أو المعلوماتية أو الفيزياء: رسوم ودعم معيشة وراتب.',
  'منح Global Talent Fund BIG Scholarships من كلية الرياضيات بجامعة إدنبرة (University of Edinburgh) ببريطانيا.

مين بقدر يقدّم؟
- طلاب من أي دولة حاصلين على ميدالية ذهبية أو فضية أو برونزية بـ IMO أو IOI أو IPhO أو RMM (أو ذهبية/فضية بـ EGMO).
- للدراسة بكالوريوس بدوام كامل بكلية الرياضيات (طلاب MMath لازم يدخلوا مباشرة على السنة الثانية).

شو بتغطي؟
- تكاليف الدراسة، ومساعدة بمصاريف المعيشة، وراتب، لحد أربع سنين.
- فعاليات وفرص تدريب ومشاريع بحثية.

كيف تقدّم؟
- قدّم على البكالوريوس، وبعدين قدّم على المنحة من صفحتها.

آخر موعد: 31 مارس 2027 (23:59 بتوقيت بريطانيا). النتائج لحد 23 أبريل 2027.',
  'منح دراسية',
  'جامعة إدنبرة',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-03-31',
  '31 مارس 2027',
  false, false, true,
  'https://registryservices.ed.ac.uk/scholarships-and-student-funding/prospective-undergraduates/international-and-eu-students/global',
  'https://registryservices.ed.ac.uk/scholarships-and-student-funding/prospective-undergraduates/international-and-eu-students/global',
  'University of Edinburgh', 'https://registryservices.ed.ac.uk/scholarships-and-student-funding/prospective-undergraduates/international-and-eu-students/global',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'edinburgh-gtf-big-maths-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'edinburgh-gtf-big-maths-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'edinburgh-gtf-big-maths-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== منح الدكتوراه EMPOWER من الحكومة الإيرلندية بجامعة مدينة دبلن DCU 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'dcu-empower-phd-2027',
  'منح الدكتوراه EMPOWER من الحكومة الإيرلندية بجامعة مدينة دبلن DCU 2027',
  true,
  'جامعة مدينة دبلن بتقدّم منح دكتوراه بتغطي الرسوم كاملة (أوروبية أو دولية) وراتب 25 ألف يورو بالسنة لأربع سنين، للبدء سبتمبر 2027.',
  'برنامج EMPOWER PhD Scholarships (منح الحكومة الإيرلندية) من جامعة مدينة دبلن (Dublin City University) بإيرلندا، للبدء سبتمبر 2027.

مين بقدر يقدّم؟
- متقدمين للدكتوراه بدوام كامل، والرسوم مغطاة سواء كنت أوروبي أو من خارج أوروبا.
- لازم يكون معك تزكية مكتوبة من مشرف محتمل بـ DCU على النموذج الرسمي، والطلب بدون تزكية ما بينراجع.

شو بتغطي؟
- راتب 25,000 يورو بالسنة لأربع سنين.
- رسوم الدراسة كاملة (EU أو non-EU)، وحوالي 3,500 يورو بالسنة لتكاليف البحث.

كيف تقدّم؟
- تواصل مع مشرف بـ DCU وخذ تزكيته، وبعدين قدّم من صفحة البرنامج.

آخر موعد: 4 فبراير 2027. الطلبات المتأخرة ما بتنقبل.',
  'منح دراسية',
  'جامعة مدينة دبلن DCU',
  'إيرلندا',
  'FULLY_FUNDED',
  '2027-02-04',
  '4 فبراير 2027',
  false, false, true,
  'https://www.dcu.ie/empower-signup',
  'https://www.dcu.ie/empower-signup',
  'Dublin City University', 'https://www.dcu.ie/empower-signup',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'dcu-empower-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'dcu-empower-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'dcu-empower-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== برنامج التدريب البحثي الدولي بأكاديميا سينيكا في تايوان (TIIP) 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'academia-sinica-tiip-2027',
  'برنامج التدريب البحثي الدولي بأكاديميا سينيكا في تايوان (TIIP) 2027',
  true,
  'تدريب بحثي مدفوع لشهرين بأكاديميا سينيكا في تايوان لطلاب السنة الأخيرة والماجستير وخريجيهم: راتب 30 ألف دولار تايواني بالشهر ونص تذكرة الطيران.',
  'برنامج Taiwan International Internship Program (TIIP) من أكاديميا سينيكا (Academia Sinica)، أكبر مؤسسة بحثية بتايوان، لصيف 2027.

مين بقدر يقدّم؟
- طلاب البكالوريوس بالسنة الأخيرة، وطلاب الماجستير، وحملة البكالوريوس أو الماجستير.
- طلاب الدكتوراه واللي شاركوا بالبرنامج قبل مش مؤهلين.

شو بتغطي؟
- راتب 30,000 دولار تايواني بالشهر (قبل الضريبة).
- نص سعر أرخص تذكرة طيران اقتصادية ذهاب وعودة (لحد 15,000 دولار تايواني).
- سكن داخل الحرم بسعر مناسب (على حسابك).
- التدريب لشهرين بإحدى ثلاث دفعات بين مايو وأغسطس 2027.

كيف تقدّم؟
- قدّم على بوابة البرنامج واختار المشرفين من قائمة المختبرات.

آخر موعد: التقديم من 28 ديسمبر 2026 لحد 15 يناير 2027 (23:59 بتوقيت تايوان).',
  'زمالات',
  'أكاديميا سينيكا',
  'تايوان',
  'PARTIALLY_FUNDED',
  '2027-01-15',
  '15 يناير 2027',
  false, false, true,
  'https://tigpsip.apps.sinica.edu.tw/pageEligibility.php',
  'https://tigpsip.apps.sinica.edu.tw/pageEligibility.php',
  'Academia Sinica', 'https://tigpsip.apps.sinica.edu.tw/pageEligibility.php',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'academia-sinica-tiip-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'academia-sinica-tiip-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'academia-sinica-tiip-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== وظائف الدكتوراه المموّلة بمدرسة برلين للدراسات العالمية والعابرة للأقاليم (BGTS) 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'scripts-bgts-doctoral-2027',
  'وظائف الدكتوراه المموّلة بمدرسة برلين للدراسات العالمية والعابرة للأقاليم (BGTS) 2027',
  true,
  'مجموعة SCRIPTS ببرلين بتقدّم 3 وظائف دكتوراه مدفوعة (E13 بنسبة 75%) لثلاث سنين لكل الجنسيات بالعلوم الاجتماعية، للبدء سبتمبر 2027.',
  'برنامج Berlin Graduate School of Global and Transregional Studies (BGTS) ضمن مجموعة التميّز SCRIPTS بجامعة برلين الحرة، بألمانيا.

مين بقدر يقدّم؟
- كل الجنسيات بدون تفضيل للأوروبيين.
- ماجستير بالعلوم الاجتماعية (سياسة، دراسات مناطق، اجتماع، فلسفة، تاريخ، اقتصاد، قانون) بمعدل جيد على الأقل، وبتقدر تقدّم قبل ما تخلص.
- إنجليزي C1 (IELTS 7.0 أو TOEFL iBT 95)، والألماني مش مطلوب.

شو بتغطي؟
- عقد عمل كباحث دكتوراه براتب E13 بنسبة 75% لثلاث سنين ببرلين.
- عدد الوظائف: 3.

كيف تقدّم؟
- قدّم أونلاين على صفحة التقديم بموقع SCRIPTS.

آخر موعد: 15 يناير 2027 (11:59 بالليل بتوقيت وسط أوروبا). القرار النهائي تقريبًا بأبريل 2027.',
  'منح دراسية',
  'جامعة برلين الحرة (SCRIPTS)',
  'ألمانيا',
  'FULLY_FUNDED',
  '2027-01-15',
  '15 يناير 2027',
  false, false, true,
  'https://www.scripts-berlin.eu/birt/bgts/bgts-application/index.html',
  'https://www.scripts-berlin.eu/birt/bgts/bgts-application/index.html',
  'SCRIPTS Cluster of Excellence', 'https://www.scripts-berlin.eu/birt/bgts/bgts-application/index.html',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'scripts-bgts-doctoral-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'scripts-bgts-doctoral-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'scripts-bgts-doctoral-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== التدريب الصيفي المدفوع بمعهد ماكس بلانك لعلم الفلك في هايدلبرغ 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'mpia-summer-internship-2027',
  'التدريب الصيفي المدفوع بمعهد ماكس بلانك لعلم الفلك في هايدلبرغ 2027',
  true,
  'معهد ماكس بلانك لعلم الفلك بيقدّم تدريب صيفي لطلاب البكالوريوس والماجستير من كل العالم: راتب حوالي ألف يورو صافي بالشهر ودعم تكاليف السفر.',
  'برنامج Student Summer Internship 2027 من معهد ماكس بلانك لعلم الفلك (MPIA) في هايدلبرغ بألمانيا.

مين بقدر يقدّم؟
- طلاب البكالوريوس والماجستير من أي مكان بالعالم، وفي على الأقل تدريبين محجوزين لطلاب من الدول النامية.
- اللي خلصوا الماجستير سنة 2025 أو قبل، وطلاب الدكتوراه، مش مؤهلين.
- طلاب البكالوريوس من خارج أوروبا لازم يكونوا مكملين أربع فصول على الأقل وما يتخرجوا قبل نهاية التدريب.

شو بتغطي؟
- راتب حوالي 1,000 يورو صافي بالشهر مع تأمينات اجتماعية كاملة.
- دعم تكاليف السفر، ومساعدة بإيجاد سكن (السكن على حسابك).
- لحد ثلاث شهور بين مايو وسبتمبر 2027، دوام كامل بالإنجليزي.

كيف تقدّم؟
- ارفع كل الأوراق على صفحة التقديم بموقع المعهد. الطلبات الناقصة أو المتأخرة ما بتنقبل.

آخر موعد: 14 يناير 2027 (11:59 بالليل بتوقيت وسط أوروبا).',
  'زمالات',
  'معهد ماكس بلانك لعلم الفلك',
  'ألمانيا',
  'PARTIALLY_FUNDED',
  '2027-01-14',
  '14 يناير 2027',
  false, false, true,
  'https://www.mpia.de/en/careers/internships/summer',
  'https://www.mpia.de/en/careers/internships/summer',
  'Max Planck Institute for Astronomy', 'https://www.mpia.de/en/careers/internships/summer',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'mpia-summer-internship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'mpia-summer-internship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'mpia-summer-internship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== المدرسة الصيفية البحثية بمركز فيينا للعلوم الحيوية (VBC Summer School) 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'vbc-summer-school-2027',
  'المدرسة الصيفية البحثية بمركز فيينا للعلوم الحيوية (VBC Summer School) 2027',
  true,
  'تدريب بحثي صيفي بمختبرات فيينا للعلوم الحيوية لطلاب البكالوريوس والماجستير: راتب 1,400 يورو وسكن مجاني وتعويض السفر. فيه مسار خاص لطلاب الشرق الأوسط وشمال أفريقيا.',
  'برنامج Vienna BioCenter Summer School 2027 بالنمسا، بمسارين: Open Program (لكل الدول) وTalents for Future (لطلاب جامعات بدول محددة منها الشرق الأوسط وشمال أفريقيا، وما بيطلب خبرة مختبر).

مين بقدر يقدّم؟
- طلاب مكملين سنتين جامعة على الأقل ولسا مسجلين وقت البرنامج (الأنسب سنة 3 أو 4 بكالوريوس أو أول سنة ماجستير).
- المسار المفتوح: تخصص علوم حياتية أو قريب منه، وخبرة مختبر أو بحث 3 شهور على الأقل.

شو بتغطي؟
- راتب 1,400 يورو صافي للبرنامج (تسع أسابيع).
- سكن مجاني بسكن طلابي، وتعويض تكاليف السفر من وإلى فيينا، وبطاقة مواصلات مجانية.
- المسار المفتوح: 1 يوليو – 31 أغسطس 2027. مسار Talents for Future: 1 يونيو – 31 أغسطس 2027.

كيف تقدّم؟
- عبّي النموذج الإلكتروني وارفع ملف الـ PDF (الجزء الثاني)، والطلب بدونه بيعتبر ناقص.

آخر موعد: 11 يناير 2027 (11 بالليل بتوقيت وسط أوروبا). القرارات 1 مارس 2027.',
  'زمالات',
  'مركز فيينا للعلوم الحيوية VBC',
  'النمسا',
  'FULLY_FUNDED',
  '2027-01-11',
  '11 يناير 2027',
  false, false, true,
  'https://training.vbc.ac.at/how-to-apply/',
  'https://training.vbc.ac.at/how-to-apply/',
  'Vienna BioCenter', 'https://training.vbc.ac.at/how-to-apply/',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'vbc-summer-school-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'vbc-summer-school-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'vbc-summer-school-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== زمالات CRASSH للباحثين من دول الجنوب العالمي بجامعة كامبريدج 2028 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'crassh-global-south-fellowships-2028',
  'زمالات CRASSH للباحثين من دول الجنوب العالمي بجامعة كامبريدج 2028',
  true,
  'جامعة كامبريدج بتستضيف باحثين بالعلوم الإنسانية والاجتماعية من الدول النامية (ومنها دول عربية كثيرة) لتسع أسابيع: طيران وسكن بكلية ولفسون وبدل 175 جنيه بالأسبوع.',
  'زمالات CRASSH Visiting Fellowships for Scholars from the Global South من مركز البحث بالفنون والعلوم الإنسانية والاجتماعية (CRASSH) بجامعة كامبريدج (University of Cambridge)، لفصل Lent 2028. موضوع 2028: "Musical Bodies and Ecologies" بالشراكة مع كلية الموسيقى.

مين بقدر يقدّم؟
- باحثين من الدول المدرجة على قائمة OECD للمساعدات التنموية (ODA)، ومنها مصر والأردن ولبنان والمغرب وتونس والجزائر والعراق وفلسطين واليمن وغيرها.
- معك دكتوراه من خمس سنين على الأقل، وبتشتغل (50% على الأقل) بجامعة أو مركز بحث ببلد مؤهل، بمجال الآداب أو العلوم الإنسانية أو الاجتماعية.

شو بتغطي؟
- تذكرة طيران اقتصادية ذهاب وعودة وتكاليف الفيزا.
- سكن مفرد بكلية Wolfson مع إعفاء من رسوم العضوية.
- بدل معيشة 175 جنيه بالأسبوع، ومكتب ومكتبات الجامعة.
- إقامة تسع أسابيع على الأقل بكامبريدج (منتصف يناير – منتصف مارس 2028)، بعدها زمالة رقمية لتسع شهور.

آخر موعد: 22 يناير 2027 (12 الظهر UTC). النتائج قبل آخر مارس 2027.',
  'زمالات',
  'جامعة كامبريدج (CRASSH)',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-01-22',
  '22 يناير 2027',
  false, false, true,
  'https://www.crassh.cam.ac.uk/research/fellowships/global-south-fellowships/',
  'https://www.crassh.cam.ac.uk/research/fellowships/global-south-fellowships/',
  'University of Cambridge', 'https://www.crassh.cam.ac.uk/research/fellowships/global-south-fellowships/',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'crassh-global-south-fellowships-2028');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بحث وما بعد الدكتوراه' as lvl) d
where o.slug = 'crassh-global-south-fellowships-2028'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat union all select 'الأردن' union all select 'لبنان' union all select 'سوريا' union all select 'العراق' union all select 'فلسطين' union all select 'اليمن' union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'crassh-global-south-fellowships-2028'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== برنامج الدكتوراه الدولي بعلم الأحياء الدقيقة بمعهد ماكس بلانك في ماربورغ (IMPRS-µLife) 2027 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'imprs-microbial-life-marburg-2027',
  'برنامج الدكتوراه الدولي بعلم الأحياء الدقيقة بمعهد ماكس بلانك في ماربورغ (IMPRS-µLife) 2027',
  true,
  'مدرسة ماكس بلانك الدولية لمبادئ الحياة الميكروبية بماربورغ بتقبل طلاب دكتوراه من كل العالم بعقد عمل لثلاث سنين (حوالي 3,000 يورو إجمالي بالشهر)، للبدء أكتوبر 2027.',
  'برنامج International Max Planck Research School for Principles of Microbial Life (IMPRS-µLife) بمعهد ماكس بلانك لعلم الأحياء الدقيقة الأرضية وجامعة ماربورغ بألمانيا.

مين بقدر يقدّم؟
- باحثين شباب من كل العالم بخلفية بالأحياء أو الكيمياء الحيوية أو الكيمياء أو الفيزياء أو المعلوماتية الحيوية.

شو بتغطي؟
- عقد عمل لثلاث سنين حسب نظام TVöD: 65% من الدرجة 13 (حوالي 3,000 يورو إجمالي بالشهر) مع مكافأة سنوية.
- تأمين صحي حكومي ألماني، وما في رسوم دراسة.

كيف تقدّم؟
- قدّم على بوابة البرنامج بموقع المدرسة (الدعوة مفتوحة من 1 ديسمبر 2026).

آخر موعد: 31 يناير 2027، للبدء أكتوبر 2027.',
  'منح دراسية',
  'معهد ماكس بلانك لعلم الأحياء الدقيقة الأرضية',
  'ألمانيا',
  'FULLY_FUNDED',
  '2027-01-31',
  '31 يناير 2027',
  false, false, true,
  'https://imprs-marburg.mpg.de/',
  'https://imprs-marburg.mpg.de/',
  'IMPRS-µLife Marburg', 'https://imprs-marburg.mpg.de/',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'imprs-microbial-life-marburg-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'imprs-microbial-life-marburg-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'imprs-microbial-life-marburg-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== زمالات سور الصين العظيم من اليونسكو والصين 2027-2028 =====
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'unesco-china-great-wall-fellowships-2027',
  'زمالات سور الصين العظيم من اليونسكو والصين 2027-2028',
  true,
  'زمالات من اليونسكو والحكومة الصينية للدراسة أو البحث بالصين لمواطني 135 دولة نامية منها 13 دولة عربية: رسوم وسكن وراتب شهري وتذكرة طيران.',
  'برنامج UNESCO/The People''s Republic of China – The Great Wall Co-Sponsored Fellowships Programme لسنة 2027-2028.

مين بقدر يقدّم؟
- مواطني الدول المدعوة، ومن الدول العربية: الجزائر ومصر والعراق والأردن ولبنان وليبيا وموريتانيا والمغرب وفلسطين والسودان وسوريا وتونس واليمن.
- حدود العمر (بتاريخ 1 سبتمبر 2027): ماجستير أقل من 35، دكتوراه أقل من 40، باحث زائر عام أقل من 45، باحث زائر أول أقل من 50.
- عدد الزمالات الجديدة محدود (16 للدول النامية).

شو بتغطي؟
- من الصين: إعفاء من الرسوم، وراتب شهري 3,000 يوان (ماجستير/باحث عام) أو 3,500 يوان (دكتوراه/باحث أول)، وسكن أو بدل سكن، وتأمين صحي جزئي.
- من اليونسكو: تذكرة طيران ذهاب وعودة، و80 دولار بالشهر، وبدل أمتعة بالنهاية.

كيف تقدّم؟
- الترشيح عن طريق اللجنة الوطنية لليونسكو ببلدك، مش مباشرة.

آخر موعد: تسليم الطلب للجنة الوطنية لليونسكو ببلدك قبل 28 يناير 2027 (واللجان بترشّح لليونسكو لحد 15 فبراير 2027).',
  'زمالات',
  'اليونسكو والحكومة الصينية',
  'الصين',
  'FULLY_FUNDED',
  '2027-01-28',
  '28 يناير 2027 (للجنة الوطنية لليونسكو)',
  false, false, true,
  'https://www.unesco.org/en/fellowships/greatwall',
  'https://www.unesco.org/en/fellowships/greatwall',
  'UNESCO', 'https://www.unesco.org/en/fellowships/greatwall',
  '2026-12-27 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'unesco-china-great-wall-fellowships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه' union all select 'بحث وما بعد الدكتوراه') d
where o.slug = 'unesco-china-great-wall-fellowships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الجزائر' as nat union all select 'مصر' union all select 'العراق' union all select 'الأردن' union all select 'لبنان' union all select 'ليبيا' union all select 'موريتانيا' union all select 'المغرب' union all select 'فلسطين' union all select 'السودان' union all select 'سوريا' union all select 'تونس' union all select 'اليمن') n
where o.slug = 'unesco-china-great-wall-fellowships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ===== Daily batch 2026-12-28 (20) =====

-- amgen-scholars-asia-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'amgen-scholars-asia-2027',
  'برنامج Amgen Scholars Asia للبحث الصيفي 2027 (طوكيو، كيوتو، سنغافورة، تسينغهوا، حيدر أباد)',
  true,
  'برنامج بحث صيفي ممول لطلاب البكالوريوس بجامعات آسيا ومنها جامعات الدول العربية بغرب آسيا: تذكرة طيران وسكن ومصروف شهري.',
  'برنامج Amgen Scholars Asia بيستضيف طلاب بكالوريوس بالعلوم الحياتية والطبية والكيمياء لمدة حوالي 8 أسابيع بمختبرات خمس جامعات: جامعة طوكيو وجامعة كيوتو (اليابان)، الجامعة الوطنية بسنغافورة، جامعة تسينغهوا (الصين)، وIIIT حيدر أباد (الهند).

مين بقدر يقدّم؟
- طالب بكالوريوس بجامعة بدولة آسيوية حسب تصنيف الأمم المتحدة، ومن الدول العربية: الأردن، فلسطين، لبنان، سوريا، العراق، السعودية، الإمارات، قطر، الكويت، البحرين، عُمان، اليمن (الشرط مكان الجامعة اللي بتدرس فيها).
- مخلص سنة دراسية وحدة على الأقل، وما بتتخرج قبل البرنامج، وراجع تكمل البكالوريوس بعده.
- معدل قوي، إنجليزي كويس (مثلًا TOEFL iBT 72 أو IELTS 5.5 بطوكيو)، واهتمام بالدكتوراه.

شو بتغطي؟ (مثال جامعة طوكيو)
- تذكرة طيران ذهاب وعودة.
- سكن خلال البرنامج.
- مصروف 280,000 ين ياباني (كيوتو: 180,000 ين مع السفر والسكن).
- تكاليف ملتقى Amgen Scholars Asia بكيوتو (3-5 أغسطس 2027).
- التأمين الصحي على حسابك.

الأوراق المطلوبة
- طلب أونلاين على موقع الجامعة المضيفة، ورسالتين توصية بنفس الموعد.

آخر موعد: 1 فبراير 2027 لكل الجامعات الخمس. البرنامج تقريبًا من أول يونيو لـ 5 أغسطس 2027.',
  'منح دراسية',
  'Amgen Foundation والجامعات المضيفة',
  'اليابان / سنغافورة / الصين / الهند',
  'FULLY_FUNDED',
  '2027-02-01',
  '1 فبراير 2027',
  false, false, true,
  'https://amgenscholars.com/asia-program/',
  'https://www.u-tokyo.ac.jp/en/prospective-students/amgen_program.html',
  'Amgen Scholars', 'https://amgenscholars.com/asia-program/',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'amgen-scholars-asia-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'amgen-scholars-asia-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'البحرين' as nat union all select 'العراق' union all select 'الأردن' union all select 'الكويت' union all select 'لبنان' union all select 'عُمان' union all select 'قطر' union all select 'السعودية' union all select 'فلسطين' union all select 'سوريا' union all select 'الإمارات' union all select 'اليمن') n
where o.slug = 'amgen-scholars-asia-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- soas-felix-non-indian-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'soas-felix-non-indian-2027',
  'منحة Felix لغير الهنود بجامعة SOAS لندن 2027 (ماجستير أو دكتوراه)',
  true,
  'منحة كاملة وحدة بجامعة SOAS لمواطني الدول النامية، وبالأولوية لسوريا والعراق وفلسطين: رسوم كاملة وراتب معيشة وتذكرة طيران.',
  'منحة Felix (Non-Indian) بجامعة SOAS بلندن لسنة الدخول سبتمبر 2027.

مين بقدر يقدّم؟
- مواطن دولة نامية وعايش فيها حاليًا (مش ساكن أو بدرس برّا بلده).
- المنحة موجهة بالأساس لمواطني سوريا والعراق وفلسطين (الضفة وغزة) وأفغانستان وإيران المقيمين ببلدهم.
- للماجستير: لازم بكالوريوس بدرجة أولى (First class أو ما يعادلها). للدكتوراه: ماجستير بدرجة أولى.
- دراسة بدوام كامل بس.

شو بتغطي؟
- الرسوم الدراسية كاملة.
- راتب معيشة.
- تذكرة طيران ذهاب وعودة.
- عدد المنح: وحدة بس، فالمنافسة قوية.

كيف تقدّم؟
- قدّم طلب قبول كامل للبرنامج بـ SOAS قبل الموعد.
- قدّم طلب المنحة من بوابة SOAS (بتوصلك بيانات الدخول بعد ما تقدّم للبرنامج).
- لازم يكون معك قبول مشروط بالموعد، وقبول نهائي قبل اجتماع اللجنة. المقابلات أونلاين بأبريل ومايو 2027.

آخر موعد: 26 فبراير 2027، الساعة 11:59 الصبح بتوقيت بريطانيا.',
  'منح دراسية',
  'SOAS University of London',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-02-26',
  '26 فبراير 2027',
  false, false, true,
  'https://www.soas.ac.uk/study/student-life/finance/scholarships/felix-non-indian-scholarship',
  'https://www.soas.ac.uk/study/student-life/finance/scholarships/felix-non-indian-scholarship',
  'SOAS', 'https://www.soas.ac.uk/study/student-life/finance/scholarships/felix-non-indian-scholarship',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'soas-felix-non-indian-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'soas-felix-non-indian-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat union all select 'فلسطين' union all select 'سوريا' union all select 'لبنان' union all select 'العراق' union all select 'مصر' union all select 'اليمن' union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'soas-felix-non-indian-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- birmingham-haywood-history-of-art-phd-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'birmingham-haywood-history-of-art-phd-2027',
  'زمالة Haywood للدكتوراه بتاريخ الفن بجامعة برمنغهام 2027',
  true,
  'منحة دكتوراه بتاريخ الفن بجامعة برمنغهام مفتوحة لكل الجنسيات: خصم بقيمة الرسوم المحلية ومنحة معيشة صغيرة.',
  'زمالة Haywood Doctoral Scholarship لطلاب الدكتوراه بتاريخ الفن (History of Art) بجامعة برمنغهام، للبدء بسبتمبر 2027.

مين بقدر يقدّم؟
- أي جنسية، طلاب محليين أو دوليين.
- دكتوراه بحثية بتاريخ الفن بحرم Edgbaston.

شو بتغطي؟
- خصم من الرسوم يساوي رسوم الطالب المحلي (Home)، والطالب الدولي بيدفع الفرق.
- منحة معيشة صغيرة.
- مخطط إنها تستمر 3 سنين مع مراجعة سنوية.
- يعني المنحة جزئية للطالب الدولي.

كيف تقدّم؟
- قدّم طلب دكتوراه عادي من بوابة الجامعة.
- اذكر بالـ Personal Statement إنك بدك تنافس على زمالة Haywood، واحكي كيف رح تشارك بالحياة البحثية للقسم.

آخر موعد: 24 فبراير 2027.',
  'منح دراسية',
  'University of Birmingham',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-02-24',
  '24 فبراير 2027',
  false, false, true,
  'https://www.birmingham.ac.uk/study/scholarships-funding/haywood-doctoral-scholarship',
  'https://www.birmingham.ac.uk/study/scholarships-funding/haywood-doctoral-scholarship',
  'University of Birmingham', 'https://www.birmingham.ac.uk/study/scholarships-funding/haywood-doctoral-scholarship',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'birmingham-haywood-history-of-art-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'birmingham-haywood-history-of-art-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'birmingham-haywood-history-of-art-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- unesco-equatorial-guinea-women-scientists-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'unesco-equatorial-guinea-women-scientists-2027',
  'زمالة اليونسكو وغينيا الاستوائية للعالمات الشابات بأفريقيا 2027',
  true,
  'منحة بحثية بقيمة 25,000 دولار لعالمة أفريقية تحت 45 سنة بتحمل دكتوراه بعلوم الحياة، ومفتوحة للدول العربية الأفريقية.',
  'برنامج UNESCO-Equatorial Guinea Fellowship Programme for Young Women Scientists in Africa، دعوة 2027.

مين بقدر تقدّم؟
- باحثة بتحمل جنسية دولة أفريقية، ومن الدول العربية: مصر وليبيا وتونس والجزائر والمغرب وموريتانيا والسودان والصومال وجيبوتي وجزر القمر.
- بتشتغل بمختبر معترف فيه بأفريقيا.
- عمرها أقل من 45 سنة وقت التقديم.
- معها دكتوراه بعلوم الحياة (Life Sciences) وبتشتغل ببحث بيخدم التنمية المستدامة.

شو بتغطي؟
- منحة بحثية 25,000 دولار لمشروع مدته سنة (23,000 ببداية المشروع و2,000 بعد التقرير النهائي).
- منحتين بالسنة بس.

الأوراق المطلوبة
- مقترح مشروع بحثي لسنة، وخطة عمل وجدول زمني، وميزانية مفصلة.
- ملخص الأبحاث السابقة وأهم المنشورات، وسيرة ذاتية مفصلة، ورسالتين توصية.
- الطلب بالإنجليزي أو الفرنسي من نموذج التقديم على صفحة اليونسكو، والترشيح الرسمي بيكون عن طريق حكومة بلدك واللجنة الوطنية لليونسكو.

آخر موعد: 15 مارس 2027.',
  'زمالات',
  'اليونسكو وحكومة غينيا الاستوائية',
  'أفريقيا (بلد الباحثة)',
  'FULLY_FUNDED',
  '2027-03-15',
  '15 مارس 2027',
  false, false, true,
  'https://www.unesco.org/en/articles/2027-call-applications-unesco-equatorial-guinea-fellowship-programme-young-women-scientists-africa',
  'https://www.unesco.org/en/articles/2027-call-applications-unesco-equatorial-guinea-fellowship-programme-young-women-scientists-africa',
  'UNESCO', 'https://www.unesco.org/en/articles/2027-call-applications-unesco-equatorial-guinea-fellowship-programme-young-women-scientists-africa',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'unesco-equatorial-guinea-women-scientists-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بحث وما بعد الدكتوراه' as lvl) d
where o.slug = 'unesco-equatorial-guinea-women-scientists-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'unesco-equatorial-guinea-women-scientists-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- bi-msc-international-scholarship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bi-msc-international-scholarship-2027',
  'منحة الماجستير الدولية بكلية BI النرويجية للأعمال 2027',
  true,
  'إعفاء من الرسوم الدراسية لسنة أو سنتين لطلاب الماجستير الدوليين بكلية BI بالنرويج.',
  'منحة Master of Science International Scholarship من BI Norwegian Business School لطلاب السنة الأولى بالماجستير.

مين بقدر يقدّم؟
- طالب دولي مش مقيم بالنرويج (اللي درس البكالوريوس بالنرويج بينحسب محلي ومش مؤهل).
- معدل 4.0 على الأقل بمقياس ECTS (يعني تقريبًا B أو أعلى).
- أول درجة ماجستير، وبدوام كامل (مش لبرنامج BI-Luiss).

شو بتغطي؟
- الرسوم الدراسية كاملة لسنتين بشرط التقدم الأكاديمي، وبعض الفائزين بياخدوها لسنة وحدة.
- ما بتغطي المعيشة، فهي منحة جزئية.

الأوراق المطلوبة
- طلب قبول كامل من البوابة الإلكترونية.
- سيرة ذاتية ورسالة منحة صفحة وحدة بملف PDF واحد بقسم Scholarship.
- لازم تقبل عرض القبول عشان ينظروا بطلب المنحة. القرارات بآخر أبريل.

آخر موعد: 1 مارس 2027.',
  'منح دراسية',
  'BI Norwegian Business School',
  'النرويج',
  'PARTIALLY_FUNDED',
  '2027-03-01',
  '1 مارس 2027',
  false, false, true,
  'https://www.bi.no/en/programmes-and-individual-courses/scholarships/master-of-science-international-scholarship/',
  'https://www.bi.no/en/programmes-and-individual-courses/scholarships/master-of-science-international-scholarship/',
  'BI Norwegian Business School', 'https://www.bi.no/en/programmes-and-individual-courses/scholarships/master-of-science-international-scholarship/',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bi-msc-international-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'bi-msc-international-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'bi-msc-international-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- bi-presidential-scholarship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bi-presidential-scholarship-2027',
  'منحة BI الرئاسية للماجستير بالنرويج 2027',
  true,
  'منحة للمتفوقين جدًا بكلية BI النرويجية: رسوم كاملة لسنتين وراتب معيشة 50,000 كرونة نرويجية بالفصل للطلاب الدوليين.',
  'منحة BI Presidential Scholarship لأوائل المتقدمين لبرامج الماجستير بكلية BI النرويجية للأعمال.

مين بقدر يقدّم؟
- طلاب نرويجيين ودوليين (اللي درس البكالوريوس بالنرويج بينحسب مقيم).
- معدل بأعلى درجة: A بمقياس ECTS أو ما يعادله.
- أول ماجستير بدوام كامل (مش لبرنامج BI-Luiss).

شو بتغطي؟
- الرسوم الدراسية كاملة كل فصل لحد سنتين بشرط التقدم الأكاديمي.
- للطلاب الدوليين: راتب معيشة 50,000 كرونة نرويجية بكل فصل.

الأوراق المطلوبة
- رسالة منحة صفحة وحدة وسيرة ذاتية بملف PDF واحد بقسم Scholarship بطلب القبول.
- القرارات بآخر أبريل.

آخر موعد: 1 مارس 2027.',
  'منح دراسية',
  'BI Norwegian Business School',
  'النرويج',
  'FULLY_FUNDED',
  '2027-03-01',
  '1 مارس 2027',
  false, false, true,
  'https://www.bi.no/en/programmes-and-individual-courses/scholarships/bi-presidential-scholarships',
  'https://www.bi.no/en/programmes-and-individual-courses/scholarships/bi-presidential-scholarships',
  'BI Norwegian Business School', 'https://www.bi.no/en/programmes-and-individual-courses/scholarships/bi-presidential-scholarships',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bi-presidential-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'bi-presidential-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'bi-presidential-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- bi-future-african-leader-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'bi-future-african-leader-2027',
  'منحة قادة أفريقيا المستقبليين بكلية BI النرويجية 2027',
  true,
  'منحة ماجستير للأفارقة بكلية BI بالنرويج: رسوم كاملة لسنتين وراتب معيشة 50,000 كرونة بالفصل، ومفتوحة للدول العربية الأفريقية.',
  'منحة Future African Leader Scholarship من BI Norwegian Business School لبرامج الماجستير بأوسلو وبيرغن وتروندهايم.

مين بقدر يقدّم؟
- مواطن دولة أفريقية، ومن الدول العربية: مصر وليبيا وتونس والجزائر والمغرب وموريتانيا والسودان والصومال وجيبوتي وجزر القمر.
- مش مقيم بالنرويج.
- معدل 4.0 على الأقل بمقياس ECTS، ونتيجة GMAT أو GRE قوية.
- أول ماجستير بدوام كامل.
- أفضلية لطلاب أو خريجي جامعات أفريقية أعضاء بشبكة GBSN أو اللي حضروا فعاليات GMAC أو SEED بأفريقيا.

شو بتغطي؟
- الرسوم الدراسية كاملة لسنتين.
- راتب معيشة 50,000 كرونة نرويجية بكل فصل، بشرط التقدم الأكاديمي.

الأوراق المطلوبة
- سيرة ذاتية ورسالة منحة صفحة وحدة بقسم Scholarship بطلب القبول، مع تفاصيل أي فعالية GBSN أو GMAC أو SEED حضرتها.

آخر موعد: 1 مارس 2027.',
  'منح دراسية',
  'BI Norwegian Business School',
  'النرويج',
  'FULLY_FUNDED',
  '2027-03-01',
  '1 مارس 2027',
  false, false, true,
  'https://www.bi.no/en/programmes-and-individual-courses/scholarships/future-african-leader-scholarship/',
  'https://www.bi.no/en/programmes-and-individual-courses/scholarships/future-african-leader-scholarship/',
  'BI Norwegian Business School', 'https://www.bi.no/en/programmes-and-individual-courses/scholarships/future-african-leader-scholarship/',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'bi-future-african-leader-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'bi-future-african-leader-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'bi-future-african-leader-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- dalhousie-masters-research-scholarship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'dalhousie-masters-research-scholarship-2027',
  'منحة الماجستير البحثي بجامعة دالهاوزي الكندية 2027',
  true,
  'منحة 20,000 دولار كندي لسنة لطلاب الماجستير البحثي (بالرسالة) بجامعة دالهاوزي، مفتوحة للطلاب الدوليين.',
  'منحة Master''s Research Scholarship من كلية الدراسات العليا بجامعة دالهاوزي (هاليفاكس، كندا).

مين بقدر يقدّم؟
- طلاب كنديين أو دوليين.
- داخلين أو مسجلين ببرنامج ماجستير بحثي بالرسالة (thesis-based) بدوام كامل.
- إذا مسجل أصلًا، ما تكون خلصت أكثر من 3 فصول لبداية المنحة.

شو بتغطي؟
- 20,000 دولار كندي لسنة وحدة، بتنصرف على 3 فصول.
- منحة جزئية، ما بتغطي الرسوم الدولية كاملة.

كيف بيختاروا؟
- تقييم على الجدارة: التفوق الأكاديمي 50%، القدرة البحثية 30%، الصفات الشخصية 20%.
- قدّم من منصة FGS للمنح تحت فئة Major Scholarship Application for Non-Tri-Agency Applicants. طلب واحد بس لكل شخص.

آخر موعد: الجولة الثانية بتفتح 5 يناير 2027 وبتسكّر 28 فبراير 2027 (منتصف الليل بتوقيت الأطلسي).',
  'منح دراسية',
  'Dalhousie University',
  'كندا',
  'PARTIALLY_FUNDED',
  '2027-02-28',
  '28 فبراير 2027',
  false, false, true,
  'https://www.dal.ca/faculty/gradstudies/finance-your-studies/scholarships-bursaries/masters-research-scholarship.html',
  'https://www.dal.ca/faculty/gradstudies/finance-your-studies/scholarships-bursaries/masters-research-scholarship.html',
  'Dalhousie University', 'https://www.dal.ca/faculty/gradstudies/finance-your-studies/scholarships-bursaries/masters-research-scholarship.html',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'dalhousie-masters-research-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'dalhousie-masters-research-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'dalhousie-masters-research-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- imperial-aeronautics-msc-scholarship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'imperial-aeronautics-msc-scholarship-2027',
  'منحة قسم هندسة الطيران لماجستير إمبريال كوليدج 2027-2028',
  true,
  'منحتين بتغطي الرسوم كاملة (محلية أو دولية) لماجستير الطرق الحسابية المتقدمة بالطيران أو المواد المركبة بإمبريال.',
  'Department of Aeronautics MSc Scholarship بإمبريال كوليدج لندن لسنة 2027-2028.

مين بقدر يقدّم؟
- طلاب جدد محليين أو دوليين، دوام كامل أو جزئي.
- البرامج المؤهلة: MSc Advanced Computational Methods for Aeronautics, Flow Management and Fluid-Structure Interaction، وMSc Composites.

شو بتغطي؟
- الرسوم الدراسية كاملة بالسعر المحلي أو الدولي حسب وضعك.
- ما بتغطي المعيشة.
- عدد المنح: 2.

كيف تقدّم؟
- ما في طلب منحة منفصل: قدّم طلب كامل لأحد البرامج المؤهلة قبل الموعد وبتنحسب تلقائيًا.

آخر موعد: 1 مارس 2027.',
  'منح دراسية',
  'Imperial College London',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-03-01',
  '1 مارس 2027',
  false, false, true,
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/department-of-aeronautics-msc-scholarship-20272028.php',
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/department-of-aeronautics-msc-scholarship-20272028.php',
  'Imperial College London', 'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/department-of-aeronautics-msc-scholarship-20272028.php',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'imperial-aeronautics-msc-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'imperial-aeronautics-msc-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'imperial-aeronautics-msc-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- imperial-bioengineering-msc-bursary-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'imperial-bioengineering-msc-bursary-2027',
  'منحة قسم الهندسة الحيوية لماجستير إمبريال كوليدج 2027-2028',
  true,
  '10 منح نقدية بقيمة 6,200 جنيه إسترليني لطلاب ماجستير الهندسة الحيوية الجدد بإمبريال، لكل الجنسيات.',
  'MSc Department Scholarship - Bioengineering بإمبريال كوليدج لندن لسنة 2027-2028.

مين بقدر يقدّم؟
- طلاب جدد من أي بلد، محليين أو دوليين.
- البرامج: MSc Biomedical Engineering، MSc Engineering for Biomedicine، MSc Human and Biological Robotics، MSc Medical Device Design and Entrepreneurship.

شو بتغطي؟
- مبلغ نقدي لمرة وحدة 6,200 جنيه إسترليني (مش خصم من الرسوم).
- عدد المنح: 10. منحة جزئية.

كيف تقدّم؟
- ما في طلب منفصل: كل الطلبات اللي بتوصل قبل الموعد بتنحسب تلقائيًا، واللجنة بتختار حسب التفوق الأكاديمي.

آخر موعد: 10 مارس 2027.',
  'منح دراسية',
  'Imperial College London',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-03-10',
  '10 مارس 2027',
  false, false, true,
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/msc-department-scholarship---bioengineering-20272028.php',
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/msc-department-scholarship---bioengineering-20272028.php',
  'Imperial College London', 'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/msc-department-scholarship---bioengineering-20272028.php',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'imperial-bioengineering-msc-bursary-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'imperial-bioengineering-msc-bursary-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'imperial-bioengineering-msc-bursary-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- imperial-alex-fortescue-phd-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'imperial-alex-fortescue-phd-2027',
  'منحة Alex Fortescue للدكتوراه بالهندسة الكهربائية بإمبريال كوليدج 2027',
  true,
  'منحة دكتوراه كاملة بإمبريال لأي جنسية بمواضيع الذكاء البشري والاصطناعي: رسوم كاملة وراتب لندن لمدة 3.5 سنين.',
  'Alex Fortescue PhD Scholarship بقسم الهندسة الكهربائية والإلكترونية بإمبريال كوليدج لندن، للبدء 2027-2028.

مين بقدر يقدّم؟
- أي جنسية، برسوم محلية أو دولية.
- طلاب جدد بس.
- المشروع لازم يكون بموضوع Human and Artificial Intelligence.

شو بتغطي؟
- الرسوم الدراسية كاملة (محلية أو دولية).
- راتب بمعدل UKRI للندن لمدة 3.5 سنين.
- منحة وحدة بس.

كيف تقدّم؟
- قدّم طلب دكتوراه لقسم الهندسة الكهربائية والإلكترونية قبل الموعد.
- إذا أخذت عرض، المشرف هو اللي بيرشحك للمنحة، فاحكي معه عنها بالمقابلة.

آخر موعد: 1 مارس 2027.',
  'منح دراسية',
  'Imperial College London',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-03-01',
  '1 مارس 2027',
  false, false, true,
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/alex-fortescue-phd-scholarship-20272028.php',
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/alex-fortescue-phd-scholarship-20272028.php',
  'Imperial College London', 'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/alex-fortescue-phd-scholarship-20272028.php',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'imperial-alex-fortescue-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'imperial-alex-fortescue-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'imperial-alex-fortescue-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- imperial-jean-alero-thomas-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'imperial-jean-alero-thomas-2027',
  'منحة Dr Jean Alero Thomas لماجستير الطب المخبري بإمبريال كوليدج 2027',
  true,
  'منحة جزئية أو كاملة بقيمة الرسوم المحلية لبرامج MSc وMRes المخبرية بكلية الطب بإمبريال، لكل الجنسيات.',
  'Dr Jean Alero Thomas Scholarship بكلية الطب بإمبريال كوليدج لندن، للبدء أكتوبر 2027.

مين بقدر يقدّم؟
- أي جنسية، برسوم محلية أو دولية، دوام كامل أو جزئي.
- طلاب جدد ببرامج MSc أو MRes المخبرية المؤهلة بكلية الطب.

شو بتغطي؟
- تمويل جزئي أو كامل للرسوم بحد أقصى سعر الطالب المحلي (Home)، والطالب الدولي بيدفع الفرق.

كيف تقدّم؟
- قدّم على برنامج مؤهل (ما لازم يكون معك عرض قبول قبل طلب المنحة).
- عبّي نموذج المنحة الإلكتروني على صفحة منح كلية الطب.

آخر موعد: 23 أبريل 2027.',
  'منح دراسية',
  'Imperial College London',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-23',
  '23 أبريل 2027',
  false, false, true,
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/dr-jean-alero-thomas-scholarship-20272028.php',
  'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/dr-jean-alero-thomas-scholarship-20272028.php',
  'Imperial College London', 'https://www.imperial.ac.uk/study/fees-and-funding/scholarships-search/dr-jean-alero-thomas-scholarship-20272028.php',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'imperial-jean-alero-thomas-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'imperial-jean-alero-thomas-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'imperial-jean-alero-thomas-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- royal-society-newton-international-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'royal-society-newton-international-2027',
  'زمالات نيوتن الدولية من الجمعية الملكية البريطانية 2027',
  true,
  'زمالة ما بعد الدكتوراه لسنتين ببريطانيا لباحثين من خارجها بالعلوم الطبيعية، بقيمة لحد 280,000 جنيه إسترليني.',
  'Royal Society Newton International Fellowships، جولة 2027.

مين بقدر يقدّم؟
- باحث مقيم خارج بريطانيا ومش حامل الجنسية البريطانية.
- معه دكتوراه (أو ناقش الرسالة) قبل موعد الإغلاق، وخبرته بعد الدكتوراه مش أكثر من 5 سنين.
- بحثه بالعلوم الطبيعية (للعلوم الإنسانية والاجتماعية في برنامج منفصل من الأكاديمية البريطانية).
- إنجليزي قوي، ولازم يكون معك مضيف بجامعة أو مركز بحثي ببريطانيا.

شو بتغطي؟
- لحد 280,000 جنيه إسترليني على سنتين: راتب، ومصاريف بحث، وتكاليف الانتقال والفيزا إلك ولعيلتك.

آخر موعد: التقديم بيفتح 13 يناير 2027 وبيسكّر 10 مارس 2027. النتائج قبل 31 أغسطس 2027.',
  'زمالات',
  'The Royal Society',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-03-10',
  '10 مارس 2027 (التقديم من 13 يناير)',
  false, true, true,
  'https://royalsociety.org/grants/newton-international/',
  'https://royalsociety.org/grants/newton-international/',
  'The Royal Society', 'https://royalsociety.org/grants/newton-international/',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'royal-society-newton-international-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بحث وما بعد الدكتوراه' as lvl) d
where o.slug = 'royal-society-newton-international-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'royal-society-newton-international-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- twas-fapesp-postdoc-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'twas-fapesp-postdoc-2027',
  'زمالة TWAS-FAPESP لما بعد الدكتوراه بالبرازيل 2027',
  true,
  'زمالة ما بعد الدكتوراه لحد 12 شهر بجامعات ولاية ساو باولو لباحثين من الدول النامية، بالتعاون مع مشرف من قائمة FAPESP.',
  'برنامج TWAS-FAPESP Postdoctoral Fellowship Programme for Developing Countries.

مين بقدر يقدّم؟
- مواطن ومقيم دائم بدولة نامية من قائمة TWAS (وفيها أغلب الدول العربية).
- معه دكتوراه بالعلوم الطبيعية أو التطبيقية أو الاجتماعية خلال آخر 7 سنين. ما في حد عمر.
- ما معه إقامة بالبرازيل أو بدولة متقدمة، ومش موجود بالبرازيل حاليًا.
- معه قبول من مشرف بمؤسسة بولاية ساو باولو (USP وUNICAMP وUNESP وغيرها)، وإنجليزي كويس.

شو بتغطي؟
- زمالة بحثية من FAPESP لمدة لحد 12 شهر (التفاصيل المالية بوثيقة الدعوة الرسمية).

كيف تقدّم؟
- المشرفين سجلوا اهتمامهم لحد 1 نوفمبر 2026 وانتشرت قائمتهم 1 ديسمبر 2026، فاختار مشرف من القائمة وتواصل معه وخذ منه رسالة قبول.
- المشرف هو اللي بيقدّم المقترح الكامل على نظام SAGe، وانت لازم تكون مسجّل فيه (عن طريق ORCID).
- المطلوب: مشروع بحثي 4 صفحات، وخطة إدارة بيانات، وكشف علامات الدكتوراه، وشهادات مؤسسية.

آخر موعد: 1 أبريل 2027 للمقترح الكامل. النتائج بأغسطس 2027.',
  'زمالات',
  'TWAS وFAPESP',
  'البرازيل',
  'FULLY_FUNDED',
  '2027-04-01',
  '1 أبريل 2027',
  false, false, true,
  'https://twas.org/opportunity/twas-fapesp-postdoctoral-fellowship-programme-developing-countries',
  'https://twas.org/opportunity/twas-fapesp-postdoctoral-fellowship-programme-developing-countries',
  'TWAS', 'https://twas.org/opportunity/twas-fapesp-postdoctoral-fellowship-programme-developing-countries',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'twas-fapesp-postdoc-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بحث وما بعد الدكتوراه' as lvl) d
where o.slug = 'twas-fapesp-postdoc-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'twas-fapesp-postdoc-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- diw-berlin-graduate-center-phd-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'diw-berlin-graduate-center-phd-2027',
  'دكتوراه الاقتصاد الممولة بمعهد DIW برلين 2027',
  true,
  'دكتوراه اقتصاد ممولة لخمس سنين بمعهد DIW برلين بدون رسوم: منحة 1,650 يورو شهريًا بأول سنة ثم وظيفة بحثية.',
  'برنامج الدكتوراه بمركز الدراسات العليا بمعهد DIW Berlin (المعهد الألماني للبحوث الاقتصادية)، دفعة 2027.

مين بقدر يقدّم؟
- معه ماجستير أو دبلوم بالاقتصاد أو إدارة الأعمال، أو تخصص قريب (هندسة صناعية، رياضيات، إحصاء، علوم اجتماعية كمية) مع خلفية اقتصادية كافية.
- البكالوريوس لحاله ما بيكفي.
- إثبات إنجليزي (TOEFL أو IELTS) إلا إذا درست سنة على الأقل بالإنجليزي.

شو بتغطي؟
- بدون رسوم دراسية.
- أول سنة: منحة 1,650 يورو بالشهر.
- السنين 2 لـ 5: عادة وظيفة بحثية بالمعهد (TVöD EG 13، بنسبة 75%) بشرط الأداء.
- رسوم فصلية حوالي 380 يورو بالجامعة وبتشمل المواصلات.

كيف تقدّم؟
- من بوابة التقديم الإلكترونية بس (الإيميل مرفوض).

آخر موعد: 15 يناير 2027، الساعة 23:59 بتوقيت وسط أوروبا.',
  'منح دراسية',
  'DIW Berlin',
  'ألمانيا',
  'FULLY_FUNDED',
  '2027-01-15',
  '15 يناير 2027',
  false, false, true,
  'https://www.diw.de/en/diw_01.c.799242.en/application.html',
  'https://www.diw.de/en/diw_01.c.799242.en/application.html',
  'DIW Berlin', 'https://www.diw.de/en/diw_01.c.799242.en/application.html',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'diw-berlin-graduate-center-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'diw-berlin-graduate-center-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'diw-berlin-graduate-center-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- mannheim-gess-doctoral-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'mannheim-gess-doctoral-2027',
  'برامج الدكتوراه الممولة بكلية مانهايم للدراسات العليا GESS 2027',
  true,
  'دكتوراه ممولة بالكامل بجامعة مانهايم بالاقتصاد وإدارة الأعمال والعلوم الاجتماعية، والتمويل لخمس سنين بالاقتصاد.',
  'برامج الدكتوراه بكلية Graduate School of Economic and Social Sciences (GESS) بجامعة مانهايم، للبدء خريف 2027.

البرامج
- الاقتصاد (CDSE).
- إدارة الأعمال (CDSB): محاسبة، تمويل، نظم معلومات، إدارة، تسويق، عمليات، ضرائب.
- العلوم الاجتماعية (CDSS): سياسة، علم نفس، علم بيانات اجتماعي، علم اجتماع.

مين بقدر يقدّم؟
- معه ماجستير بالتخصص أو ما يعادله، وبيقبلوا تخصصات كمية قريبة (رياضيات، هندسة) إذا الخلفية كافية.
- برنامج الاقتصاد بيطلب GRE General.

شو بتغطي؟
- البرامج معلنة كممولة بالكامل. بالاقتصاد التمويل لخمس سنين: منحة بأول سنتين ثم وظيفة مساعد بحث، بشرط النجاح بمرحلة المواد.

كيف تقدّم؟
- من بوابة التقديم الإلكترونية لـ GESS (البريد العادي مرفوض).

آخر موعد: الجولة المبكرة 15 يناير 2027، والموعد النهائي 31 مارس 2027.',
  'منح دراسية',
  'University of Mannheim',
  'ألمانيا',
  'FULLY_FUNDED',
  '2027-03-31',
  '31 مارس 2027 (مبكر: 15 يناير)',
  false, false, true,
  'https://www.uni-mannheim.de/gess/apply/',
  'https://www.uni-mannheim.de/gess/apply/',
  'University of Mannheim', 'https://www.uni-mannheim.de/gess/apply/',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'mannheim-gess-doctoral-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'mannheim-gess-doctoral-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'mannheim-gess-doctoral-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- berlin-school-of-economics-phd-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'berlin-school-of-economics-phd-2027',
  'دكتوراه الاقتصاد الممولة بكلية برلين للاقتصاد BSE 2027',
  true,
  'دكتوراه اقتصاد أو إدارة أعمال ببرلين بدون رسوم: منحة 1,650 يورو شهريًا بمرحلة التأهيل ثم وظيفة بحثية.',
  'برنامج الدكتوراه بكلية Berlin School of Economics، للبدء أكتوبر 2027.

مين بقدر يقدّم؟
- ماجستير بالاقتصاد أو إدارة الأعمال بعلامات ممتازة، أو تخصص قريب (هندسة صناعية، إحصاء، علوم اجتماعية كمية) مع خلفية كافية.
- حملة البكالوريوس بيقدروا يقدّموا إذا قدّموا كمان على ماجستير بمسار سريع.
- إثبات إنجليزي (TOEFL أو IELTS مستحسن)، وGRE مستحسن مش إجباري. ما بتحتاج مشرف قبل التقديم.

شو بتغطي؟
- بدون رسوم دراسية.
- مرحلة التأهيل: منحة 1,650 يورو بالشهر، مع بدل عائلة إذا في.
- مرحلة الرسالة: عادة وظيفة بمؤسسة عضو بشرط الأداء.
- رسوم فصلية حوالي 300-350 يورو بتشمل المواصلات ببرلين.

كيف تقدّم؟
- من بوابة التقديم الإلكترونية بس. رسائل التوصية لحد 19 يناير 2027.

آخر موعد: 15 يناير 2027.',
  'منح دراسية',
  'Berlin School of Economics',
  'ألمانيا',
  'FULLY_FUNDED',
  '2027-01-15',
  '15 يناير 2027',
  false, false, true,
  'https://berlinschoolofeconomics.de/phd-programm/application',
  'https://berlinschoolofeconomics.de/phd-programm/application',
  'Berlin School of Economics', 'https://berlinschoolofeconomics.de/phd-programm/application',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'berlin-school-of-economics-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'berlin-school-of-economics-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'berlin-school-of-economics-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- geneva-academy-llm-mas-scholarships-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'geneva-academy-llm-mas-scholarships-2027',
  'منح أكاديمية جنيف لماجستير القانون الدولي الإنساني وحقوق الإنسان 2027-2028',
  true,
  'منح كاملة لماجستير LLM-MAS بأكاديمية جنيف لمواطني الدول النامية (ومنها أغلب الدول العربية): رسوم ومعيشة 10 شهور.',
  'منح Geneva Academy of International Humanitarian Law and Human Rights لبرامج LLM-MAS اللي بتبدأ سبتمبر 2027.

البرامج
- LLM-MAS in International Humanitarian Law and Human Rights.
- LLM-MAS in International Crimes, Justice and Human Rights.
- دوام كامل وحضوري بجنيف.

مين بقدر يقدّم؟
- مواطني الدول غير الغربية حسب قائمة الدول المستفيدة من المساعدات الإنمائية (OECD DAC)، ومن الدول العربية: الجزائر ومصر والعراق والأردن ولبنان وليبيا وموريتانيا والمغرب وفلسطين والصومال والسودان وسوريا وتونس واليمن وجيبوتي وجزر القمر.
- الاختيار حسب التفوق الأكاديمي والأنشطة والحاجة المادية.

شو بتغطي؟
- منح كاملة بس: الرسوم الدراسية ومصاريف المعيشة بجنيف لمدة 10 شهور. العدد محدود والمنافسة قوية.

الأوراق المطلوبة
- طلب القبول، ووثيقة طلب المنحة الإضافية المذكورة بدليل التقديم.

آخر موعد: 17 يناير 2027 لطلبات المنح (الطلبات العادية لحد 17 فبراير 2027 بس بدون منحة).',
  'منح دراسية',
  'Geneva Academy',
  'سويسرا',
  'FULLY_FUNDED',
  '2027-01-17',
  '17 يناير 2027 (للمنح)',
  false, false, true,
  'https://geneva-academy.ch/masters-of-advanced-studies/how-to-apply/',
  'https://geneva-academy.ch/masters-of-advanced-studies/how-to-apply/',
  'Geneva Academy', 'https://geneva-academy.ch/masters-of-advanced-studies/how-to-apply/',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'geneva-academy-llm-mas-scholarships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'geneva-academy-llm-mas-scholarships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الجزائر' as nat union all select 'مصر' union all select 'العراق' union all select 'الأردن' union all select 'لبنان' union all select 'ليبيا' union all select 'موريتانيا' union all select 'المغرب' union all select 'فلسطين' union all select 'الصومال' union all select 'السودان' union all select 'سوريا' union all select 'تونس' union all select 'اليمن' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'geneva-academy-llm-mas-scholarships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- udst-amiri-scholarship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'udst-amiri-scholarship-2027',
  'المنحة الأميرية لجامعة الدوحة للعلوم والتكنولوجيا 2027 (بكالوريوس)',
  true,
  'منحة بكالوريوس بقطر للطلاب الدوليين المتفوقين (90% وأكثر): إعفاء من الرسوم وراتب شهري وسكن وتأمين وتذكرة سنوية.',
  'المنحة الأميرية (Amiri Scholarship) بجامعة الدوحة للعلوم والتكنولوجيا UDST، لدفعة خريف 2027.

مين بقدر يقدّم؟
- خريجي المدارس الحكومية والخاصة والدولية من داخل قطر وخارجها، من كل الجنسيات.
- معدل الثانوية 90% أو أكثر (أو ما يعادله).
- 90% بالرياضيات وبالكيمياء أو الفيزياء (العلوم الصحية: مادتين من الأحياء والكيمياء والفيزياء)، مع شروط إضافية لبعض التخصصات.
- الكليات: الأعمال، الحوسبة وتكنولوجيا المعلومات، الهندسة والتكنولوجيا، العلوم الصحية.

شو بتغطي؟ (للطلاب الدوليين)
- إعفاء كامل من رسوم البكالوريوس ورسوم الكتب.
- راتب شهري.
- تأمين صحي، وسكن ومواصلات، ورسوم الفيزا.
- تذكرة سفر ذهاب وعودة سنويًا.

كيف تقدّم؟
- قدّم أولًا طلب قبول بالجامعة، وبعدين عبّي نموذج المنحة ببوابة المتقدمين.

آخر موعد: التقديم من 10 يناير 2027 لحد 31 مارس 2027.',
  'منح دراسية',
  'جامعة الدوحة للعلوم والتكنولوجيا (UDST)',
  'قطر',
  'FULLY_FUNDED',
  '2027-03-31',
  '31 مارس 2027 (التقديم من 10 يناير)',
  false, true, true,
  'https://udst.edu.qa/amirischolarship',
  'https://udst.edu.qa/amirischolarship',
  'UDST', 'https://udst.edu.qa/amirischolarship',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'udst-amiri-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'udst-amiri-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'udst-amiri-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- itm-dgd-predoctoral-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'itm-dgd-predoctoral-2027',
  'منحة ما قبل الدكتوراه من معهد الطب الاستوائي بأنتويرب ITM-DGD 2027 (المغرب وفلسطين)',
  true,
  'منحة تدريب بحثي 3 لـ 6 شهور بمعهد الطب الاستوائي ببلجيكا لباحثين من المغرب وفلسطين ودول أخرى: معيشة وسكن وتذكرة.',
  'برنامج ITM-DGD Predoctoral Scholarship من معهد الطب الاستوائي (ITM) بأنتويرب، دعوة 2027.

مين بقدر يقدّم؟
- باحث بداية مسيرة، مقيم بدولة منخفضة أو متوسطة الدخل ومن جنسية مؤهلة. من الدول العربية: المغرب وفلسطين (وفي عدد محدود لجنسيات دول نامية ثانية، اسأل المعهد).
- مرتبط بجامعة أو معهد بحثي ببلده، وعنده قدرة واضحة على الدكتوراه بس ناقصه بعض المهارات البحثية.
- بإشراف مشترك من فريق ببلده وفريق بـ ITM.
- مش مؤهل إذا معه جنسية دولة غنية، أو اشتغل أكثر من سنة بدولة غنية خلال آخر 3 سنين.

شو بتغطي؟ (فترة أنتويرب)
- بدل معيشة 28 يورو باليوم لحد 6 شهور، وبدل سكن.
- رسوم تدريب 1,470 يورو بالشهر وتأمين 63 يورو بالشهر.
- تذكرة سفر ذهاب وعودة و200 يورو لمصاريف السفر.

المدة: 3 لـ 6 شهور بين 15 يونيو 2027 و14 يونيو 2028.

كيف تقدّم؟
- الطلب بالإيميل لمكتب المعهد حسب وثيقة الدعوة الرسمية.

آخر موعد: 1 فبراير 2027، الساعة 5 مساءً بتوقيت بلجيكا.',
  'زمالات',
  'Institute of Tropical Medicine Antwerp',
  'بلجيكا',
  'FULLY_FUNDED',
  '2027-02-01',
  '1 فبراير 2027',
  false, false, true,
  'https://publicdocs.itg.be/education/predoc/ITM-DGD-Predoctoral-scholarship-call-2027.pdf',
  'https://publicdocs.itg.be/education/predoc/ITM-DGD-Predoctoral-scholarship-call-2027.pdf',
  'ITM Antwerp', 'https://publicdocs.itg.be/education/predoc/ITM-DGD-Predoctoral-scholarship-call-2027.pdf',
  '2026-12-28 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'itm-dgd-predoctoral-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بحث وما بعد الدكتوراه' as lvl) d
where o.slug = 'itm-dgd-predoctoral-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'المغرب' as nat union all select 'فلسطين') n
where o.slug = 'itm-dgd-predoctoral-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- college-of-europe-enp-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'college-of-europe-enp-2027',
  'منح كلية أوروبا (College of Europe) لخريجي دول الجوار الأوروبي 2027-2028',
  true,
  'منحة بتغطي الرسوم والسكن والأكل والسفر لماجستير سنة بكلية أوروبا (بروج ببلجيكا أو ناتولين ببولندا) لخريجين من 9 دول عربية. آخر موعد 13 كانون الثاني 2027.',
  'كلية أوروبا (College of Europe) من أعرق المعاهد الأوروبية للدراسات العليا بشؤون الاتحاد الأوروبي (قانون، اقتصاد، علاقات دولية، سياسة). عندها منح مخصصة لخريجي دول سياسة الجوار الأوروبي (ENP) للسنة الدراسية 2027-2028.

مين بقدر يقدّم؟
- خريج جامعي من دول الجوار. من الدول العربية: الجزائر، مصر، الأردن، لبنان، ليبيا، المغرب، فلسطين، سوريا، تونس.
- بتقدّم على برنامج ماجستير سنة واحدة بحرم بروج (بلجيكا) أو حرم ناتولين (وارسو، بولندا)، وبتنطبق عليك شروط القبول الأكاديمية للكلية.

شو بتغطي؟
- المصاريف الأكاديمية (الرسوم).
- السكن والأكل بالحرم.
- تكاليف السفر.

كيف تقدّم؟
- قدّم طلب القبول أونلاين على موقع الكلية، وحدّد إنك بدك تنافس على منح الجوار الأوروبي (ENP). المنح بتنفرز بعد ما يسكّر باب التقديم.

آخر موعد: 13 كانون الثاني 2027 (باب التقديم فتح 14 تشرين الأول 2026).',
  'منح دراسية',
  'College of Europe',
  'بلجيكا / بولندا',
  'FULLY_FUNDED',
  '2027-01-13',
  '13 يناير 2027',
  false, true, true,
  'https://www.coleurope.eu/admission/scholarships/scholarships-university-graduates-coming-european-neighbourhood',
  'https://www.coleurope.eu/admission',
  'College of Europe', 'https://www.coleurope.eu/admission/scholarships/scholarships-university-graduates-coming-european-neighbourhood',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'college-of-europe-enp-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'college-of-europe-enp-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الجزائر' as nat union all select 'مصر' union all select 'الأردن' union all select 'لبنان' union all select 'ليبيا' union all select 'المغرب' union all select 'فلسطين' union all select 'سوريا' union all select 'تونس') n
where o.slug = 'college-of-europe-enp-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ksj-mit-academic-year-fellowship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ksj-mit-academic-year-fellowship-2027',
  'زمالة نايت للصحافة العلمية بمعهد MIT للسنة الأكاديمية 2027-2028',
  true,
  'زمالة سنة بمعهد MIT بأمريكا للصحفيين العلميين من كل العالم: 87,500 دولار راتب و5,000 دولار للسفر والسكن وتأمين صحي. آخر موعد 9 كانون الثاني 2027.',
  'برنامج Knight Science Journalism (KSJ) بمعهد ماساتشوستس للتكنولوجيا (MIT) بيستضيف كل سنة مجموعة صحفيين بيغطوا العلوم والصحة والبيئة والتكنولوجيا، لسنة دراسة واستكشاف بجامعات MIT وهارفارد.

مين بقدر يقدّم؟
- صحفيين محترفين بيغطوا العلم والتكنولوجيا والصحة والبيئة (موظفين أو مستقلين)، والبرنامج بشجّع المتقدمين الدوليين.
- لازم تقدر تاخد فيزا أمريكية (عادة J-1). إذا بلدك من الدول اللي أمريكا موقفة إصدار الفيز لمواطنيها، البرنامج بنصح تستنى، إلا إذا معك جنسية ثانية بدون قيود.
- الإقامة بمنطقة بوسطن/كامبريدج طول فترة الزمالة.

شو بتغطي؟
- راتب 87,500 دولار على 9.5 شهور.
- 5,000 دولار للسفر والسكن ببداية الزمالة.
- تأمين صحي إلك ولعيلتك المرافقة، ودعم حضانة للأطفال (500 لـ 750 دولار بالشهر لمن ينطبق عليه).
- مواصلات مدعومة ودخول مجاني أو مخفّض للمتاحف.

كيف تقدّم؟
- الطلب أونلاين على صفحة البرنامج الرسمية.

آخر موعد: 9 كانون الثاني 2027، الساعة 11:59 مساءً بتوقيت شرق أمريكا.',
  'زمالات',
  'Knight Science Journalism Program at MIT',
  'أمريكا',
  'FULLY_FUNDED',
  '2027-01-09',
  '9 يناير 2027',
  false, true, true,
  'https://ksj.mit.edu/fellowships/academic-year-fellowship/',
  'https://ksj.mit.edu/fellowships/academic-year-fellowship/',
  'MIT Knight Science Journalism', 'https://ksj.mit.edu/fellowships/academic-year-fellowship/',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ksj-mit-academic-year-fellowship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بحث وما بعد الدكتوراه' as lvl) d
where o.slug = 'ksj-mit-academic-year-fellowship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ksj-mit-academic-year-fellowship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ksj-mit-africa-middle-east-fellowship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ksj-mit-africa-middle-east-fellowship-2027',
  'زمالة MIT لتطوير الصحافة العلمية في أفريقيا والشرق الأوسط 2027',
  true,
  'فصل دراسي بمعهد MIT لصحفيين علميين مقيمين بأفريقيا أو الشرق الأوسط: 40,000 دولار و5,000 للسفر والسكن وتأمين صحي. آخر موعد 9 كانون الثاني 2027.',
  'زمالة من برنامج Knight Science Journalism بمعهد MIT مخصصة للصحفيين اللي بيغطوا العلوم والصحة والبيئة بأفريقيا والشرق الأوسط، لفصل الخريف 2027 (تقريبًا من آب لكانون الأول).

مين بقدر يقدّم؟
- صحفي مقيم بأفريقيا أو الشرق الأوسط، وعنده 3 سنين خبرة على الأقل بتغطية العلوم أو الصحة أو البيئة بالمنطقة.
- إنجليزي قوي.
- قادر ياخد فيزا أمريكية (عادة J-1). إذا بلدك عليه قيود فيزا أمريكية، البرنامج بنصح تستنى إلا إذا معك جواز ثاني بدون قيود.

شو بتغطي؟
- راتب 40,000 دولار على 4.5 شهور.
- 5,000 دولار للسفر والسكن.
- تأمين صحي إلك ولعيلتك، ودعم حضانة لمن ينطبق عليه.
- مواصلات ومتاحف بأسعار مخفّضة.

كيف تقدّم؟
- الطلب أونلاين على صفحة الزمالة الرسمية.

آخر موعد: 9 كانون الثاني 2027، الساعة 11:59 مساءً بتوقيت شرق أمريكا.',
  'زمالات',
  'Knight Science Journalism Program at MIT',
  'أمريكا',
  'FULLY_FUNDED',
  '2027-01-09',
  '9 يناير 2027',
  false, false, true,
  'https://ksj.mit.edu/fellowships/africa-middle-east-fellowship/',
  'https://ksj.mit.edu/fellowships/africa-middle-east-fellowship/',
  'MIT Knight Science Journalism', 'https://ksj.mit.edu/fellowships/africa-middle-east-fellowship/',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ksj-mit-africa-middle-east-fellowship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بحث وما بعد الدكتوراه' as lvl) d
where o.slug = 'ksj-mit-africa-middle-east-fellowship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat union all select 'فلسطين' union all select 'سوريا' union all select 'لبنان' union all select 'العراق' union all select 'مصر' union all select 'السعودية' union all select 'الإمارات' union all select 'الكويت' union all select 'قطر' union all select 'البحرين' union all select 'عُمان' union all select 'اليمن' union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'ksj-mit-africa-middle-east-fellowship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- oist-research-internship-fall-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'oist-research-internship-fall-2027',
  'تدريب بحثي ممول بمعهد أوكيناوا للعلوم والتكنولوجيا OIST في اليابان (خريف 2027)',
  true,
  'تدريب بحثي 4 لـ 6 شهور بمعهد OIST باليابان لطلاب البكالوريوس والماجستير والخريجين: تذكرة طيران وسكن مجاني و2,400 ين عن كل يوم عمل. آخر موعد 15 نيسان 2027.',
  'معهد أوكيناوا للعلوم والتكنولوجيا (OIST) بيفتح برنامج التدريب البحثي (Research Internship) لدورة خريف 2027، والتدريب بيكون بين 1 تشرين الأول 2027 و31 آذار 2028 لمدة 4 لـ 6 شهور.

مين بقدر يقدّم؟
- طالب بآخر سنتين من البكالوريوس، أو طالب ماجستير بأي سنة، أو خريج بكالوريوس أو ماجستير.
- إذا لسا طالب، لازم موافقة جامعتك.
- طلاب الدكتوراه الحاليين أو السابقين مش مؤهلين.
- ما في شرط جنسية.

شو بتغطي؟
- تذكرة طيران ذهاب وعودة.
- سكن مفروش داخل أو قريب من الحرم على حساب المعهد.
- بدل 2,400 ين ياباني عن كل يوم عمل.
- مساعدة بالفيزا (شهادة الأهلية CoE) واشتراك بباص المعهد.

ملاحظة: في رسوم طلب 5,000 ين ما بترجع.

كيف تقدّم؟
- اختار المشرفين والمشاريع المتاحة على صفحة المعهد، وقدّم أونلاين.

آخر موعد: 15 نيسان 2027، الساعة 11:59 مساءً بتوقيت اليابان (النتائج منتصف حزيران 2027).',
  'زمالات',
  'Okinawa Institute of Science and Technology (OIST)',
  'اليابان',
  'FULLY_FUNDED',
  '2027-04-15',
  '15 أبريل 2027',
  false, false, true,
  'https://www.oist.jp/admissions/research-internship/apply-research-internship',
  'https://www.oist.jp/admissions/research-internship/apply-research-internship',
  'OIST', 'https://www.oist.jp/admissions/research-internship/apply-research-internship',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'oist-research-internship-fall-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'oist-research-internship-fall-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'oist-research-internship-fall-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- iiasa-yssp-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'iiasa-yssp-2027',
  'برنامج العلماء الشباب الصيفي YSSP بمعهد IIASA في النمسا 2027',
  true,
  '3 شهور بحث صيفي بمعهد IIASA قرب فيينا لطلاب الدكتوراه، والتمويل حسب بلدك (الدول الأعضاء مثل مصر بتمول مشاركيها عادة). آخر موعد 10 كانون الثاني 2027.',
  'المعهد الدولي لتحليل النظم التطبيقية (IIASA) بلاكسنبورغ قرب فيينا بيفتح التقديم على برنامج العلماء الشباب الصيفي (YSSP) لسنة 2027. البرنامج بيمتد من 1 حزيران لـ 28 آب تقريبًا، وبتشتغل فيه على مشروع بحثي مع باحثين من المعهد.

مين بقدر يقدّم؟
- طالب دكتوراه، والأفضل يكون باقي له سنة أو سنتين ليخلص، وبحثه مرتبط بمجالات المعهد (مناخ، طاقة، مياه، سكان، غذاء، اقتصاد، أنظمة...).
- إنجليزي كافي، وتفرّغ كامل وحضور شخصي طول الصيف.

التمويل:
- التمويل بيختلف حسب بلدك: المنظمات الوطنية بالدول الأعضاء بالمعهد (ومنها مصر عن طريق أكاديمية البحث العلمي) بتمول مشاركينها عادة، وفي زمالات من المعهد. اقرأ صفحة التكاليف والتمويل بموقع المعهد قبل ما تقدّم.

كيف تقدّم؟
- الطلب أونلاين عن طريق منصة Onlyfy، وما بتقدر تحفظ الطلب بالنص، فجهّز كل شي قبل.

آخر موعد: 10 كانون الثاني 2027، الساعة 11 مساءً بتوقيت وسط أوروبا.',
  'زمالات',
  'International Institute for Applied Systems Analysis (IIASA)',
  'النمسا',
  'PARTIALLY_FUNDED',
  '2027-01-10',
  '10 يناير 2027',
  false, false, true,
  'https://iiasa.ac.at/early-career/yssp-young-scientists-summer-program/application-information',
  'https://iiasa.ac.at/early-career/yssp-young-scientists-summer-program/application-information',
  'IIASA', 'https://iiasa.ac.at/early-career/yssp-young-scientists-summer-program/application-information',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'iiasa-yssp-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'iiasa-yssp-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'iiasa-yssp-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ncku-distinguished-international-scholarship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ncku-distinguished-international-scholarship-2027',
  'منحة التميّز للطلاب الدوليين بجامعة تشنغ كونغ الوطنية NCKU في تايوان 2027',
  true,
  'إعفاء من الرسوم الدراسية للبكالوريوس، وإعفاء من الرسوم مع راتب شهري يحدده كل كلية للماجستير والدكتوراه بجامعة NCKU. آخر موعد للتقديم 3 آذار 2027.',
  'جامعة تشنغ كونغ الوطنية (NCKU) بمدينة تاينان من أقوى جامعات تايوان بالهندسة والعلوم والطب، وبتقدّم منحة Distinguished International Student Scholarship للطلاب الدوليين الجدد بدفعة خريف 2027.

مين بقدر يقدّم؟
- طالب دولي بيقدّم على برنامج درجة كاملة (بكالوريوس أو ماجستير أو دكتوراه) بالجامعة لدفعة خريف 2027.
- طلاب الماجستير والدكتوراه لازم يعملوا مقابلة مع القسم.
- مش مؤهل إذا معك إقامة تايوانية على أساس عمل، وإذا أجّلت التسجيل بتخسر المنحة.

شو بتغطي؟
- البكالوريوس: إعفاء من الرسوم الدراسية.
- الماجستير والدكتوراه: إعفاء من الرسوم الدراسية والرسوم الأخرى، وراتب شهري بتحدده كل كلية.
- ما بتنجمع عادة مع منح الحكومة التايوانية.

كيف تقدّم؟
- قدّم طلب القبول الدولي أونلاين، وحدّد طلب المنحة بالطلب حسب دليل القبول.

آخر موعد: باب التقديم لخريف 2027 من 11 كانون الأول 2026 لحد 3 آذار 2027.',
  'منح دراسية',
  'National Cheng Kung University (NCKU)',
  'تايوان',
  'PARTIALLY_FUNDED',
  '2027-03-03',
  '3 مارس 2027',
  false, false, true,
  'https://oia.ncku.edu.tw/p/404-1032-229890.php?Lang=en',
  'https://oia.ncku.edu.tw/p/404-1032-229817.php?Lang=en',
  'NCKU Office of International Affairs', 'https://oia.ncku.edu.tw/p/404-1032-229890.php?Lang=en',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ncku-distinguished-international-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير' union all select 'دكتوراه') d
where o.slug = 'ncku-distinguished-international-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ncku-distinguished-international-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ncku-elite-doctoral-scholarship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ncku-elite-doctoral-scholarship-2027',
  'منحة الدكتوراه للنخبة بجامعة تشنغ كونغ الوطنية NCKU في تايوان 2027',
  true,
  'إعفاء كامل من الرسوم وراتب لحد 25,000 دولار تايواني بالشهر لطلاب الدكتوراه الدوليين المتميزين بجامعة NCKU، لأول 4 سنين. آخر موعد للتقديم 3 آذار 2027.',
  'منحة NCKU Elite Doctoral Scholarship من جامعة تشنغ كونغ الوطنية بتايوان لطلاب الدكتوراه الدوليين بدوام كامل (من دفعات 2026-2027 وما بعد).

مين بقدر يقدّم؟
- طالب دولي مقبول ببرنامج دكتوراه بدوام كامل بالجامعة، بأول 4 سنين من الدراسة.
- ما في طلب منفصل: القسم هو اللي بيرشّح المتقدمين المتميزين، فاذكر اهتمامك بالمنحة وتواصل مع القسم والمشرف.

شو بتغطي؟
- إعفاء كامل من الرسوم الدراسية والرسوم الأخرى.
- راتب شهري لحد 25,000 دولار تايواني.

كيف تقدّم؟
- قدّم على الدكتوراه عن طريق نظام القبول الدولي للجامعة لدفعة خريف 2027.

آخر موعد: باب التقديم لخريف 2027 بيسكّر 3 آذار 2027.',
  'منح دراسية',
  'National Cheng Kung University (NCKU)',
  'تايوان',
  'FULLY_FUNDED',
  '2027-03-03',
  '3 مارس 2027',
  false, false, true,
  'https://oia.ncku.edu.tw/p/404-1032-229890.php?Lang=en',
  'https://oia.ncku.edu.tw/p/404-1032-229817.php?Lang=en',
  'NCKU Office of International Affairs', 'https://oia.ncku.edu.tw/p/404-1032-229890.php?Lang=en',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ncku-elite-doctoral-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'ncku-elite-doctoral-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ncku-elite-doctoral-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- nthu-international-ug-scholarship-fall-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'nthu-international-ug-scholarship-fall-2027',
  'منحة جامعة تسينغ هوا الوطنية NTHU للطلاب الدوليين بالبكالوريوس (خريف 2027)',
  true,
  'منحة كاملة (رسوم + 5,000 دولار تايواني شهريًا) أو إعفاء من الرسوم لطلاب البكالوريوس الدوليين بجامعة NTHU بتايوان. آخر موعد 25 كانون الثاني 2027.',
  'جامعة تسينغ هوا الوطنية (NTHU) بمدينة هسينشو من أقوى جامعات تايوان بالعلوم والهندسة، وبتقدّم منحة NTHU International Student Scholarship للطلاب الدوليين الجدد بالبكالوريوس لدفعة خريف 2027.

مين بقدر يقدّم؟
- طالب دولي بيقدّم على بكالوريوس بالجامعة حسب أنظمة وزارة التعليم التايوانية للطلاب الدوليين، وبيدفع رسوم الطالب الدولي.
- ما بتنجمع مع منحة حكومية تايوانية ثانية.
- مش مؤهل إذا معك إقامة على أساس تصريح عمل، والمتقدمين لكلية أبحاث أشباه الموصلات ما بيقدروا يقدموا عليها.

شو بتغطي؟
- النوع (A): رسوم دراسية ورسوم أخرى ورسوم الساعات، وبدل معيشة 5,000 دولار تايواني بالشهر.
- النوع (B): إعفاء من الرسوم بس.
- المنحة لسنة، وبتنجدّد لحد 4 سنين بطلب كل سنة.
- ما بتغطي التأمين والسكن.

كيف تقدّم؟
- بطلب القبول أونلاين، علّم خيار التقديم على المنحة بقسم المعلومات الشخصية.

آخر موعد: 25 كانون الثاني 2027، الساعة 3 العصر بتوقيت تايوان (النتائج آخر نيسان لأول أيار 2027).',
  'منح دراسية',
  'National Tsing Hua University (NTHU)',
  'تايوان',
  'PARTIALLY_FUNDED',
  '2027-01-25',
  '25 يناير 2027',
  false, false, true,
  'https://oga.site.nthu.edu.tw/var/file/524/1524/img/4520/ApplicationGuidelinesforFall2027(UG).pdf',
  'https://apply.nthu.edu.tw/en/article/212-admission',
  'NTHU Office of Global Affairs', 'https://oga.site.nthu.edu.tw/var/file/524/1524/img/4520/ApplicationGuidelinesforFall2027(UG).pdf',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'nthu-international-ug-scholarship-fall-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'nthu-international-ug-scholarship-fall-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'nthu-international-ug-scholarship-fall-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- acor-jordanian-graduate-student-scholarship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'acor-jordanian-graduate-student-scholarship-2027',
  'منحة طلاب الدراسات العليا الأردنيين من المركز الأمريكي للأبحاث ACOR بعمّان 2027',
  true,
  'منحة 3,000 دولار لطالب أردني بالماجستير أو الدكتوراه بجامعة أردنية بمجالات التراث الثقافي. آخر موعد 15 شباط 2027.',
  'المركز الأمريكي للأبحاث (ACOR) بعمّان بيقدّم منحة Jordanian Graduate Student Scholarship للفترة من 1 حزيران 2027 لـ 31 أيار 2028.

مين بقدر يقدّم؟
- مواطن أردني مسجّل ببرنامج ماجستير أو دكتوراه بجامعة أردنية.
- تخصصك مرتبط بالتراث الثقافي (آثار، تاريخ، تراث، متاحف وما شابه).

شو بتغطي؟
- منحة وحدة بقيمة 3,000 دولار.

كيف تقدّم؟
- الطلب أونلاين عن طريق بوابة زمالات ACOR (SM Apply) المربوطة بصفحة الزمالات، وللأسئلة: fellowships@acorjordan.org.

آخر موعد: 15 شباط 2027.',
  'منح دراسية',
  'American Center of Research (ACOR), Amman',
  'الأردن',
  'PARTIALLY_FUNDED',
  '2027-02-15',
  '15 فبراير 2027',
  false, false, true,
  'https://acorjordan.org/fellowships-2/',
  'https://acorjordan.org/fellowships-2/',
  'ACOR Jordan', 'https://acorjordan.org/fellowships-2/',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'acor-jordanian-graduate-student-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'acor-jordanian-graduate-student-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat) n
where o.slug = 'acor-jordanian-graduate-student-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- acor-james-sauer-fellowship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'acor-james-sauer-fellowship-2027',
  'زمالة جيمس ساور من المركز الأمريكي للأبحاث ACOR لطلاب الآثار الأردنيين 2027',
  true,
  'زمالة 2,500 دولار لطالب دراسات عليا أردني بتخصص الآثار أو التراث الثقافي، بأي جامعة بالعالم. آخر موعد 15 شباط 2027.',
  'زمالة James A. Sauer Fellowship من المركز الأمريكي للأبحاث (ACOR) بعمّان، لدورة 2027-2028.

مين بقدر يقدّم؟
- طالب دراسات عليا (ماجستير أو دكتوراه) بجنسية أردنية.
- مسجّل ببرنامج آثار أو تراث ثقافي، بأي دولة (مش لازم بالأردن).

شو بتغطي؟
- زمالة وحدة بقيمة 2,500 دولار لدعم دراستك أو بحثك.

كيف تقدّم؟
- الطلب أونلاين عن طريق بوابة زمالات ACOR المربوطة بصفحة الزمالات، وللأسئلة: fellowships@acorjordan.org.

آخر موعد: 15 شباط 2027.',
  'زمالات',
  'American Center of Research (ACOR), Amman',
  'الأردن / أي دولة',
  'PARTIALLY_FUNDED',
  '2027-02-15',
  '15 فبراير 2027',
  false, false, true,
  'https://acorjordan.org/fellowships-2/',
  'https://acorjordan.org/fellowships-2/',
  'ACOR Jordan', 'https://acorjordan.org/fellowships-2/',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'acor-james-sauer-fellowship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'acor-james-sauer-fellowship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat) n
where o.slug = 'acor-james-sauer-fellowship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- acor-frederick-wenger-award-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'acor-frederick-wenger-award-2027',
  'منحة فريدريك-وينغر من المركز الأمريكي للأبحاث ACOR للطلاب الأردنيين 2027',
  true,
  'منحتين بقيمة 2,000 دولار لكل وحدة لطلاب أردنيين بالبكالوريوس أو الدراسات العليا بجامعات أردنية، مع أفضلية للتراث الثقافي. آخر موعد 15 شباط 2027.',
  'منحة Frederick-Wenger Memorial Endowment من المركز الأمريكي للأبحاث (ACOR) بعمّان.

مين بقدر يقدّم؟
- مواطن أردني مسجّل ببكالوريوس أو ماجستير أو دكتوراه بجامعة أردنية.
- المنحة مفتوحة لكل التخصصات، بس الأفضلية للدراسة المرتبطة بالتراث الثقافي الأردني.

شو بتغطي؟
- منحتين، كل وحدة 2,000 دولار.

كيف تقدّم؟
- الطلب أونلاين عن طريق بوابة زمالات ACOR المربوطة بصفحة الزمالات، وللأسئلة: fellowships@acorjordan.org.

آخر موعد: 15 شباط 2027.',
  'منح دراسية',
  'American Center of Research (ACOR), Amman',
  'الأردن',
  'PARTIALLY_FUNDED',
  '2027-02-15',
  '15 فبراير 2027',
  false, false, true,
  'https://acorjordan.org/fellowships-2/',
  'https://acorjordan.org/fellowships-2/',
  'ACOR Jordan', 'https://acorjordan.org/fellowships-2/',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'acor-frederick-wenger-award-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير' union all select 'دكتوراه') d
where o.slug = 'acor-frederick-wenger-award-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat) n
where o.slug = 'acor-frederick-wenger-award-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- acor-jennifer-groot-fellowship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'acor-jennifer-groot-fellowship-2027',
  'زمالة جينيفر غروت من المركز الأمريكي للأبحاث ACOR للتحضير للدراسات العليا بالخارج 2027',
  true,
  'دعم للأردنيين والمقيمين بالأردن (وخصوصًا السوريين) للتحضير للدراسات العليا بأوروبا أو الأمريكيتين: دورات إنجليزي وتحضير امتحانات ومتابعة من ACOR. آخر موعد 15 شباط 2027.',
  'زمالة Jennifer C. Groot II Memorial Fellowship من المركز الأمريكي للأبحاث (ACOR) بعمّان، بتساعد الشباب يتحضّروا للتقديم على دراسات عليا بالخارج.

مين بقدر يقدّم؟
- أردنيين أو مقيمين بالأردن، وخصوصًا السوريين.
- ناوي تقدّم على دراسات عليا بأوروبا أو الأمريكيتين.
- الأفضلية لتخصصات الآثار والتاريخ والتراث الثقافي الأردني.

شو بتغطي؟
- دورات لغة إنجليزية وتحضير لامتحانات مثل IELTS/TOEFL/GRE، ومتابعة ودعم من فريق ACOR بالتقديم. المركز ما ذكر مبلغ محدد بالصفحة.

كيف تقدّم؟
- الطلب أونلاين عن طريق بوابة زمالات ACOR المربوطة بصفحة الزمالات، وللأسئلة: fellowships@acorjordan.org.

آخر موعد: 15 شباط 2027.',
  'زمالات',
  'American Center of Research (ACOR), Amman',
  'الأردن',
  'PARTIALLY_FUNDED',
  '2027-02-15',
  '15 فبراير 2027',
  false, false, true,
  'https://acorjordan.org/fellowships-2/',
  'https://acorjordan.org/fellowships-2/',
  'ACOR Jordan', 'https://acorjordan.org/fellowships-2/',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'acor-jennifer-groot-fellowship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'acor-jennifer-groot-fellowship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat union all select 'سوريا') n
where o.slug = 'acor-jennifer-groot-fellowship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- wenner-gren-dissertation-fieldwork-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'wenner-gren-dissertation-fieldwork-2027',
  'منحة وينر-غرين للعمل الميداني لأطروحة الدكتوراه بالأنثروبولوجيا 2027',
  true,
  'لحد 25,000 دولار لطلاب الدكتوراه بالأنثروبولوجيا من أي جنسية لتمويل البحث الميداني للأطروحة. آخر موعد 1 أيار 2027.',
  'مؤسسة وينر-غرين (Wenner-Gren Foundation) الأمريكية من أكبر ممولي أبحاث الأنثروبولوجيا بالعالم، وبتقدّم منحة Dissertation Fieldwork Grant مرتين بالسنة.

مين بقدر يقدّم؟
- طلاب من أي جنسية أو جامعة.
- مسجّل بدكتوراه بالأنثروبولوجيا، أو معك شهادة سابقة بالأنثروبولوجيا، أو مشرفك من القسم.
- لازم تكون مخلص كل متطلبات الدكتوراه غير الأطروحة قبل بداية المنحة.
- المشاريع بسوريا وبعض الدول الثانية بتحتاج أوراق إضافية قبل صرف المبلغ.

شو بتغطي؟
- لحد 25,000 دولار لتكاليف البحث الميداني، وممكن تغطي مراحل منفصلة (مثلًا صيفين).
- ما بتغطي المصاريف الإدارية للجامعة.

كيف تقدّم؟
- عن طريق بوابة المؤسسة، اللي بتفتح قبل الموعد بشهرين.

آخر موعد: 1 أيار 2027 (والدورة اللي بعدها 1 تشرين الثاني).',
  'منح دراسية',
  'Wenner-Gren Foundation',
  'أمريكا (البحث بأي بلد)',
  'PARTIALLY_FUNDED',
  '2027-05-01',
  '1 مايو 2027',
  false, false, true,
  'https://www.wennergren.org/grant/dissertation-fieldwork-grant/',
  'https://www.wennergren.org/grant/dissertation-fieldwork-grant/',
  'Wenner-Gren Foundation', 'https://www.wennergren.org/grant/dissertation-fieldwork-grant/',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'wenner-gren-dissertation-fieldwork-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'wenner-gren-dissertation-fieldwork-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'wenner-gren-dissertation-fieldwork-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- wenner-gren-post-phd-research-grant-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'wenner-gren-post-phd-research-grant-2027',
  'منحة وينر-غرين البحثية لما بعد الدكتوراه بالأنثروبولوجيا 2027',
  true,
  'لحد 25,000 دولار لحملة الدكتوراه بالأنثروبولوجيا من أي جنسية لتمويل مشروع بحثي. آخر موعد 1 أيار 2027.',
  'منحة Post-Ph.D. Research Grant من مؤسسة وينر-غرين (Wenner-Gren Foundation) لتمويل أبحاث الأنثروبولوجيا بعد الدكتوراه.

مين بقدر يقدّم؟
- باحثين من أي جنسية أو جهة.
- معك دكتوراه بالأنثروبولوجيا وقت التقديم، أو دكتوراه بمجال قريب مع تعيين أكاديمي بالأنثروبولوجيا.
- الباحثين المستقلين والكبار بقدروا يقدموا.

شو بتغطي؟
- لحد 25,000 دولار لتكاليف البحث، بدون حد لمدة المشروع، وممكن تغطي مراحل منفصلة.
- ما بتغطي المصاريف الإدارية للمؤسسة اللي بتشتغل فيها.

كيف تقدّم؟
- عن طريق بوابة المؤسسة اللي بتفتح قبل الموعد بشهرين (حوالي 1 آذار). المنحة للمشاريع اللي بتبلش خلال 2028.

آخر موعد: 1 أيار 2027.',
  'زمالات',
  'Wenner-Gren Foundation',
  'أمريكا (البحث بأي بلد)',
  'PARTIALLY_FUNDED',
  '2027-05-01',
  '1 مايو 2027',
  false, false, true,
  'https://wennergren.org/program/post-phd-research-grant/',
  'https://wennergren.org/program/post-phd-research-grant/',
  'Wenner-Gren Foundation', 'https://wennergren.org/program/post-phd-research-grant/',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'wenner-gren-post-phd-research-grant-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بحث وما بعد الدكتوراه' as lvl) d
where o.slug = 'wenner-gren-post-phd-research-grant-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'wenner-gren-post-phd-research-grant-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- wenner-gren-wadsworth-international-fellowship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'wenner-gren-wadsworth-international-fellowship-2027',
  'زمالة وادزورث الدولية من مؤسسة وينر-غرين لدكتوراه الأنثروبولوجيا بالخارج 2027',
  true,
  '20,000 دولار بالسنة (لحد 3 سنين) لطلاب من دول نامية بدهم يدرسوا دكتوراه أنثروبولوجيا بجامعة برّا بلدهم: رسوم وسفر ومعيشة. آخر موعد 1 آذار 2027.',
  'زمالة Wadsworth International Fellowship من مؤسسة وينر-غرين (Wenner-Gren Foundation) بتدعم طلاب من دول فيها فرص قليلة للتدريب المتقدم بالأنثروبولوجيا، ليدرسوا الدكتوراه بجامعة بدولة ثانية.

مين بقدر يقدّم؟
- مواطن دولة مش من الدول عالية الدخل (فدول الخليج مستثناة)، وبدك تدرس الدكتوراه برّا بلدك.
- معك طلب دكتوراه قيد الدراسة بجامعة مضيفة، ومشرف من الجامعة المضيفة ومشرف من جامعة ببلدك.
- للتأكد إن بلدك مؤهل: internationalprograms@wennergren.org.

شو بتغطي؟
- 20,000 دولار بالسنة، وبتنجدّد لحد سنتين زيادة، وممكن تقدّم على سنة إضافية لكتابة الأطروحة.
- بتصرفها على السفر والمعيشة والرسوم والتأمين والكتب وتكاليف البحث.

كيف تقدّم؟
- عن طريق بوابة المؤسسة، اللي بتفتح قبل الموعد بشهرين. القرارات بحدود 1 أيار.

آخر موعد: 1 آذار 2027 (للزمالات اللي بتبلش بالسنة الدراسية 2027-2028).',
  'منح دراسية',
  'Wenner-Gren Foundation',
  'أي دولة (برّا بلدك)',
  'PARTIALLY_FUNDED',
  '2027-03-01',
  '1 مارس 2027',
  false, false, true,
  'https://wennergren.org/program/wadsworth-international-fellowships/',
  'https://wennergren.org/program/wadsworth-international-fellowships/',
  'Wenner-Gren Foundation', 'https://wennergren.org/program/wadsworth-international-fellowships/',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'wenner-gren-wadsworth-international-fellowship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'wenner-gren-wadsworth-international-fellowship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat union all select 'فلسطين' union all select 'سوريا' union all select 'لبنان' union all select 'العراق' union all select 'مصر' union all select 'اليمن' union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'wenner-gren-wadsworth-international-fellowship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- leakey-foundation-research-grants-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'leakey-foundation-research-grants-2027',
  'منح مؤسسة ليكي البحثية لدراسات أصل الإنسان 2027',
  true,
  'لحد 20,000 دولار لطلاب الدكتوراه المتقدمين ولحد 30,000 لحملة الدكتوراه من أي جنسية، لأبحاث أصل الإنسان وتطوره. آخر موعد 10 كانون الثاني 2027.',
  'مؤسسة ليكي (The Leakey Foundation) الأمريكية بتمول أبحاث أصل الإنسان وتطوره (أنثروبولوجيا حيوية، علم الحفريات البشرية، علم الرئيسيات، آثار ما قبل التاريخ وغيرها).

مين بقدر يقدّم؟
- طالب دكتوراه متقدم (خلص كل شي غير الأطروحة)، أو حامل دكتوراه.
- لازم تكون تابع لجامعة أو متحف.
- ما في شرط جنسية، البرنامج مفتوح لكل العالم.
- طلاب البكالوريوس والماجستير مش مؤهلين.

شو بتغطي؟
- لحد 20,000 دولار لطلاب الدكتوراه.
- لحد 30,000 دولار للباحثين بعد الدكتوراه.

كيف تقدّم؟
- الطلب أونلاين على موقع المؤسسة (القرارات بنيسان لدورة الربيع).

آخر موعد: 10 كانون الثاني 2027 (والدورة اللي بعدها 15 تموز).',
  'زمالات',
  'The Leakey Foundation',
  'أمريكا (البحث بأي بلد)',
  'PARTIALLY_FUNDED',
  '2027-01-10',
  '10 يناير 2027',
  false, false, true,
  'https://leakeyfoundation.org/grant/research/',
  'https://leakeyfoundation.org/grant/research/',
  'The Leakey Foundation', 'https://leakeyfoundation.org/grant/research/',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'leakey-foundation-research-grants-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl union all select 'بحث وما بعد الدكتوراه') d
where o.slug = 'leakey-foundation-research-grants-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'leakey-foundation-research-grants-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ceu-gerd-bucerius-history-scholarship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ceu-gerd-bucerius-history-scholarship-2027',
  'منحة غيرد بوسيريوس لماجستير الدراسات التاريخية بالجامعة الأوروبية المركزية CEU بفيينا 2027',
  true,
  'إعفاء كامل من الرسوم وراتب شهري للسكن والمعيشة و1,000 يورو للبحث لماجستير الدراسات التاريخية بجامعة CEU بفيينا. آخر موعد 2 شباط 2027.',
  'الجامعة الأوروبية المركزية (CEU) بفيينا أعلنت عن منحة Gerd Bucerius History Scholarship لماجستير الدراسات التاريخية اللي بيبلش أيلول 2027.

مين بقدر يقدّم؟
- كل المتقدمين لماجستير الدراسات التاريخية (سنة أو سنتين) بمسار التاريخ أو مسار دراسات العصور القديمة المتأخرة والوسطى.
- الاختيار على أساس التميّز الأكاديمي.

شو بتغطي؟
- إعفاء من الرسوم الدراسية 100%.
- راتب شهري للسكن والمعيشة بفيينا.
- 1,000 يورو مرة وحدة لمصاريف البحث.

كيف تقدّم؟
- ما في طلب منفصل: قدّم على البرنامج بأوراق القبول العادية بـ CEU، وفيك تذكر بطلبك إذا بدك تشتغل مع أستاذ معيّن.

آخر موعد: 2 شباط 2027.',
  'منح دراسية',
  'Central European University (CEU)',
  'النمسا',
  'FULLY_FUNDED',
  '2027-02-02',
  '2 فبراير 2027',
  false, false, true,
  'https://www.ceu.edu/news/2026-12/scholarship-announcement-gerd-bucerius-history-scholarship',
  'https://www.ceu.edu/news/2026-12/scholarship-announcement-gerd-bucerius-history-scholarship',
  'CEU', 'https://www.ceu.edu/news/2026-12/scholarship-announcement-gerd-bucerius-history-scholarship',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ceu-gerd-bucerius-history-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'ceu-gerd-bucerius-history-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ceu-gerd-bucerius-history-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ceu-masters-financial-aid-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ceu-masters-financial-aid-2027',
  'منح الجامعة الأوروبية المركزية CEU بفيينا لطلاب الماجستير 2027-2028',
  true,
  'إعفاء من 50% لـ 80% من الرسوم (وأحيانًا كامل) وراتب 300 لـ 750 يورو بالشهر لطلاب الماجستير من كل الدول بجامعة CEU. آخر جولة للمنح 2 شباط 2027.',
  'الجامعة الأوروبية المركزية (CEU) بفيينا، جامعة معروفة بالعلوم الاجتماعية والإنسانية والقانون والسياسات العامة والأعمال، بتقدّم منح على أساس التميّز لطلاب الماجستير.

مين بقدر يقدّم؟
- متقدمين من أي دولة على أغلب برامج الماجستير بدوام كامل. شوف صفحة برنامجك أول.
- المنح الجامعية بتنعطى بس بأول جولتين للتقديم.

شو بتغطي؟
- منحة رسوم (Master''s Tuition Award): بتغطي 50% لـ 80% من الرسوم، والتغطية الكاملة بحالات استثنائية.
- منحة معيشة (Master''s Stipend Award): من 300 لـ 750 يورو بالشهر.

كيف تقدّم؟
- بطلب القبول بـ CEU، علّم إنك بدك منحة بقسم Funding.

آخر موعد: 2 شباط 2027 (الجولة الثانية، آخر جولة فيها منح من الجامعة).',
  'منح دراسية',
  'Central European University (CEU)',
  'النمسا',
  'PARTIALLY_FUNDED',
  '2027-02-02',
  '2 فبراير 2027',
  false, false, true,
  'https://www.ceu.edu/admissions/financial-aid',
  'https://www.ceu.edu/admissions/master',
  'CEU', 'https://www.ceu.edu/admissions/financial-aid',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ceu-masters-financial-aid-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'ceu-masters-financial-aid-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ceu-masters-financial-aid-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- hanze-scholarship-masters-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'hanze-scholarship-masters-2027',
  'منحة جامعة هانزه للعلوم التطبيقية للماجستير في هولندا 2027-2028',
  true,
  '10,000 يورو بالسنة (1,000 بالشهر) لطلاب الماجستير من خارج أوروبا بجامعة هانزه بخرونينغن، وممكن معها NL Scholarship. التقديم من 1 آذار لـ 30 نيسان 2027.',
  'جامعة هانزه للعلوم التطبيقية (Hanze University of Applied Sciences) بمدينة خرونينغن الهولندية بتقدّم منحة Hanze Scholarship لطلاب الماجستير من خارج أوروبا اللي بيبلشوا أيلول 2027.

مين بقدر يقدّم؟
- جنسيتك من خارج المنطقة الاقتصادية الأوروبية (EEA) وبتدفع الرسوم الدولية.
- مقبول ببرنامج ماجستير بدوام كامل من البرامج المشمولة بالمنحة.
- لازم تدرس فعليًا بالجامعة وتشارك بالمحاضرات والمشاريع.

شو بتغطي؟
- 10,000 يورو بالسنة الدراسية، بتنصرف 1,000 يورو بالشهر.
- في كمان منحة NL Scholarship (5,000 يورو مرة وحدة) بنفس فترة التقديم لمن ما درس بهولندا قبل.
- في منحة للسنة الثانية بشروط (30 نقطة ECTS وموافقة البرنامج).

كيف تقدّم؟
- لازم توخذ قبول بالبرنامج أول، وبعدها مسؤول القبول بيبعتلك رابط التقديم على المنحة.

آخر موعد: التقديم من 1 آذار لـ 30 نيسان 2027، والنتائج لحد 11 حزيران 2027.',
  'منح دراسية',
  'Hanze University of Applied Sciences',
  'هولندا',
  'PARTIALLY_FUNDED',
  '2027-04-30',
  '30 أبريل 2027',
  false, false, true,
  'https://www.hanze.nl/en/studychoice/studying-at-hanze/financing-your-studies',
  'https://www.hanze.nl/en/studychoice/studying-at-hanze/financing-your-studies',
  'Hanze University of Applied Sciences', 'https://www.hanze.nl/en/studychoice/studying-at-hanze/financing-your-studies',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'hanze-scholarship-masters-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'hanze-scholarship-masters-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'hanze-scholarship-masters-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- dalarna-university-scholarships-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'dalarna-university-scholarships-2027',
  'منح جامعة دالارنا السويدية لطلاب الماجستير الدوليين (خريف 2027)',
  true,
  'خصم 5,000 كرونة من رسوم أول فصل لمن يختار دالارنا أول خيار، ومنح تفوّق لحد 70,000 كرونة على مدار البرنامج. آخر موعد 15 شباط 2027.',
  'جامعة دالارنا (Dalarna University) بالسويد عندها منحتين لطلاب الماجستير اللي بيدفعوا رسوم وبيبلشوا خريف 2027.

1) منحة Choose Dalarna First
- إذا حطّيت برنامج ماجستير بدالارنا كأول خيار على موقع UniversityAdmissions.se وقدّمت بالموعد، وانقبلت، وانت مطالب بدفع الرسوم.
- بتاخد خصم ثابت 5,000 كرونة سويدية من فاتورة أول فصل.
- طلب المنحة بيفتح بكانون الثاني 2027، وآخر موعد 15 شباط 2027.

2) منحة التفوّق الأكاديمي (Academic Excellence)
- بتنصرف كل فصل لمن يخلص 30 نقطة بالفصل منهم 15 بأعلى علامات، وبتختلف حسب البرنامج: مثلًا علم البيانات 10,000 كرونة بالفصل (لحد 70,000 بالمجمل)، والبيئة المبنية الموفّرة للطاقة 15,000 بالفصل (لحد 50,000).
- بتقدّم عليها كل فصل بعد النتائج.

ملاحظة: المنح جزئية وما بتغطي كل الرسوم، وما بتنجمع مع منحة المعهد السويدي (SI).

آخر موعد: 15 شباط 2027 لمنحة Choose Dalarna First.',
  'منح دراسية',
  'Dalarna University',
  'السويد',
  'PARTIALLY_FUNDED',
  '2027-02-15',
  '15 فبراير 2027',
  false, false, true,
  'https://www.du.se/en/study-at-du/tuition-fees-and-scholarships/scholarships/',
  'https://www.du.se/en/study-at-du/tuition-fees-and-scholarships/scholarships/',
  'Dalarna University', 'https://www.du.se/en/study-at-du/tuition-fees-and-scholarships/scholarships/',
  '2026-12-29 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'dalarna-university-scholarships-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'dalarna-university-scholarships-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'dalarna-university-scholarships-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- soas-salah-al-hejailan-law-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'soas-salah-al-hejailan-law-2027',
  'منحة صلاح الحجيلان لماجستير القانون بجامعة SOAS لندن للطلاب العرب (2027-2028)',
  true,
  'منحة كاملة (رسوم + راتب معيشة 16,285 جنيه) لطالب عربي واحد لماجستير القانون بـ SOAS. آخر موعد 12 آذار 2027.',
  'جامعة SOAS بلندن بتقدّم منحة صلاح الحجيلان لطالب واحد من الدول العربية بيدرس ماجستير بكلية القانون، بدءًا من أيلول 2027.

مين بقدر يقدّم؟
- مواطني السعودية ومصر ولبنان والبحرين والكويت وعُمان وقطر والإمارات واليمن والعراق والأردن وفلسطين وسوريا والجزائر وليبيا وموريتانيا والمغرب والسودان وتونس وجزر القمر وجيبوتي والصومال.
- معك بكالوريوس بتقدير ممتاز (First class أو ما يعادله). تقدير جيد جدًا مرتفع (2:1) مقبول بس بدون أفضلية.
- مقدّم على ماجستير بدوام كامل لسنة واحدة بكلية القانون (LLM وتخصصاته مثل القانون الدولي والقانون الإسلامي). برامج الدوام الجزئي والسنتين مش مشمولة.

شو بتغطي؟
- رسوم الدراسة كاملة.
- راتب معيشة 16,285 جنيه إسترليني.

كيف تقدّم؟
1) قدّم على برنامج الماجستير بـ SOAS أولًا.
2) بعدها قدّم على المنحة من بوابة القبول (بتوصلك بيانات الدخول بعد طلب البرنامج).
- لجنة الاختيار بتجتمع بعد الموعد بأسبوع أو اثنين، ولازم يكون معك قبول نهائي وقتها.
- الجامعة بتطلب ما تكتب رسالتك بأدوات الذكاء الاصطناعي.

آخر موعد: 12 آذار 2027 الساعة 11:59 الصبح بتوقيت بريطانيا.',
  'منح دراسية',
  'SOAS University of London',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-03-12',
  '12 مارس 2027',
  false, true, true,
  'https://www.soas.ac.uk/study/student-life/finance/scholarships/salah-al-hejailan-law-scholarship',
  'https://www.soas.ac.uk/study/student-life/finance/scholarships/salah-al-hejailan-law-scholarship',
  'SOAS University of London', 'https://www.soas.ac.uk/study/student-life/finance/scholarships/salah-al-hejailan-law-scholarship',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'soas-salah-al-hejailan-law-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'soas-salah-al-hejailan-law-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat union all select 'فلسطين' union all select 'سوريا' union all select 'لبنان' union all select 'العراق' union all select 'مصر' union all select 'السعودية' union all select 'الإمارات' union all select 'الكويت' union all select 'قطر' union all select 'البحرين' union all select 'عُمان' union all select 'اليمن' union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'soas-salah-al-hejailan-law-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- glasgow-behavioural-science-msc-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'glasgow-behavioural-science-msc-2027',
  'منح إعفاء كامل من الرسوم لماجستير العلوم السلوكية بجامعة غلاسكو (أيلول 2027)',
  true,
  '11 منحة بتغطي رسوم ماجستير Behavioural Science كاملة بجامعة غلاسكو. جولتين: 29 كانون الثاني و31 آذار 2027.',
  'جامعة غلاسكو (University of Glasgow) بأسكتلندا بتقدّم 11 منحة إعفاء كامل من الرسوم لطلاب ماجستير العلوم السلوكية (MSc Behavioural Science) اللي بيبلش أيلول 2027.

مين بقدر يقدّم؟
- طلاب بيموّلوا حالهم ومن الدول المؤهلة، ومنها أغلب الدول العربية (مصر، الأردن، السعودية، الإمارات، المغرب، العراق، فلسطين، لبنان، سوريا، تونس، الجزائر، ليبيا، الكويت، قطر، البحرين، عُمان، اليمن، السودان، موريتانيا).
- معك عرض قبول (مشروط أو نهائي) لبرنامج MSc Behavioural Science بدوام كامل لأيلول 2027، وقبلته قبل موعد الجولة.

شو بتغطي؟
- إعفاء كامل من رسوم الدراسة. ما في راتب معيشة.

كيف تقدّم؟
- سجّل على بوابة المنح بالجامعة وعبّي الطلب.
- المنح ما بتنجمع مع بعض، وبتاخد الأعلى قيمة بس.
- البوابة مسكّرة من 23 كانون الأول لحد 5 كانون الثاني.

المواعيد:
- الجولة الأولى: 29 كانون الثاني 2027 (النتائج 9 شباط).
- الجولة الثانية: 31 آذار 2027 (النتائج 13 نيسان).',
  'منح دراسية',
  'University of Glasgow',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-03-31',
  '29 يناير 2027 (الجولة الأولى) / 31 مارس 2027 (الجولة الثانية)',
  false, false, true,
  'https://www.gla.ac.uk/scholarships/behaviouralsciencescholarship/',
  'https://www.gla.ac.uk/scholarships/behaviouralsciencescholarship/',
  'University of Glasgow', 'https://www.gla.ac.uk/scholarships/behaviouralsciencescholarship/',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'glasgow-behavioural-science-msc-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'glasgow-behavioural-science-msc-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الجزائر' as nat union all select 'البحرين' union all select 'مصر' union all select 'العراق' union all select 'الأردن' union all select 'الكويت' union all select 'لبنان' union all select 'ليبيا' union all select 'موريتانيا' union all select 'المغرب' union all select 'عُمان' union all select 'فلسطين' union all select 'قطر' union all select 'السعودية' union all select 'السودان' union all select 'سوريا' union all select 'تونس' union all select 'الإمارات' union all select 'اليمن') n
where o.slug = 'glasgow-behavioural-science-msc-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- soas-camhra-masters-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'soas-camhra-masters-2027',
  'منح CAMHRA لماجستير الأنثروبولوجيا الطبية والصحة النفسية بجامعة SOAS (2027-2028)',
  true,
  'منح بتغطي رسوم ماجستير الأنثروبولوجيا الطبية والصحة النفسية أو MRes الأنثروبولوجيا بـ SOAS، 3 منها للطلاب الدوليين. آخر موعد 26 آذار 2027.',
  'جامعة SOAS بلندن عندها منح CAMHRA لماجستير بيدرس الصحة النفسية من زاوية أنثروبولوجية، لدفعة أيلول 2027.

مين بقدر يقدّم؟
- طلاب من بريطانيا ومن كل دول العالم: في ما يعادل 3 منح بدوام كامل للطلاب الدوليين و2 للطلاب البريطانيين.
- معك بكالوريوس بتقدير 2:1 على الأقل وعندك فكرة بحث بتعتمد على الإثنوغرافيا.
- البرامج: MA Medical Anthropology and Mental Health أو MRes Social Anthropology، دوام كامل (سنة) أو جزئي (سنتين).

شو بتغطي؟
- رسوم الدراسة كاملة لسنة 2027-2028 (وللسنتين لطلاب الدوام الجزئي).
- المنحة العادية ما فيها راتب معيشة. الطالب الدولي لازم يثبت إنه معه حوالي 14,130 جنيه للفيزا.

كيف تقدّم؟
1) قدّم على الماجستير بـ SOAS.
2) قدّم على المنحة من بوابة القبول قبل الموعد (مش لازم يكون معك قبول وقتها).
- المقابلات أونلاين بأيار 2027 والنتائج بحزيران.

آخر موعد: 26 آذار 2027 الساعة 11:59 الصبح بتوقيت بريطانيا.',
  'منح دراسية',
  'SOAS University of London',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-03-26',
  '26 مارس 2027',
  false, false, true,
  'https://www.soas.ac.uk/study/student-life/finance/scholarships/camhra-masters-scholarships',
  'https://www.soas.ac.uk/study/student-life/finance/scholarships/camhra-masters-scholarships',
  'SOAS University of London', 'https://www.soas.ac.uk/study/student-life/finance/scholarships/camhra-masters-scholarships',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'soas-camhra-masters-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'soas-camhra-masters-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'soas-camhra-masters-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- soas-hettie-elgood-asian-art-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'soas-hettie-elgood-asian-art-2027',
  'منحة الدكتورة هيتي إلغود الكاملة لدبلوم الدراسات العليا بالفن الآسيوي بجامعة SOAS (2027-2028)',
  true,
  'منحة بتغطي الرسوم كاملة مع راتب 19,400 جنيه لدبلوم الفن الآسيوي (برنامج SOAS-Alphawood، حضوري) بـ SOAS لندن. آخر موعد 18 نيسان 2027.',
  'جامعة SOAS بلندن بتقدّم منحة Dr Hettie Elgood الكاملة لدبلوم الدراسات العليا بالفن الآسيوي (Postgraduate Diploma in Asian Art) بالمسار الحضوري، من 27 أيلول 2027 لحد 3 آب 2028.

مين بقدر يقدّم؟
- مفتوحة لأي شخص بأي دولة، بشرط ما يقدر يدرس البرنامج بدون المنحة.
- لازم يكون معك عرض قبول للدبلوم (المسار الحضوري).
- الطلاب الدوليين لازم يحققوا شرط اللغة الإنجليزية قبل 11 تموز 2027.

شو بتغطي؟
- رسوم الدراسة كاملة.
- راتب 19,400 جنيه للسكن والمعيشة على 3 دفعات.

نصيحة: الجامعة بتنصح تقدّم على البرنامج قبل 4 نيسان 2027 عشان يلحق القبول.

آخر موعد للمنحة: 18 نيسان 2027 الساعة 11:59 بالليل (توقيت بريطانيا). النتائج قبل 31 أيار 2027.',
  'منح دراسية',
  'SOAS University of London',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-04-18',
  '18 أبريل 2027',
  false, false, true,
  'https://www.soas.ac.uk/study/student-life/finance/scholarships/dr-hettie-elgood-scholarship',
  'https://www.soas.ac.uk/study/student-life/finance/scholarships/dr-hettie-elgood-scholarship',
  'SOAS University of London', 'https://www.soas.ac.uk/study/student-life/finance/scholarships/dr-hettie-elgood-scholarship',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'soas-hettie-elgood-asian-art-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'soas-hettie-elgood-asian-art-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'soas-hettie-elgood-asian-art-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- edinburgh-sibbald-msc-plants-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'edinburgh-sibbald-msc-plants-2027',
  'منحة Sibbald لماجستير تنوّع النباتات وتصنيفها بجامعة إدنبرة والحديقة النباتية الملكية (2027)',
  true,
  'منحة 8,000 جنيه لطالب من دول الـ ODA (ومنها دول عربية) لماجستير Biodiversity and Taxonomy of Plants. آخر موعد 31 آذار 2027.',
  'جامعة إدنبرة مع الحديقة النباتية الملكية بإدنبرة (RBGE) بتقدّم منحة Sibbald لطالب واحد بماجستير تنوّع النباتات وتصنيفها (MSc Biodiversity and Taxonomy of Plants)، لدفعة أيلول 2027.

مين بقدر يقدّم؟
- مواطني الدول اللي على قائمة الدول المستقبِلة للمساعدات التنموية (OECD DAC/ODA)، ومنها دول عربية كثيرة: الأردن، فلسطين، سوريا، لبنان، العراق، مصر، اليمن، ليبيا، تونس، الجزائر، المغرب، موريتانيا، السودان، الصومال، جيبوتي، جزر القمر. (دول الخليج مش على القائمة.)
- معك عرض قبول فعّال لبرنامج الماجستير بدوام كامل لسنة.

شو بتغطي؟
- مبلغ 8,000 جنيه إسترليني (منحة جزئية، ممولة من صندوق Heather Fairlie).

آخر موعد: 31 آذار 2027 الساعة 11:59 بالليل بتوقيت بريطانيا. النتائج قبل تموز 2027.',
  'منح دراسية',
  'University of Edinburgh / Royal Botanic Garden Edinburgh',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-03-31',
  '31 مارس 2027',
  false, false, true,
  'https://registryservices.ed.ac.uk/scholarships-and-student-funding/prospective-postgraduates/funding-for-international-students-47',
  'https://registryservices.ed.ac.uk/scholarships-and-student-funding/prospective-postgraduates/funding-for-international-students-47',
  'University of Edinburgh / Royal Botanic Garden Edinburgh', 'https://registryservices.ed.ac.uk/scholarships-and-student-funding/prospective-postgraduates/funding-for-international-students-47',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'edinburgh-sibbald-msc-plants-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'edinburgh-sibbald-msc-plants-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الأردن' as nat union all select 'فلسطين' union all select 'سوريا' union all select 'لبنان' union all select 'العراق' union all select 'مصر' union all select 'اليمن' union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'edinburgh-sibbald-msc-plants-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- birmingham-wolfson-humanities-phd-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'birmingham-wolfson-humanities-phd-2027',
  'منح ولفسون الكاملة للدكتوراه بالعلوم الإنسانية بجامعة برمنغهام (2027)',
  true,
  '38,000 جنيه بالسنة لثلاث سنين بتغطي الرسوم والراتب والبحث، لدكتوراه اللغات أو الأدب أو التاريخ. مفتوحة للدوليين. آخر موعد 24 شباط 2027.',
  'جامعة برمنغهام (University of Birmingham) بتقدّم منح Wolfson للدكتوراه بالعلوم الإنسانية، للي بيبلشوا ببداية السنة الأكاديمية 2027.

مين بقدر يقدّم؟
- الطلاب البريطانيين والدوليين.
- بحث دكتوراه بالحرم الجامعي (دوام كامل أو جزئي) باللغات أو الأدب أو التاريخ.
- معك ماجستير بالمجال أو قرّبت تخلصه. طلاب الدكتوراه الحاليين مش مؤهلين.

شو بتغطي؟
- 38,000 جنيه بالسنة لثلاث سنين (أو نصها على 6 سنين للدوام الجزئي): بتغطي رسوم الدراسة وراتب معيشة وجزء من مصاريف البحث والتدريب.
- للمقارنة: رسوم الطالب الدولي 24,540 جنيه بالسنة.

كيف تقدّم؟
- قدّم على الدكتوراه وعلى المنحة حسب تعليمات صفحة المنحة بموقع الجامعة.

آخر موعد: الأربعاء 24 شباط 2027 الساعة 12 الظهر.',
  'منح دراسية',
  'University of Birmingham',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-02-24',
  '24 فبراير 2027',
  false, true, true,
  'https://www.birmingham.ac.uk/study/scholarships-funding/wolfson-postgraduate-scholarships-in-the-humanities-1',
  'https://www.birmingham.ac.uk/study/scholarships-funding/wolfson-postgraduate-scholarships-in-the-humanities-1',
  'University of Birmingham', 'https://www.birmingham.ac.uk/study/scholarships-funding/wolfson-postgraduate-scholarships-in-the-humanities-1',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'birmingham-wolfson-humanities-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'birmingham-wolfson-humanities-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'birmingham-wolfson-humanities-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- rockefeller-surf-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'rockefeller-surf-2027',
  'زمالة روكفلر الصيفية للبحث لطلاب البكالوريوس بنيويورك (صيف 2027)',
  true,
  '10 أسابيع بحث بمختبرات جامعة روكفلر بنيويورك مع 6,500 دولار وسكن مجاني. الطلاب الدوليين مؤهلين. آخر موعد 1 شباط 2027.',
  'جامعة روكفلر (The Rockefeller University) بنيويورك عندها برنامج Chemers Neustein SURF للبحث الصيفي لطلاب البكالوريوس، من 7 حزيران لحد 13 آب 2027.

مين بقدر يقدّم؟
- طلاب بالسنة الثانية أو الثالثة بالجامعة، تخصص علوم حياتية أو فيزيائية.
- الجامعة بتقول صراحة إن الطلاب الدوليين مؤهلين يقدّموا. (الصفحة ما بتحدد إذا لازم تكون مسجّل بجامعة أمريكية، فاقرأ الشروط قبل ما تقدّم.)

شو بتغطي؟
- مكافأة 6,500 دولار عن العشر أسابيع.
- سكن مجاني للي ما بيقدر يتنقّل يوميًا.
- تذكرة السفر مش مذكورة.

الأوراق المطلوبة: طلب أونلاين، كشف علامات، ورسائل توصية (حسب صفحة التقديم).

آخر موعد: 1 شباط 2027، والطلبات بتنقرأ حسب ترتيب وصولها. النتائج بنص آذار 2027.',
  'زمالات',
  'The Rockefeller University',
  'أمريكا',
  'PARTIALLY_FUNDED',
  '2027-02-01',
  '1 فبراير 2027',
  false, false, true,
  'https://www.rockefeller.edu/education-and-training/surf/application-information/',
  'https://www.rockefeller.edu/education-and-training/surf/application-information/',
  'The Rockefeller University', 'https://www.rockefeller.edu/education-and-training/surf/application-information/',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'rockefeller-surf-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'rockefeller-surf-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'rockefeller-surf-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- newcastle-au-macdonald-development-studies-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'newcastle-au-macdonald-development-studies-2027',
  'منحة M&E MacDonald لبكالوريوس دراسات التنمية بجامعة نيوكاسل الأسترالية (2027)',
  true,
  '7,500 دولار أسترالي بالسنة لحد 3 سنين لطلاب بكالوريوس دراسات التنمية، محلّيين ودوليين. آخر موعد 3 آذار 2027.',
  'جامعة نيوكاسل (University of Newcastle) بأستراليا بتقدّم منحتين M&E MacDonald لطلاب بكالوريوس دراسات التنمية.

مين بقدر يقدّم؟
- الطلاب المحليين والدوليين.
- مسجّل بدوام كامل ببكالوريوس دراسات التنمية (Bachelor of Development Studies) أو سنة الشرف فيه.
- معدل ATAR 75 أو أعلى للطلاب الجدد، أو GPA 5.0 للطلاب الحاليين.
- لازم تبيّن إنك بتواجه ظرف تعليمي صعب (ضائقة مالية، رعاية أهل، إعاقة، أو خلفية من منطقة بعيدة).

شو بتغطي؟
- 7,500 دولار أسترالي بالسنة (3,750 بكل فصل) لحد 3 سنين، يعني لحد 22,500 دولار.

آخر موعد: 3 آذار 2027.',
  'منح دراسية',
  'University of Newcastle (Australia)',
  'أستراليا',
  'PARTIALLY_FUNDED',
  '2027-03-03',
  '3 مارس 2027',
  false, false, true,
  'https://www.newcastle.edu.au/scholarships/EXT_382',
  'https://www.newcastle.edu.au/scholarships/EXT_382',
  'University of Newcastle (Australia)', 'https://www.newcastle.edu.au/scholarships/EXT_382',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'newcastle-au-macdonald-development-studies-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'newcastle-au-macdonald-development-studies-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'newcastle-au-macdonald-development-studies-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- glasgow-computing-phd-excellence-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'glasgow-computing-phd-excellence-2027',
  'منح التميّز لدكتوراه علوم الحاسوب بجامعة غلاسكو (تشرين الأول 2027)',
  true,
  'خصم 10,000 جنيه بالسنة لثلاث سنين من رسوم دكتوراه علوم الحاسوب للطلاب الدوليين. آخر موعد 31 كانون الثاني 2027.',
  'كلية علوم الحاسوب بجامعة غلاسكو (School of Computing Science) بتقدّم منح تميّز (Excellence Bursaries) لطلاب الدكتوراه اللي بيبلشوا بداية تشرين الأول 2027.

مين بقدر يقدّم؟
- الطلاب الدوليين والبريطانيين اللي ما بلّشوا دكتوراه بغلاسكو قبل.
- مش للمتقدمين على فرع غلاسكو بسنغافورة.

شو بتغطي؟
- الطالب الدولي: خصم 10,000 جنيه بالسنة من الرسوم لثلاث سنين.
- الطالب البريطاني: الرسوم المحلية كاملة.
- منحة رسوم بس، ما فيها راتب معيشة.

كيف تقدّم؟
- قدّم على الدكتوراه بالكلية وتواصل مع مشرف محتمل، وتفاصيل الطلب على صفحة المنح.

آخر موعد: 31 كانون الثاني 2027.',
  'منح دراسية',
  'University of Glasgow',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-01-31',
  '31 يناير 2027',
  false, false, true,
  'https://www.gla.ac.uk/schools/computing/postgraduateresearch/prospectivestudents/scholarshipsandfundingopportunities/excellencebursaries',
  'https://www.gla.ac.uk/schools/computing/postgraduateresearch/prospectivestudents/scholarshipsandfundingopportunities/excellencebursaries',
  'University of Glasgow', 'https://www.gla.ac.uk/schools/computing/postgraduateresearch/prospectivestudents/scholarshipsandfundingopportunities/excellencebursaries',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'glasgow-computing-phd-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'glasgow-computing-phd-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'glasgow-computing-phd-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- birmingham-125-international-masters-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'birmingham-125-international-masters-2027',
  'منح الذكرى 125 لجامعة برمنغهام لطلاب الماجستير الدوليين من مصر والإمارات (2027)',
  true,
  'خصم 5,000 لـ 7,500 جنيه من رسوم الماجستير للمقيمين بمصر أو الإمارات (وغيرها). آخر موعد 31 آذار 2027 لخصم 7,500.',
  'جامعة برمنغهام (University of Birmingham) بمناسبة مرور 125 سنة على تأسيسها بتقدّم منح لطلاب الماجستير الدوليين لدفعة أيلول 2027 بس.

مين بقدر يقدّم؟
- من أي جنسية، بس لازم تكون مقيم بإحدى الدول المؤهلة، ومنها من الدول العربية: مصر والإمارات.
- ماجستير تدريسي بدوام كامل (180 ساعة معتمدة) بحرم برمنغهام بإدجباستون. الدبلومات والشهادات، الدكتوراه، التعليم عن بعد، وفرع دبي مش مشمولين.

شو بتغطي؟
- خصم 7,500 جنيه من الرسوم إذا دفعت عربون الرسوم قبل 31 آذار 2027.
- خصم 5,000 جنيه إذا دفعت العربون قبل 31 أيار 2027.

ملاحظة: الجامعة ممكن توقف عرض المنحة للمتقدمين الجدد بأي وقت، فبكّر.

آخر موعد: 31 آذار 2027 (لخصم 7,500) و31 أيار 2027 (لخصم 5,000)، الساعة 11:59 بالليل بتوقيت بريطانيا.',
  'منح دراسية',
  'University of Birmingham',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-03-31',
  '31 مارس 2027 (خصم 7,500) / 31 مايو 2027 (خصم 5,000)',
  false, false, true,
  'https://www.birmingham.ac.uk/study/campaigns/125-intl-scholarships',
  'https://www.birmingham.ac.uk/study/campaigns/125-intl-scholarships',
  'University of Birmingham', 'https://www.birmingham.ac.uk/study/campaigns/125-intl-scholarships',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'birmingham-125-international-masters-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'birmingham-125-international-masters-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat union all select 'الإمارات') n
where o.slug = 'birmingham-125-international-masters-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- kcl-hans-rausing-history-science-phd-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'kcl-hans-rausing-history-science-phd-2027',
  'منح هانز راوزنغ الكاملة لدكتوراه تاريخ العلوم والتكنولوجيا بكينغز كوليدج لندن (2027)',
  true,
  'منحتين بتغطي الرسوم كاملة مع راتب بمستوى AHRC ومخصص بحث، لـ MA+PhD أو PhD بتاريخ العلوم. مفتوحة للكل. آخر موعد 16 نيسان 2027.',
  'كينغز كوليدج لندن (King''s College London) بتقدّم منحتين Hans Rausing لدراسة تاريخ العلوم و/أو التكنولوجيا، بدءًا من خريف 2027.

مين بقدر يقدّم؟
- الطلاب الدوليين والأوروبيين والبريطانيين، بدون قيود جنسية.
- المسار: ماجستير + دكتوراه (1+3 سنين) أو دكتوراه بس (3 سنين).
- لازم يكون أحد المشرفين المحتملين من مركز تاريخ العلوم والتكنولوجيا والطب (CHoSTM). مواضيع تاريخ الطب البحتة عادة مش مقبولة.

شو بتغطي؟
- رسوم الدراسة كاملة.
- راتب معيشة بمستوى منح مجلس أبحاث الفنون والعلوم الإنسانية البريطاني (AHRC).
- مخصص للبحث.
- ما بتغطي تكاليف الفيزا ولا دورات اللغة التحضيرية.

كيف تقدّم؟
- قدّم على History Research MPhil/PhD أو الماجستير المرتبط فيه من خلال King''s Apply، وأرسل طلب المنحة حسب صفحتها.

آخر موعد: 16 نيسان 2027 الساعة 11:59 بالليل (GMT+1).',
  'منح دراسية',
  'King''s College London',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-04-16',
  '16 أبريل 2027',
  false, false, true,
  'https://www.kcl.ac.uk/study/funding/funding-opportunities/hans-rausing-scholarships',
  'https://www.kcl.ac.uk/study/funding/funding-opportunities/hans-rausing-scholarships',
  'King''s College London', 'https://www.kcl.ac.uk/study/funding/funding-opportunities/hans-rausing-scholarships',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'kcl-hans-rausing-history-science-phd-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'kcl-hans-rausing-history-science-phd-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'kcl-hans-rausing-history-science-phd-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- sheffield-gems-scholarship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'sheffield-gems-scholarship-2027',
  'منحة GEMS لطلاب مدارس جيمس بالإمارات وقطر ومصر للبكالوريوس بجامعة شيفيلد (2027)',
  true,
  'خصم لحد 17,500 جنيه على البكالوريوس (10,000 بأول سنة) لطلاب مدارس GEMS. آخر موعد 2 نيسان 2027.',
  'جامعة شيفيلد (University of Sheffield) بتقدّم منحة لطلاب مدارس GEMS (جيمس للتعليم) بالإمارات وقطر ومصر اللي رح يبلشوا البكالوريوس أيلول 2027.

مين بقدر يقدّم؟
- طالب حاليًا بمدرسة من مدارس GEMS وقت التقديم.
- بتدفع رسوم الطلاب الدوليين ومموّل نفسك.
- معك عرض قبول بكالوريوس من شيفيلد (ما عدا الطب وطب الأسنان).

شو بتغطي؟
- خصم من الرسوم لحد 17,500 جنيه: 10,000 بأول سنة و2,500 بكل سنة بعدها إذا حققت شروط النجاح. ما في بديل نقدي.

المواعيد:
- آخر موعد للتقديم: الجمعة 2 نيسان 2027 الساعة 4 العصر (بريطانيا).
- النتائج: قبل 23 نيسان 2027.
- قبول المنحة: قبل 7 أيار 2027، واختيار شيفيلد كخيار أول قبل 2 حزيران 2027.',
  'منح دراسية',
  'University of Sheffield',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-02',
  '2 أبريل 2027',
  false, false, true,
  'https://sheffield.ac.uk/international/fees-and-funding/scholarships/undergraduate/gems-scholarship-2027',
  'https://sheffield.ac.uk/international/fees-and-funding/scholarships/undergraduate/gems-scholarship-2027',
  'University of Sheffield', 'https://sheffield.ac.uk/international/fees-and-funding/scholarships/undergraduate/gems-scholarship-2027',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'sheffield-gems-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'sheffield-gems-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'الإمارات' as nat union all select 'قطر' union all select 'مصر') n
where o.slug = 'sheffield-gems-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- southampton-fah-global-talent-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'southampton-fah-global-talent-2027',
  'منحة عميد كلية الآداب والعلوم الإنسانية للمواهب العالمية بجامعة ساوثهامبتون (ماجستير 2027)',
  true,
  '5 منح بخصم 10,000 جنيه من رسوم ماجستير الآداب والعلوم الإنسانية، وكل الدول العربية مؤهلة. آخر موعد 30 نيسان 2027.',
  'جامعة ساوثهامبتون (University of Southampton) بتقدّم لحد 5 منح Dean''s Global Talent لطلاب الماجستير الدوليين بكلية الآداب والعلوم الإنسانية.

مين بقدر يقدّم؟
- مقيم بشكل دائم بدولة مؤهلة، والقائمة فيها كل الدول العربية.
- مموّل نفسك وبتدفع رسوم الطلاب الدوليين.
- معك عرض قبول (مشروط أو نهائي) لماجستير تدريسي بدوام كامل لسنة بالكلية، وعلاماتك أعلى من شروط القبول.
- مش مشمول: الدبلومات والشهادات، الدكتوراه، التعليم عن بعد، فروع ماليزيا ودلهي.

شو بتغطي؟
- خصم 10,000 جنيه من رسوم الدراسة.

آخر موعد: 30 نيسان 2027 الساعة 5 العصر بتوقيت بريطانيا، وما بيقبلوا طلبات متأخرة.',
  'منح دراسية',
  'University of Southampton',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-30',
  '30 أبريل 2027',
  false, false, true,
  'https://www.southampton.ac.uk/study/fees-funding/scholarships/arts-humanities-deans-global',
  'https://www.southampton.ac.uk/study/fees-funding/scholarships/arts-humanities-deans-global',
  'University of Southampton', 'https://www.southampton.ac.uk/study/fees-funding/scholarships/arts-humanities-deans-global',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'southampton-fah-global-talent-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'southampton-fah-global-talent-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'southampton-fah-global-talent-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- sheffield-ncuk-merit-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'sheffield-ncuk-merit-2027',
  'منحة NCUK للتميّز لطلاب السنة التأسيسية الدولية للبكالوريوس بجامعة شيفيلد (2027)',
  true,
  'خصم لحد 17,500 جنيه على البكالوريوس لطلاب برنامج NCUK التأسيسي حول العالم. آخر موعد 23 نيسان 2027.',
  'جامعة شيفيلد بتقدّم منحة NCUK Merit للطلاب اللي بيدرسوا حاليًا السنة التأسيسية الدولية من NCUK (International Foundation Year)، للبكالوريوس اللي بيبلش أيلول 2027.

مين بقدر يقدّم؟
- طالب حاليًا ببرنامج NCUK International Foundation Year (أو داخل عن طريق NCUK International Year One).
- بتدفع رسوم الطلاب الدوليين ومش مبتعث.
- الطب وطب الأسنان مش مشمولين.

شو بتغطي؟
- خصم لحد 17,500 جنيه: 10,000 بأول سنة و2,500 بكل سنة بعدها حسب النجاح. ما في بديل نقدي والمنحة ما بتتأجّل.

آخر موعد: الجمعة 23 نيسان 2027 الساعة 1 الظهر (بريطانيا). النتائج 7 أيار 2027.',
  'منح دراسية',
  'University of Sheffield',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-23',
  '23 أبريل 2027',
  false, false, true,
  'https://sheffield.ac.uk/international/fees-and-funding/scholarships/undergraduate/ncuk-merit-scholarship-2027',
  'https://sheffield.ac.uk/international/fees-and-funding/scholarships/undergraduate/ncuk-merit-scholarship-2027',
  'University of Sheffield', 'https://sheffield.ac.uk/international/fees-and-funding/scholarships/undergraduate/ncuk-merit-scholarship-2027',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'sheffield-ncuk-merit-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'sheffield-ncuk-merit-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'sheffield-ncuk-merit-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- southampton-medicine-global-talent-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'southampton-medicine-global-talent-2027',
  'منحة عميد كلية الطب للمواهب العالمية بجامعة ساوثهامبتون (ماجستير 2027)',
  true,
  '5 منح بخصم 10,000 جنيه من رسوم ماجستير كلية الطب، والدول العربية مؤهلة. الجولة الثانية لحد 16 نيسان 2027.',
  'جامعة ساوثهامبتون بتقدّم لحد 5 منح Dean''s Global Talent لطلاب الماجستير الدوليين بكلية الطب (جولتين: 2 بالأولى و3 بالثانية).

مين بقدر يقدّم؟
- مقيم بشكل دائم بدولة مؤهلة، والقائمة فيها دول عربية مثل مصر والسعودية والإمارات وقطر والأردن والمغرب واليمن.
- مموّل نفسك وبتدفع رسوم الطلاب الدوليين.
- معك عرض قبول لماجستير تدريسي بدوام كامل لسنة بكلية الطب، وعلاماتك أعلى من شروط القبول.
- بتقدّم بجولة وحدة بس.

شو بتغطي؟
- خصم 10,000 جنيه من رسوم الدراسة.

المواعيد (5 العصر بتوقيت بريطانيا):
- الجولة الأولى: 8 كانون الثاني 2027.
- الجولة الثانية: 16 نيسان 2027.',
  'منح دراسية',
  'University of Southampton',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-16',
  '16 أبريل 2027 (الجولة الثانية)',
  false, false, true,
  'https://www.southampton.ac.uk/study/fees-funding/scholarships/medicine-deans-global',
  'https://www.southampton.ac.uk/study/fees-funding/scholarships/medicine-deans-global',
  'University of Southampton', 'https://www.southampton.ac.uk/study/fees-funding/scholarships/medicine-deans-global',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'southampton-medicine-global-talent-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'southampton-medicine-global-talent-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'southampton-medicine-global-talent-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- southampton-mba-deans-global-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'southampton-mba-deans-global-2027',
  'منح العميد العالمية لماجستير إدارة الأعمال MBA بجامعة ساوثهامبتون (2027)',
  true,
  'لحد 11 منحة بخصم 17,000 لـ 25,000 جنيه من رسوم الـ MBA، وكل الدول العربية مؤهلة. الجولة الثانية 1 آذار 2027.',
  'كلية ساوثهامبتون لإدارة الأعمال (Southampton Business School) بتقدّم لحد 11 منحة Dean''s Global لبرنامج الـ MBA بدوام كامل.

مين بقدر يقدّم؟
- مقيم بشكل دائم بدولة مؤهلة، والقائمة فيها كل الدول العربية.
- مموّل نفسك.
- معك عرض قبول (مشروط أو نهائي) لبرنامج MBA بدوام كامل بالحرم، وعلاماتك أعلى من شروط القبول.
- بتنجح بمقابلة عن تميّزك بمجال الأعمال.

شو بتغطي؟
- الجولة الثانية: 5 منح بخصم 20,000 جنيه.
- الجولة الثالثة: 3 منح بخصم 17,000 جنيه.
(الجولة الأولى بـ 25,000 سكّرت 28 تشرين الثاني 2026.)

المواعيد (5 العصر بتوقيت بريطانيا):
- الجولة الثانية: 1 آذار 2027 (النتائج 19 آذار).
- الجولة الثالثة: 29 أيار 2027 (النتائج 18 حزيران).',
  'منح دراسية',
  'University of Southampton',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-03-01',
  '1 مارس 2027 (الجولة الثانية) / 29 مايو 2027 (الجولة الثالثة)',
  false, false, true,
  'https://www.southampton.ac.uk/study/fees-funding/scholarships/southampton-business-school-deans-global-mba',
  'https://www.southampton.ac.uk/study/fees-funding/scholarships/southampton-business-school-deans-global-mba',
  'University of Southampton', 'https://www.southampton.ac.uk/study/fees-funding/scholarships/southampton-business-school-deans-global-mba',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'southampton-mba-deans-global-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'southampton-mba-deans-global-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'southampton-mba-deans-global-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- southampton-adult-nursing-global-talent-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'southampton-adult-nursing-global-talent-2027',
  'منحة المواهب العالمية لدراسة التمريض (البالغين) بجامعة ساوثهامبتون للطلاب الدوليين',
  true,
  'خصم تلقائي 5,000 جنيه بكل سنة من رسوم بكالوريوس أو ماجستير التمريض للبالغين، وكل الدول العربية مؤهلة. بدون موعد منفصل.',
  'جامعة ساوثهامبتون بتقدّم منحة Global Talent in Adult Nursing للطلاب الدوليين اللي بيدرسوا تمريض البالغين.

مين بقدر يقدّم؟
- مقيم بشكل دائم بدولة مؤهلة، والقائمة فيها كل الدول العربية.
- مموّل نفسك وبتدفع رسوم الطلاب الدوليين.
- معك عرض قبول (مشروط أو نهائي) لـ BSc Nursing (Adult) أو MSc Nursing: Adult.
- للبكالوريوس: BBC بالـ A level أو ما يعادلها. للماجستير: تحقق شرط القبول الأكاديمي.

شو بتغطي؟
- خصم 5,000 جنيه من الرسوم بكل سنة دراسة: لحد 3 سنين للبكالوريوس وسنتين للماجستير.

كيف تقدّم؟
- المنحة تلقائية، ما في طلب منفصل. بس قدّم على البرنامج قبل موعد إغلاقه.

آخر موعد: ما في موعد خاص بالمنحة، قدّم على البرنامج قبل ما يسكّر.',
  'منح دراسية',
  'University of Southampton',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع عرض القبول (قبل إغلاق التقديم على البرنامج)',
  true, false, true,
  'https://www.southampton.ac.uk/study/fees-funding/scholarships/global-talent-adult-nursing',
  'https://www.southampton.ac.uk/study/fees-funding/scholarships/global-talent-adult-nursing',
  'University of Southampton', 'https://www.southampton.ac.uk/study/fees-funding/scholarships/global-talent-adult-nursing',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'southampton-adult-nursing-global-talent-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'southampton-adult-nursing-global-talent-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'southampton-adult-nursing-global-talent-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- newcastle-au-international-excellence-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'newcastle-au-international-excellence-2027',
  'منحة التميّز الدولية بجامعة نيوكاسل الأسترالية: خصم 20% من الرسوم (2027)',
  true,
  'خصم 20% من رسوم البكالوريوس أو الماجستير التدريسي للطلاب الدوليين، بتنحسب تلقائيًا مع طلب القبول. من الفصل الأول 2027.',
  'جامعة نيوكاسل (University of Newcastle) بأستراليا عندها منحة International Excellence Scholarship للطلاب الدوليين اللي بيبلشوا من الفصل الأول (Trimester 1) 2027 وبعده.

مين بقدر يقدّم؟
- طالب دولي (مش أسترالي ولا نيوزيلندي ولا مقيم دائم) بيدفع الرسوم كاملة.
- بيبلش بكالوريوس أو ماجستير تدريسي مسجّل CRICOS بحرم أسترالي.
- مش مشمول: الدكتوراه والماجستير البحثي، الدبلومات والشهادات المنفصلة، المبتعثين، حاملي منحة Australia Awards، والبرامج أونلاين أو برّا أستراليا، وبعض البرامج بالملحق.

شو بتغطي؟
- خصم 20% من الرسوم السنوية (القيمة بتختلف حسب البرنامج).

كيف تقدّم؟
- ما في طلب منفصل: الجامعة بتقيّمك تلقائيًا لما تقدّم على القبول.

آخر موعد: ما في موعد خاص بالمنحة، بتنطبق على كل دفعات 2027.',
  'منح دراسية',
  'University of Newcastle (Australia)',
  'أستراليا',
  'PARTIALLY_FUNDED',
  null,
  'تلقائية مع طلب القبول (دخول 2027)',
  true, false, true,
  'https://www.newcastle.edu.au/__data/assets/pdf_file/0014/1136300/UNI_053-International-Excellence-Scholarship-2027-T-and-Cs-15122026.pdf',
  'https://www.newcastle.edu.au/__data/assets/pdf_file/0014/1136300/UNI_053-International-Excellence-Scholarship-2027-T-and-Cs-15122026.pdf',
  'University of Newcastle (Australia)', 'https://www.newcastle.edu.au/__data/assets/pdf_file/0014/1136300/UNI_053-International-Excellence-Scholarship-2027-T-and-Cs-15122026.pdf',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'newcastle-au-international-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير') d
where o.slug = 'newcastle-au-international-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'newcastle-au-international-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- glasgow-pg-sport-excellence-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'glasgow-pg-sport-excellence-2027',
  'منحة التميّز الرياضي لطلاب الماجستير الدوليين بجامعة غلاسكو (أيلول 2027)',
  true,
  'خصم 5,000 جنيه من رسوم الماجستير وعضوية ببرنامج الرياضة الاحترافية للرياضيين المتميزين. آخر موعد 1 حزيران 2027.',
  'جامعة غلاسكو بتقدّم منحتين World Changers Postgraduate Sport Excellence للرياضيين المتميزين اللي بيدرسوا ماجستير لسنة بدءًا من أيلول 2027.

مين بقدر يقدّم؟
- عندك وضع رسوم دولي أو أوروبي ومن دولة مؤهلة (القائمة فيها دول عربية مثل مصر والأردن والسعودية والمغرب والإمارات وفلسطين والعراق).
- معك عرض قبول لماجستير بدوام كامل لسنة يبلش أيلول 2027.
- عندك إنجازات رياضية وإمكانية تكمل بمستوى عالي.

شو بتغطي؟
- خصم 5,000 جنيه من الرسوم.
- عضوية ببرنامج الرياضة الاحترافية بالجامعة (Performance Sport Programme).

آخر موعد: 1 حزيران 2027، والنتائج قبل 30 حزيران 2027.',
  'منح دراسية',
  'University of Glasgow',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-06-01',
  '1 يونيو 2027',
  false, false, true,
  'https://www.gla.ac.uk/scholarships/worldchangerspostgraduatesportexcellencescholarship/',
  'https://www.gla.ac.uk/scholarships/worldchangerspostgraduatesportexcellencescholarship/',
  'University of Glasgow', 'https://www.gla.ac.uk/scholarships/worldchangerspostgraduatesportexcellencescholarship/',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'glasgow-pg-sport-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'glasgow-pg-sport-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'glasgow-pg-sport-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- glasgow-ug-sport-excellence-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'glasgow-ug-sport-excellence-2027',
  'منحة التميّز الرياضي لطلاب البكالوريوس الدوليين بجامعة غلاسكو (أيلول 2027)',
  true,
  'خصم 2,000 جنيه من رسوم البكالوريوس وعضوية ببرنامج الرياضة الاحترافية للرياضيين المتميزين. آخر موعد 1 حزيران 2027.',
  'جامعة غلاسكو بتقدّم منحتين World Changers Undergraduate Sport Excellence للرياضيين المتميزين اللي بيبلشوا البكالوريوس أيلول 2027.

مين بقدر يقدّم؟
- عندك وضع رسوم دولي أو أوروبي ومن دولة مؤهلة (القائمة فيها دول عربية مثل مصر والأردن والسعودية والمغرب والإمارات).
- معك عرض قبول لبكالوريوس يبلش أيلول 2027.
- عندك إنجازات رياضية وإمكانية تكمل بمستوى عالي.

شو بتغطي؟
- خصم 2,000 جنيه من الرسوم.
- عضوية ببرنامج الرياضة الاحترافية بالجامعة.

آخر موعد: 1 حزيران 2027، والنتائج قبل 30 حزيران 2027.',
  'منح دراسية',
  'University of Glasgow',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-06-01',
  '1 يونيو 2027',
  false, false, true,
  'https://www.gla.ac.uk/scholarships/worldchangersundergraduatesportexcellencescholarship/',
  'https://www.gla.ac.uk/scholarships/worldchangersundergraduatesportexcellencescholarship/',
  'University of Glasgow', 'https://www.gla.ac.uk/scholarships/worldchangersundergraduatesportexcellencescholarship/',
  '2026-12-30 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'glasgow-ug-sport-excellence-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'glasgow-ug-sport-excellence-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'glasgow-ug-sport-excellence-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- knight-bagehot-columbia-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'knight-bagehot-columbia-2027',
  'زمالة Knight-Bagehot للصحافة الاقتصادية بجامعة كولومبيا بنيويورك (2027-2028)',
  true,
  'زمالة سنة كاملة بكولومبيا لصحفيين الاقتصاد والأعمال من كل العالم: رسوم كاملة وراتب 7,800 دولار بالشهر وتأمين صحي. آخر موعد 31 كانون الثاني 2027.',
  'زمالة Knight-Bagehot من كلية الصحافة بجامعة كولومبيا بنيويورك، لصحفيين بنص مسيرتهم المهنية بيغطّوا الاقتصاد والأعمال والمال. بتختار حوالي 10 زملاء من حول العالم كل سنة، وبيدرسوا بكولومبيا من منتصف آب لمنتصف أيار.

مين بقدر يقدّم؟
- صحفي متفرّغ أو مستقل من أي دولة.
- عندك 4 سنين خبرة على الأقل بتغطية الاقتصاد أو الأعمال أو المال.
- معك بكالوريوس أو ما يعادله، وإنجليزيتك قوية (إذا دراستك ما كانت بالإنجليزي بيطلبوا TOEFL أو IELTS).
- مستعد تعيش بنيويورك طول فترة الزمالة وما تشتغل خلالها.

شو بتغطي؟
- رسوم الدراسة كاملة بكولومبيا.
- راتب معيشة 7,800 دولار بالشهر.
- تأمين صحي وسكن جامعي مدعوم إذا متوفر.

الأوراق المطلوبة: مقالات، رسائل توصية، نماذج من شغلك، خطة دراسة، وكشف علامات الجامعة.

آخر موعد: 31 كانون الثاني 2027.',
  'زمالات',
  'Columbia Journalism School',
  'أمريكا',
  'FULLY_FUNDED',
  '2027-01-31',
  '31 يناير 2027',
  false, true, true,
  'https://journalism.columbia.edu/kb',
  'https://journalism.columbia.edu/kb-apply',
  'Columbia Journalism School', 'https://journalism.columbia.edu/kb',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'knight-bagehot-columbia-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بحث وما بعد الدكتوراه' as lvl) d
where o.slug = 'knight-bagehot-columbia-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'knight-bagehot-columbia-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- claude-ake-visiting-chair-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'claude-ake-visiting-chair-2027',
  'كرسي Claude Ake الزائر لكبار الباحثين الأفارقة بجامعة أوبسالا بالسويد (2027)',
  true,
  'إقامة بحثية 3 شهور بأوبسالا للأساتذة بالجامعات الأفريقية (ومنها جامعات شمال أفريقيا) بمجال السلام والنزاعات والديمقراطية والتنمية. آخر موعد 1 شباط 2027.',
  'كرسي Claude Ake الزائر برنامج مشترك بين معهد الشمال الأفريقي (Nordic Africa Institute) وقسم أبحاث السلام والنزاعات بجامعة أوبسالا بالسويد. بيستضيف باحثين كبار من جامعات أفريقية لمدة 3 شهور.

مين بقدر يقدّم؟
- أستاذ أو أستاذ مشارك بجامعة أفريقية (بما فيها جامعات مصر والمغرب العربي والسودان وغيرها من الدول العربية الأفريقية).
- بحثك عن الحرب والسلام وحل النزاعات أو حقوق الإنسان أو الديمقراطية أو التنمية بأفريقيا.

شو بتغطي؟
- مكافأة إقامة معفاة من الضريبة.
- دعم للسفر والسكن.
- فرصة تعطي محاضرات وتنظّم ندوات وتنضم لشبكة بحثية دولية.

كيف تقدّم: عن طريق صفحة البرنامج بموقع معهد الشمال الأفريقي (فيها دليل التقديم ونموذج الطلب).

آخر موعد: 1 شباط 2027.',
  'زمالات',
  'Nordic Africa Institute / Uppsala University',
  'السويد',
  'FULLY_FUNDED',
  '2027-02-01',
  '1 فبراير 2027',
  false, false, true,
  'https://nai.uu.se/opportunities/claudeake.html',
  'https://nai.uu.se/opportunities/claudeake.html',
  'Nordic Africa Institute / Uppsala University', 'https://nai.uu.se/opportunities/claudeake.html',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'claude-ake-visiting-chair-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بحث وما بعد الدكتوراه' as lvl) d
where o.slug = 'claude-ake-visiting-chair-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'مصر' as nat union all select 'ليبيا' union all select 'تونس' union all select 'الجزائر' union all select 'المغرب' union all select 'موريتانيا' union all select 'السودان' union all select 'الصومال' union all select 'جيبوتي' union all select 'جزر القمر') n
where o.slug = 'claude-ake-visiting-chair-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ieg-mainz-doctoral-fellowship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ieg-mainz-doctoral-fellowship-2027',
  'زمالة معهد لايبنيتز للتاريخ الأوروبي (IEG) بماينتس لطلاب الدكتوراه (أيلول 2027)',
  true,
  'راتب 1,650 يورو بالشهر لمدة 6 لـ 12 شهر بماينتس بألمانيا لطلاب دكتوراه التاريخ والتاريخ الديني اللي بيكتبوا أطروحتهم. آخر موعد 15 شباط 2027.',
  'معهد لايبنيتز للتاريخ الأوروبي (IEG) بمدينة ماينتس بألمانيا بيقدّم زمالات لطلاب الدكتوراه من كل الجنسيات عشان يكتبوا أطروحتهم بالمعهد. هالدورة بتبلش أيلول 2027.

مين بقدر يقدّم؟
- طالب دكتوراه بالتاريخ أو التاريخ الديني أو اللاهوت التاريخي أو تخصص تاريخي قريب، ومعك ماجستير أو ما يعادله.
- صرلك أربع سنين بالكثير شغّال على الأطروحة لحد آخر موعد، ومشروعك ناضج ووصلت لمرحلة متقدمة بالمصادر.
- إنجليزيتك منيحة (لغات العمل بالمعهد ألماني وإنجليزي).

شو بتغطي؟
- 1,650 يورو بالشهر، مع إضافات للعائلة (250 يورو للشريك و400 يورو لأول طفل).
- مدة الزمالة من 6 لـ 12 شهر، ولازم تسكن بماينتس طول الفترة وتشارك بندوات المعهد الأسبوعية.

الأوراق المطلوبة: سيرة ذاتية، فهرس الأطروحة، وصف المشروع (لحد 15,000 حرف)، خطة زمنية، شهادات الجامعة، ورسالتين توصية (وحدة من المشرف) بيبعتوها مباشرة للمعهد. التقديم أونلاين عن طريق بوابة المعهد.

آخر موعد: 15 شباط 2027.',
  'زمالات',
  'Leibniz Institute of European History (IEG)',
  'ألمانيا',
  'PARTIALLY_FUNDED',
  '2027-02-15',
  '15 فبراير 2027',
  false, false, true,
  'https://www.ieg-mainz.de/en/fellows/fellowships/phd/',
  'https://www.ieg-mainz.de/en/fellows/fellowships/phd/',
  'Leibniz Institute of European History (IEG)', 'https://www.ieg-mainz.de/en/fellows/fellowships/phd/',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ieg-mainz-doctoral-fellowship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'ieg-mainz-doctoral-fellowship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ieg-mainz-doctoral-fellowship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- imprs-molecular-organ-biology-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'imprs-molecular-organ-biology-2027',
  'وظائف دكتوراه ممولة بمدرسة ماكس بلانك لبيولوجيا الأعضاء الجزيئية (IMPRS-MOB) بألمانيا (2027)',
  true,
  'دكتوراه ممولة بالكامل 3 سنين بمعهد ماكس بلانك لأبحاث القلب والرئة بباد ناوهايم، بالإنجليزي. آخر موعد 31 كانون الثاني 2027.',
  'مدرسة ماكس بلانك الدولية لبيولوجيا الأعضاء الجزيئية (IMPRS-MOB) بمعهد ماكس بلانك لأبحاث القلب والرئة بمدينة باد ناوهايم بألمانيا، بالتعاون مع جامعتي غيسن وفرانكفورت، فاتحة وظائف دكتوراه ممولة بالكامل.

مين بقدر يقدّم؟
- خلفية قوية بالعلوم البيولوجية أو الكيمياء الحيوية أو الطب أو الصيدلة أو مجال قريب.
- لازم يكون معك ماجستير ممتاز أو ما يعادله لحد تشرين الأول 2027 (مش شرط يكون معك وقت التقديم).
- مفتوحة لكل الجنسيات، والبرنامج بالإنجليزي.

شو بتغطي؟
- وظيفة دكتوراه ممولة بالكامل لمدة 3 سنين، مع محاضرات وورش ودورات بحثية.

كيف تقدّم: أونلاين عن طريق منصة التقديم الخاصة بالبرنامج، والبدء بموعد أقصاه تشرين الأول 2027.

آخر موعد: 31 كانون الثاني 2027.',
  'منح دراسية',
  'Max Planck Institute for Heart and Lung Research (IMPRS-MOB)',
  'ألمانيا',
  'FULLY_FUNDED',
  '2027-01-31',
  '31 يناير 2027',
  false, false, true,
  'https://www.mpg.de/27128915/international-phd-program-molecular-organ-biology-fully-funded-phd-positions',
  'https://imprs-mob.opencampus.com',
  'Max Planck Institute for Heart and Lung Research (IMPRS-MOB)', 'https://www.mpg.de/27128915/international-phd-program-molecular-organ-biology-fully-funded-phd-positions',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'imprs-molecular-organ-biology-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'imprs-molecular-organ-biology-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'imprs-molecular-organ-biology-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- imprs-cellular-biophysics-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'imprs-cellular-biophysics-2027',
  'وظائف دكتوراه ممولة بمدرسة ماكس بلانك للفيزياء الحيوية الخلوية (IMPRS-CBP) بألمانيا (2027)',
  true,
  'دكتوراه ممولة بالكامل بمدرسة ماكس بلانك الدولية للفيزياء الحيوية الخلوية. آخر موعد 25 كانون الثاني 2027 (رسائل التوصية لحد 29 كانون الثاني).',
  'مدرسة ماكس بلانك الدولية للفيزياء الحيوية الخلوية (IMPRS on Cellular Biophysics) بألمانيا فاتحة دورة تقديم جديدة على وظائف دكتوراه ممولة بالكامل.

مين بقدر يقدّم؟
- خريجين ماجستير بخلفية أكاديمية قوية ومهتمين بالفيزياء الحيوية الخلوية (فيزياء، كيمياء، بيولوجيا، علوم حاسوب ومجالات قريبة).
- مفتوحة للطلاب الدوليين من كل الجنسيات.

شو بتغطي؟
- وظيفة دكتوراه ممولة بالكامل مع ظروف عمل ممتازة وتدريب منظّم.

كيف تقدّم: أونلاين عن طريق بوابة التقديم بموقع البرنامج (فتحت 4 كانون الأول 2026)، وبعدها رسائل التوصية.

آخر موعد: 25 كانون الثاني 2027، ورسائل التوصية لحد 29 كانون الثاني 2027.',
  'منح دراسية',
  'IMPRS on Cellular Biophysics (Max Planck Society)',
  'ألمانيا',
  'FULLY_FUNDED',
  '2027-01-25',
  '25 يناير 2027',
  false, false, true,
  'https://imprs-cbp.mpg.de/call-for-applications',
  'https://imprs-cbp.mpg.de/call-for-applications',
  'IMPRS on Cellular Biophysics (Max Planck Society)', 'https://imprs-cbp.mpg.de/call-for-applications',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'imprs-cellular-biophysics-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'دكتوراه' as lvl) d
where o.slug = 'imprs-cellular-biophysics-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'imprs-cellular-biophysics-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- dut-csc-high-level-postgraduate-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'dut-csc-high-level-postgraduate-2027',
  'منحة الحكومة الصينية للدراسات العليا بجامعة داليان للتكنولوجيا (أيلول 2027)',
  true,
  'ماجستير ودكتوراه بجامعة داليان للتكنولوجيا: إعفاء من الرسوم وسكن مجاني وراتب 3,000 لـ 3,500 يوان بالشهر وتأمين صحي. آخر موعد 15 شباط 2027.',
  'جامعة داليان للتكنولوجيا (DUT) بالصين بتستقبل طلبات منحة الحكومة الصينية (برنامج الدراسات العليا عالي المستوى وبرنامج طريق الحرير) للدفعة اللي بتبلش أيلول 2027.

مين بقدر يقدّم؟
- مش مواطن صيني وصحتك منيحة.
- للماجستير: معك بكالوريوس وعمرك أقل من 35 سنة. للدكتوراه: معك ماجستير وعمرك أقل من 40 سنة.
- اللغة: HSK حسب التخصص للبرامج بالصيني، أو TOEFL 80 أو IELTS 5.5 أو Duolingo 100 للبرامج بالإنجليزي.

شو بتغطي؟
- إعفاء من رسوم الدراسة وسكن مجاني بالجامعة.
- راتب شهري 3,000 يوان للماجستير و3,500 يوان للدكتوراه.
- تأمين صحي. (تذكرة السفر الدولية على حسابك.)

كيف تقدّم:
1. قدّم على نظام CSC بموقع campuschina.org واختار رقم الوكالة 10141.
2. قدّم كمان على نظام الجامعة iso.dlut.edu.cn واختار مشروع المنحة.
3. ارفع الأوراق: الشهادات والعلامات المصدّقة، خطة دراسة، رسالتين توصية، الفحص الطبي.

آخر موعد: 15 شباط 2027.',
  'منح دراسية',
  'Dalian University of Technology',
  'الصين',
  'FULLY_FUNDED',
  '2027-02-15',
  '15 فبراير 2027',
  false, false, true,
  'https://sie.dlut.edu.cn/English/Scholarship1/CSC_Scholarship/Chinese_University_Program.htm',
  'https://sie.dlut.edu.cn/English/Scholarship1/CSC_Scholarship/Chinese_University_Program.htm',
  'Dalian University of Technology', 'https://sie.dlut.edu.cn/English/Scholarship1/CSC_Scholarship/Chinese_University_Program.htm',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'dut-csc-high-level-postgraduate-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'dut-csc-high-level-postgraduate-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'dut-csc-high-level-postgraduate-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- swu-csc-high-level-postgraduate-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'swu-csc-high-level-postgraduate-2027',
  'منحة الحكومة الصينية للدراسات العليا بجامعة الجنوب الغربي (SWU) بتشونغتشينغ (أيلول 2027)',
  true,
  'ماجستير ودكتوراه بجامعة الجنوب الغربي بالصين: إعفاء من الرسوم وسكن وراتب 3,000 لـ 3,500 يوان بالشهر وتأمين. آخر موعد 15 شباط 2027.',
  'جامعة الجنوب الغربي (Southwest University) بمدينة تشونغتشينغ بالصين بتستقبل طلبات منحة الحكومة الصينية - برنامج الدراسات العليا عالي المستوى، للدفعة اللي بتبلش أيلول 2027.

مين بقدر يقدّم؟
- مش مواطن صيني وصحتك منيحة.
- للماجستير: معك بكالوريوس 4 سنين وعمرك أقل من 35 سنة بـ 1 أيلول 2027. للدكتوراه: معك ماجستير وعمرك أقل من 40 سنة.
- معدلك التراكمي 3.3 من 4 على الأقل (حوالي 83 من 100).
- اللغة: HSK 5 (180 علامة) للبرامج بالصيني، أو للبرامج بالإنجليزي TOEFL 80 أو IELTS 6.0 للماجستير وTOEFL 85 أو IELTS 6.5 للدكتوراه.

شو بتغطي؟
- إعفاء من الرسوم وسكن مجاني بالحرم الجامعي.
- راتب شهري 3,000 يوان للماجستير و3,500 يوان للدكتوراه.
- تأمين صحي للطلاب الدوليين.

آخر موعد: 15 شباط 2027.',
  'منح دراسية',
  'Southwest University',
  'الصين',
  'FULLY_FUNDED',
  '2027-02-15',
  '15 فبراير 2027',
  false, false, true,
  'https://gjxy.swu.edu.cn/info/1036/1363.htm',
  'https://gjxy.swu.edu.cn/info/1036/1363.htm',
  'Southwest University', 'https://gjxy.swu.edu.cn/info/1036/1363.htm',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'swu-csc-high-level-postgraduate-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'swu-csc-high-level-postgraduate-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'swu-csc-high-level-postgraduate-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- zjnu-csc-high-level-postgraduate-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'zjnu-csc-high-level-postgraduate-2027',
  'منحة الحكومة الصينية للدراسات العليا بجامعة تشجيانغ للمعلمين (ZJNU) (2027)',
  true,
  'منحة الحكومة الصينية (النوع B) للماجستير والدكتوراه بجامعة تشجيانغ للمعلمين. آخر موعد 20 شباط 2027.',
  'جامعة تشجيانغ للمعلمين (Zhejiang Normal University) بالصين بتستقبل طلبات منحة الحكومة الصينية - برنامج الدراسات العليا عالي المستوى (النوع B) للماجستير والدكتوراه.

مين بقدر يقدّم؟
- مش مواطن صيني ومعك جواز سفر ساري، وصحتك منيحة وما عليك سوابق.
- للماجستير: معك بكالوريوس وعمرك 35 أو أقل. للدكتوراه: معك ماجستير وعمرك 40 أو أقل.
- علاماتك ممتازة وبتحقق شروط اللغة للبرنامج.

شو بتغطي؟
- منحة الحكومة الصينية حسب قواعد CSC للبرنامج.

كيف تقدّم: قدّم على موقع campuschina.org تحت النوع B واكتب رقم الوكالة الخاص بالجامعة 10345، وكمل باقي الخطوات حسب صفحة الجامعة.

آخر موعد: 20 شباط 2027.',
  'منح دراسية',
  'Zhejiang Normal University',
  'الصين',
  'FULLY_FUNDED',
  '2027-02-20',
  '20 فبراير 2027',
  false, false, true,
  'https://iso.zjnu.edu.cn/2018/0518/c19187a517278/page.htm',
  'https://iso.zjnu.edu.cn/2018/0518/c19187a517278/page.htm',
  'Zhejiang Normal University', 'https://iso.zjnu.edu.cn/2018/0518/c19187a517278/page.htm',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'zjnu-csc-high-level-postgraduate-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'zjnu-csc-high-level-postgraduate-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'zjnu-csc-high-level-postgraduate-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- nenu-csc-high-level-postgraduate-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'nenu-csc-high-level-postgraduate-2027',
  'منحة الحكومة الصينية للدراسات العليا بجامعة الشمال الشرقي للمعلمين (NENU) (2027-2028)',
  true,
  'ماجستير ودكتوراه بجامعة الشمال الشرقي للمعلمين بالصين: إعفاء من الرسوم والسكن وراتب 3,000 لـ 3,500 يوان بالشهر وتأمين. آخر موعد 28 شباط 2027.',
  'جامعة الشمال الشرقي للمعلمين (Northeast Normal University) بمدينة تشانغتشون بالصين بتستقبل طلبات منحة الحكومة الصينية - برنامج الخريجين عالي المستوى (النوع B) للسنة الدراسية 2027-2028.

مين بقدر يقدّم؟
- مش مواطن صيني، صحتك منيحة وسجلك الأكاديمي قوي، وما معك منحة صينية ثانية بنفس الوقت.
- للماجستير: بكالوريوس وعمرك 35 أو أقل. للدكتوراه: ماجستير وعمرك 40 أو أقل.
- اللغة: HSK 5 (180 علامة) للبرامج بالصيني، أو TOEFL 80 أو IELTS 6.0 للبرامج بالإنجليزي (أو لغتك الأم إنجليزي أو شهادتك بالإنجليزي).

شو بتغطي؟
- إعفاء من الرسوم والسكن بالحرم الجامعي.
- راتب شهري 3,000 يوان للماجستير و3,500 يوان للدكتوراه.
- تأمين صحي شامل.

كيف تقدّم:
1. قدّم على نظام منحة الحكومة الصينية (النوع B) برقم الوكالة 10200.
2. قدّم على نظام الطلاب الدوليين بالجامعة (التقديم مباشر، والطلبات عن طريق الوكلاء بتنرفض).
3. الجامعة بتختار ناس لمقابلة أونلاين، وبتبعت القبول المبدئي لحد منتصف آذار 2027.

آخر موعد: 28 شباط 2027.',
  'منح دراسية',
  'Northeast Normal University',
  'الصين',
  'FULLY_FUNDED',
  '2027-02-28',
  '28 فبراير 2027',
  false, false, true,
  'https://iso.nenu.edu.cn/info/1038/3116.htm',
  'https://iso.nenu.edu.cn/info/1038/3116.htm',
  'Northeast Normal University', 'https://iso.nenu.edu.cn/info/1038/3116.htm',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'nenu-csc-high-level-postgraduate-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'nenu-csc-high-level-postgraduate-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'nenu-csc-high-level-postgraduate-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ustb-csc-high-level-postgraduate-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ustb-csc-high-level-postgraduate-2027',
  'منحة الحكومة الصينية للدراسات العليا بجامعة بكين للعلوم والتكنولوجيا (USTB) (2027)',
  true,
  'ماجستير ودكتوراه ببكين: رسوم وسكن وتأمين وراتب 3,000 لـ 3,500 يوان بالشهر. آخر موعد 10 آذار 2027.',
  'جامعة بكين للعلوم والتكنولوجيا (USTB) بتستقبل طلبات منحة الحكومة الصينية - برنامج الدراسات العليا عالي المستوى (النوع B) للدفعة 2027.

مين بقدر يقدّم؟
- مش مواطن صيني وصحتك منيحة.
- للماجستير: بكالوريوس وعمرك أقل من 35. للدكتوراه: ماجستير وعمرك أقل من 40.
- اللغة: HSK 4 على الأقل للبرامج بالصيني (وفي سنة لغة صينية لمين معه HSK 4 بس)، أو IELTS 6.0 أو TOEFL 80 للبرامج بالإنجليزي.

شو بتغطي؟
- رسوم الدراسة والسكن والتأمين الصحي.
- راتب شهري 3,000 يوان للماجستير و3,500 يوان للدكتوراه.
- المدة: ماجستير سنتين أو 3، دكتوراه 4 سنين.

كيف تقدّم: على موقع campuschina.org (النوع B) برمز الجامعة 10008، وعلى نظام التقديم بالجامعة.

آخر موعد: 10 آذار 2027 (فتح التقديم 1 تشرين الثاني 2026).',
  'منح دراسية',
  'University of Science and Technology Beijing',
  'الصين',
  'FULLY_FUNDED',
  '2027-03-10',
  '10 مارس 2027',
  false, false, true,
  'https://iscen.ustb.edu.cn/Scholarships/5ed63217f45546b486b0d5a422e8dae9.htm',
  'https://iscen.ustb.edu.cn/Scholarships/5ed63217f45546b486b0d5a422e8dae9.htm',
  'University of Science and Technology Beijing', 'https://iscen.ustb.edu.cn/Scholarships/5ed63217f45546b486b0d5a422e8dae9.htm',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ustb-csc-high-level-postgraduate-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'ustb-csc-high-level-postgraduate-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ustb-csc-high-level-postgraduate-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ustb-dingxin-scholarship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ustb-dingxin-scholarship-2027',
  'منحة Dingxin (منحة رئيس الجامعة) بجامعة بكين للعلوم والتكنولوجيا للطلاب الدوليين (2027)',
  true,
  'منحة كاملة أو جزئية للبكالوريوس والماجستير والدكتوراه بجامعة USTB ببكين. آخر موعد 30 نيسان 2027.',
  'جامعة بكين للعلوم والتكنولوجيا (USTB) بتقدّم منحة Dingxin للطلاب الدوليين الجدد (اسمها كمان منحة رئيس الجامعة) للدفعة 2027.

مين بقدر يقدّم؟
- مش مواطن صيني وصحتك منيحة.
- بكالوريوس: معك ثانوية وعمرك أقل من 30. ماجستير: بكالوريوس وعمرك أقل من 40. دكتوراه: ماجستير وعمرك أقل من 45.

شو بتغطي؟
- المنحة الكاملة: رسوم الدراسة وسكن بالحرم الجامعي وراتب معيشة وتأمين صحي شامل.
- المنحة الجزئية: جزء من هالبنود.
- المدة: 4 سنين للبكالوريوس، سنتين أو 3 للماجستير، و4 للدكتوراه، مع تقييم سنوي.

كيف تقدّم: على نظام التقديم الأونلاين بالجامعة واختار "Dingxin Scholarship"، ارفع الأوراق وادفع رسوم الطلب (ما بترجع). لطلاب الماجستير والدكتوراه الجامعة بتنصح يقدموا أول على منحة الحكومة الصينية. النتائج آخر حزيران 2027.

آخر موعد: 30 نيسان 2027.',
  'منح دراسية',
  'University of Science and Technology Beijing',
  'الصين',
  'PARTIALLY_FUNDED',
  '2027-04-30',
  '30 أبريل 2027',
  false, false, true,
  'https://iscen.ustb.edu.cn/Scholarships/8e548298098940dd95cad29151025e8e.htm',
  'https://iscen.ustb.edu.cn/Scholarships/8e548298098940dd95cad29151025e8e.htm',
  'University of Science and Technology Beijing', 'https://iscen.ustb.edu.cn/Scholarships/8e548298098940dd95cad29151025e8e.htm',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ustb-dingxin-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير' union all select 'دكتوراه') d
where o.slug = 'ustb-dingxin-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ustb-dingxin-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- ustb-beijing-government-scholarship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'ustb-beijing-government-scholarship-2027',
  'منحة حكومة بكين للطلاب الدوليين بجامعة بكين للعلوم والتكنولوجيا (2027)',
  true,
  'إعفاء من رسوم الدراسة والسكن للطلاب الدوليين الجدد بجامعة USTB (بكالوريوس وماجستير ودكتوراه). آخر موعد 15 حزيران 2027.',
  'منحة حكومة بكين (Beijing Government Scholarship) للطلاب الدوليين بجامعة بكين للعلوم والتكنولوجيا (USTB)، للطلاب الجدد بسنة 2027.

مين بقدر يقدّم؟
- مش مواطن صيني، صحتك منيحة وسلوكك جيد، وما معك منحة صينية ثانية.
- العمر وقت التسجيل: أقل من 25 للبكالوريوس، أقل من 35 للماجستير، وأقل من 40 للدكتوراه.
- اللغة: HSK 4 للبكالوريوس بالصيني وHSK 5 للماجستير والدكتوراه بالصيني، أو إثبات إنجليزي للبرامج بالإنجليزي.
- معدل 80 أو 3.0 على الأقل (والفئة A بدها معدل أعلى وجامعة من أفضل 500).

شو بتغطي؟
- إعفاء من رسوم الدراسة.
- إعفاء من رسوم السكن.

كيف تقدّم: وانت عم تقدّم على القبول بنظام الجامعة اختار منحة حكومة بكين وكمّل الطلب، وارفع الشهادات والعلامات وشهادة اللغة.

آخر موعد: 15 حزيران 2027 (فتح التقديم 1 تشرين الثاني 2026).',
  'منح دراسية',
  'University of Science and Technology Beijing',
  'الصين',
  'PARTIALLY_FUNDED',
  '2027-06-15',
  '15 يونيو 2027',
  false, false, true,
  'https://iscen.ustb.edu.cn/Scholarships/a0fb629a65364d9c8e59c87a5df59ce1.htm',
  'https://iscen.ustb.edu.cn/Scholarships/a0fb629a65364d9c8e59c87a5df59ce1.htm',
  'University of Science and Technology Beijing', 'https://iscen.ustb.edu.cn/Scholarships/a0fb629a65364d9c8e59c87a5df59ce1.htm',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'ustb-beijing-government-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl union all select 'ماجستير' union all select 'دكتوراه') d
where o.slug = 'ustb-beijing-government-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'ustb-beijing-government-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- birmingham-arts-humanities-intl-ug-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'birmingham-arts-humanities-intl-ug-2027',
  'منحة الآداب والعلوم الإنسانية للطلاب الدوليين بجامعة برمنغهام (بكالوريوس أيلول 2027)',
  true,
  'خصم 3,000 جنيه من رسوم سنة أولى بكالوريوس بتخصصات الآداب والإنسانيات بجامعة برمنغهام. آخر موعد 22 نيسان 2027.',
  'جامعة برمنغهام ببريطانيا بتقدّم منحة Arts and Humanities International Scholarship للطلاب الدوليين اللي رح يبلشوا بكالوريوس بتخصصات الآداب والعلوم الإنسانية بأيلول 2027.

مين بقدر يقدّم؟
- بتدفع رسوم الطلاب الدوليين (overseas) وبتموّل حالك.
- معك عرض قبول عن طريق UCAS ومختار برمنغهام كخيارك الأول (firm).
- تخصصك دوام كامل بمدارس: الإنجليزي والدراما والكتابة الإبداعية، التاريخ والثقافات، اللغات والفنون والموسيقى، الآداب الحرة، الفلسفة واللاهوت والأديان (القانون مش مشمول).

شو بتغطي؟
- خصم 3,000 جنيه من رسوم السنة الأولى.

كيف تقدّم: عبّي نموذج المنحة الأونلاين الموجود بصفحة المنح، واقبل عرض القبول لحد 30 حزيران 2027.

آخر موعد: 22 نيسان 2027.',
  'منح دراسية',
  'University of Birmingham',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-22',
  '22 أبريل 2027',
  false, false, true,
  'https://www.birmingham.ac.uk/study/scholarships-funding/college-of-arts-and-law-scholarships',
  'https://www.birmingham.ac.uk/study/scholarships-funding/college-of-arts-and-law-scholarships',
  'University of Birmingham', 'https://www.birmingham.ac.uk/study/scholarships-funding/college-of-arts-and-law-scholarships',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'birmingham-arts-humanities-intl-ug-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'birmingham-arts-humanities-intl-ug-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'birmingham-arts-humanities-intl-ug-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- birmingham-law-centenary-scholars-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'birmingham-law-centenary-scholars-2027',
  'منحة مئوية كلية الحقوق (Centenary Scholars Award) بجامعة برمنغهام لطلاب LLB الدوليين (أيلول 2027)',
  true,
  '5,000 جنيه من رسوم السنة الأولى لطلاب بكالوريوس القانون (LLB) الدوليين بجامعة برمنغهام. آخر موعد 23 نيسان 2027.',
  'كلية الحقوق بجامعة برمنغهام ببريطانيا بتقدّم منحة Centenary Scholars Award للطلاب الدوليين اللي رح يبلشوا بكالوريوس القانون (LLB) بأيلول 2027.

مين بقدر يقدّم؟
- بتدفع رسوم الطلاب الدوليين (مفتوحة لكل الدول ما عدا كندا، إلها منحة لحالها).
- قدّمت على LLB دوام كامل بحرم إدجباستون، ومعك عرض قبول ومختار برمنغهام كخيارك الأول بـ UCAS.
- بتموّل حالك ومعك مصاري للمعيشة والفيزا والسفر.

شو بتغطي؟
- 5,000 جنيه مرة وحدة من رسوم السنة الأولى.

كيف تقدّم: عبّي نموذج المنحة الأونلاين بصفحة منح LLB، واقبل عرض القبول لحد 30 حزيران 2027. النتائج آخر تموز.

آخر موعد: 23 نيسان 2027.',
  'منح دراسية',
  'University of Birmingham',
  'بريطانيا',
  'PARTIALLY_FUNDED',
  '2027-04-23',
  '23 أبريل 2027',
  false, false, true,
  'https://www.birmingham.ac.uk/study/scholarships-funding/llb-and-llb-for-graduates-scholarships',
  'https://www.birmingham.ac.uk/study/scholarships-funding/llb-and-llb-for-graduates-scholarships',
  'University of Birmingham', 'https://www.birmingham.ac.uk/study/scholarships-funding/llb-and-llb-for-graduates-scholarships',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'birmingham-law-centenary-scholars-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'بكالوريوس' as lvl) d
where o.slug = 'birmingham-law-centenary-scholars-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'birmingham-law-centenary-scholars-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- uq-graduate-school-scholarship-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'uq-graduate-school-scholarship-2027',
  'منحة كلية الدراسات العليا بجامعة كوينزلاند (UQGSS) للدكتوراه والماجستير البحثي (2027)',
  true,
  'راتب 40,600 دولار أسترالي بالسنة معفى من الضريبة وتأمين صحي لمدة 3.5 سنين، للطلاب المحليين والدوليين. الجولة الجاية بتسكّر 25 كانون الثاني 2027 والي بعدها 31 أيار 2027.',
  'جامعة كوينزلاند (UQ) بأستراليا بتقدّم منح Graduate School Scholarships (وبتشمل برنامج RTP الحكومي) لطلاب الدكتوراه والماجستير البحثي (MPhil)، ومفتوحة للطلاب الدوليين.

مين بقدر يقدّم؟
- طالب محلي أو دولي بيقدّم على دكتوراه أو MPhil بـ UQ.
- لازم ترشحك مدرسة أو معهد بالجامعة، وتحقق شروط القبول.

شو بتغطي؟
- راتب معيشة 40,600 دولار أسترالي بالسنة معفى من الضريبة (سعر 2027) وبيزيد كل سنة.
- تأمين صحي للطلاب الدوليين (OSHC).
- المدة 3.5 سنين مع إمكانية تمديد.

كيف تقدّم:
1. لاقي مشرف بـ UQ مناسب لمشروعك.
2. قدّم طلب اهتمام (EOI) على بوابة UQ، وبعد موافقة المشرف كمّل الطلب الكامل. ما في طلب منحة منفصل.

المواعيد: الجولة 1 بتسكّر 25 كانون الثاني 2027 والجولة 2 بتسكّر 31 أيار 2027 (الجامعة بتنصح تقدّم قبل أسبوعين على الأقل).',
  'منح دراسية',
  'The University of Queensland',
  'أستراليا',
  'FULLY_FUNDED',
  '2027-01-25',
  '25 يناير 2027 (الجولة 1) / 31 مايو 2027 (الجولة 2)',
  false, true, true,
  'https://scholarships.uq.edu.au/scholarship/graduate-school-scholarships-uqgss-%E2%80%93-includes-rtp',
  'https://scholarships.uq.edu.au/scholarship/graduate-school-scholarships-uqgss-%E2%80%93-includes-rtp',
  'The University of Queensland', 'https://scholarships.uq.edu.au/scholarship/graduate-school-scholarships-uqgss-%E2%80%93-includes-rtp',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'uq-graduate-school-scholarship-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'uq-graduate-school-scholarship-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'uq-graduate-school-scholarship-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- anu-rtp-stipend-international-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'anu-rtp-stipend-international-2027',
  'منحة RTP للدراسات العليا البحثية بالجامعة الوطنية الأسترالية (ANU) - الجولة الثانية 2027',
  true,
  'راتب 40,475 دولار أسترالي بالسنة لمدة 3.5 سنين للطلاب الدوليين بالدكتوراه والماجستير البحثي بـ ANU. آخر موعد للجولة الثانية 15 نيسان 2027.',
  'الجامعة الوطنية الأسترالية (ANU) بكانبرا بتقدّم منح Australian Government Research Training Program (RTP) Stipend لطلاب الدراسات العليا البحثية، ومفتوحة للطلاب الدوليين.

مين بقدر يقدّم؟
- طالب دولي أو محلي بيقدّم على دكتوراه أو ماجستير بحثي بـ ANU.
- الاختيار حسب التميّز الأكاديمي، ووجود مشرف ومكان متاح.

شو بتغطي؟
- راتب 40,475 دولار أسترالي بالسنة (سعر 2027)، لمدة 3.5 سنين مع إمكانية تمديد 6 شهور.
- الطلاب الدوليين بيقدروا يسترجعوا تكلفة التأمين الصحي OSHC ضمن ميزة إعفاء الرسوم.

كيف تقدّم: ما في طلب منفصل. وانت عم تقدّم على القبول، اختار "Australia: ANU - Other Scholarship" عشان تنحسب على كل المنح. لازم الطلب يكون كامل مع رسائل التوصية قبل الموعد.

آخر موعد: الجولة الثانية 15 نيسان 2027 (جولة أصغر، والبدء لحد آخر آب 2027). الجولة الرئيسية للدوليين بتسكّر 31 آب كل سنة.',
  'منح دراسية',
  'Australian National University',
  'أستراليا',
  'FULLY_FUNDED',
  '2027-04-15',
  '15 أبريل 2027',
  false, false, true,
  'https://study.anu.edu.au/scholarships/find-scholarship/australian-government-research-training-program-rtp-stipend',
  'https://study.anu.edu.au/scholarships/find-scholarship/australian-government-research-training-program-rtp-stipend',
  'Australian National University', 'https://study.anu.edu.au/scholarships/find-scholarship/australian-government-research-training-program-rtp-stipend',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'anu-rtp-stipend-international-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'anu-rtp-stipend-international-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'anu-rtp-stipend-international-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- monash-graduate-scholarship-intl-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'monash-graduate-scholarship-intl-2027',
  'منحة موناش للدراسات العليا (Monash Graduate Scholarship) للطلاب الدوليين (2027)',
  true,
  'راتب معيشة 41,100 دولار أسترالي بالسنة لطلاب الدكتوراه والماجستير البحثي بجامعة موناش. الجولة الدولية الأولى بتسكّر 28 شباط 2027.',
  'جامعة موناش بأستراليا بتقدّم منحة Monash Graduate Scholarship (MGS) لطلاب الدكتوراه والماجستير البحثي بحرمها بأستراليا، ومفتوحة للطلاب الدوليين.

مين بقدر يقدّم؟
- طالب دولي بيقدّم على دكتوراه أو ماجستير بحثي بموناش، وبيحقق شروط الاختيار التنافسية وشروط الإنجليزي.

شو بتغطي؟
- راتب معيشة 41,100 دولار أسترالي بالسنة (سعر 2027).

كيف تقدّم: قدّم على بوابة myApp مع طلب القبول. ما بتختار المنح بنفسك، كل المؤهلين بينحسبوا تلقائيًا.

المواعيد للدوليين: الجولة 1 بتسكّر 28 شباط 2027، والجولة 3 بتسكّر 31 آب 2027.',
  'منح دراسية',
  'Monash University',
  'أستراليا',
  'PARTIALLY_FUNDED',
  '2027-02-28',
  '28 فبراير 2027',
  false, false, true,
  'https://monash.edu/study/fees-scholarships/scholarships/find-a-scholarship/monash-graduate-scholarship-mgs',
  'https://monash.edu/study/fees-scholarships/scholarships/find-a-scholarship/monash-graduate-scholarship-mgs',
  'Monash University', 'https://monash.edu/study/fees-scholarships/scholarships/find-a-scholarship/monash-graduate-scholarship-mgs',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'monash-graduate-scholarship-intl-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'monash-graduate-scholarship-intl-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'monash-graduate-scholarship-intl-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- uow-hdr-international-main-round-2028
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'uow-hdr-international-main-round-2028',
  'منح الدراسات العليا البحثية بجامعة ولونغونغ (AGRTP وUPA) للطلاب الدوليين - جولة 2028',
  true,
  'منح دكتوراه وماجستير بحثي بجامعة ولونغونغ بأستراليا (راتب ورسوم) للبدء بخريف 2028. آخر موعد للدوليين 23 أيار 2027.',
  'جامعة ولونغونغ (UOW) بأستراليا فاتحة الجولة الرئيسية لمنح الدراسات العليا البحثية للبدء بفصل الخريف 2028، وبتشمل منحة الحكومة الأسترالية AGRTP ومنحة الجامعة University Postgraduate Award (UPA).

مين بقدر يقدّم؟
- طالب دولي بيقدّم على دكتوراه أو ماجستير بحثي بـ UOW للبدء بخريف 2028.

شو بتغطي؟
- راتب سنوي (الحد الأساسي بـ UOW لسنة 2027 هو 38,420 دولار أسترالي) ومخصصات معيشة.
- رسوم الدراسة.

كيف تقدّم: حسب صفحة منح الدراسات العليا بالجامعة وصفحة كل منحة. النتائج متوقعة منتصف آب 2027.

آخر موعد للطلاب الدوليين: 23 أيار 2027.',
  'منح دراسية',
  'University of Wollongong',
  'أستراليا',
  'FULLY_FUNDED',
  '2027-05-23',
  '23 مايو 2027',
  false, false, true,
  'https://www.uow.edu.au/research/grs/scholarships/index.html',
  'https://www.uow.edu.au/research/grs/scholarships/index.html',
  'University of Wollongong', 'https://www.uow.edu.au/research/grs/scholarships/index.html',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'uow-hdr-international-main-round-2028');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl union all select 'دكتوراه') d
where o.slug = 'uow-hdr-international-main-round-2028'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'uow-hdr-international-main-round-2028'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- edinburgh-burdett-fellows-mscr-nursing-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'edinburgh-burdett-fellows-mscr-nursing-2027',
  'منحة Burdett Fellows لماجستير البحث بالتمريض بجامعة إدنبرة (أيلول 2027)',
  true,
  'سنة ماجستير بحثي بالتمريض بإدنبرة مع الرسوم وراتب معيشة، ومقعد مخصص لطالب دولي. آخر موعد 19 نيسان 2027.',
  'جامعة إدنبرة ببريطانيا بتقدّم منحة Burdett Fellows Studentship لماجستير البحث بالتمريض (MSc by Research Nursing) اللي بيبلش أيلول 2027، وفي مقعد واحد للطلاب الدوليين ومقعد للطلاب البريطانيين.

مين بقدر يقدّم؟
- ممرض أو ممرضة مسجّلين، ومعك بكالوريوس تمريض بتقدير ممتاز أو جيد جدًا مرتفع (أو ما يعادله).
- قدّمت أو رح تقدّم على ماجستير البحث بالتمريض بإدنبرة.
- الطلاب الدوليين بيحتاجوا رسالة دعم من أكاديمي أو اثنين بجامعتهم أو مؤسستهم الصحية.

شو بتغطي؟
- رسوم الجامعة لسنة كاملة.
- راتب معيشة (المبلغ رح ينعلن لاحقًا).

كيف تقدّم:
1. قدّم على البرنامج عن طريق Degree Finder بموقع الجامعة.
2. بعدها قدّم طلب المنحة على نظام EUCLID مع سيرة ذاتية، مقترح بحث (2-3 صفحات)، رسالة شخصية 500 كلمة، ورسالة تغطية.
3. المرشحين بيعملوا مقابلة حوالي 30 دقيقة فيها عرض لفكرة البحث.

آخر موعد: 19 نيسان 2027.',
  'منح دراسية',
  'University of Edinburgh',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-04-19',
  '19 أبريل 2027',
  false, false, true,
  'https://health.ed.ac.uk/study/scholarships-and-funding-opportunities/the-burdett-fellows-studentship',
  'https://health.ed.ac.uk/study/scholarships-and-funding-opportunities/the-burdett-fellows-studentship',
  'University of Edinburgh', 'https://health.ed.ac.uk/study/scholarships-and-funding-opportunities/the-burdett-fellows-studentship',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'edinburgh-burdett-fellows-mscr-nursing-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'edinburgh-burdett-fellows-mscr-nursing-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'edinburgh-burdett-fellows-mscr-nursing-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);

-- kcl-burdett-fellows-nursing-2027
insert into opportunities (
  slug, title, arabic_title, short_description, description, category, organization, country,
  funding, deadline, deadline_text, always_open, featured, published, official_url, apply_url,
  source_name, source_url, last_verified_at, verified_by, created_at, updated_at, deleted, version,
  service_enabled, service_currency
)
select
  'kcl-burdett-fellows-nursing-2027',
  'منحة Burdett Fellows للممرضين والقابلات بكينغز كوليدج لندن (2027-2028)',
  true,
  'الرسوم وراتب 19,234 جنيه للطالب الدولي لماجستير سنة بالتمريض أو الرعاية التلطيفية أو البحث السريري بكينغز. آخر موعد 23 أيار 2027.',
  'كينغز كوليدج لندن (KCL) بتقدّم منحة Burdett Fellows Scholarship للممرضين والقابلات للسنة الدراسية 2027-2028، فيها منحة لطالب دولي ومنحة لطالب بريطاني.

مين بقدر يقدّم؟
- ممرض أو قابلة، بتقدّم دوام كامل على واحد من هالبرامج (سنة وحدة): MRes Clinical Research أو MSc Palliative Care أو MSc Clinical Nursing.
- مفتوحة للطلاب من بريطانيا وأوروبا ومن برّا (overseas)، ولازم تكون بلندن خلال السنة.

شو بتغطي؟
- رسوم الدراسة.
- راتب معيشة 19,234 جنيه بالسنة للطالب الدولي.

الأوراق المطلوبة: طلب القبول بالماجستير، سيرة ذاتية مع إثبات تسجيلك كممرض، رسالتين توصية، رسالة شخصية بتذكر فيها المنحة وأثرها عليك وعلى مجتمعك، وملخص لاهتماماتك البحثية. المرشحين بيعملوا مقابلة أونلاين بحزيران 2027.

آخر موعد: 23 أيار 2027.',
  'منح دراسية',
  'King''s College London',
  'بريطانيا',
  'FULLY_FUNDED',
  '2027-05-23',
  '23 مايو 2027',
  false, false, true,
  'https://www.kcl.ac.uk/study/funding/funding-opportunities/burdett-fellows-scholarship-2027-28',
  'https://www.kcl.ac.uk/study/funding/funding-opportunities/burdett-fellows-scholarship-2027-28',
  'King''s College London', 'https://www.kcl.ac.uk/study/funding/funding-opportunities/burdett-fellows-scholarship-2027-28',
  '2026-12-31 00:00:00', 'Claude (يومي)', current_timestamp(6), current_timestamp(6), false, 0,
  false, 'USD'
from dual
where not exists (select 1 from opportunities where slug = 'kcl-burdett-fellows-nursing-2027');

insert into opportunity_degree_levels (opportunity_id, degree_level)
select o.id, d.lvl from opportunities o
cross join (select 'ماجستير' as lvl) d
where o.slug = 'kcl-burdett-fellows-nursing-2027'
  and not exists (select 1 from opportunity_degree_levels x where x.opportunity_id = o.id);

insert into opportunity_nationalities (opportunity_id, nationality)
select o.id, n.nat from opportunities o
cross join (select 'ALL' as nat) n
where o.slug = 'kcl-burdett-fellows-nursing-2027'
  and not exists (select 1 from opportunity_nationalities x where x.opportunity_id = o.id);
