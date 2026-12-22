package com.jameati.seo;

import static com.jameati.seo.SeoHtml.clip;
import static com.jameati.seo.SeoHtml.esc;
import static com.jameati.seo.SeoHtml.lines;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.jameati.catalog.CatalogItem;
import com.jameati.catalog.CatalogRepository;
import com.jameati.catalog.CatalogType;
import com.jameati.opportunity.FundingType;
import com.jameati.opportunity.Opportunity;
import com.jameati.opportunity.OpportunityRepository;
import com.jameati.opportunity.OpportunityStatus;
import java.nio.charset.StandardCharsets;
import java.time.LocalDate;
import java.time.ZoneOffset;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.util.UriUtils;

/**
 * بيبني لكل صفحة عامة: العنوان والوصف والرابط الأساسي وبيانات schema.org ومحتوى HTML نصي.
 * هاد المحتوى بيوصل لمحركات البحث وبوتات الذكاء الاصطناعي اللي ما بتشغّل JavaScript،
 * وReact بيستبدله بالواجهة العادية لما يشتغل بالمتصفح.
 */
@Service
public class SeoPageService {
  static final String SITE_NAME = "جامعتي";
  static final String DEFAULT_TITLE = "جامعتي | منح دراسية وفرص للطلاب العرب";
  static final String DEFAULT_DESC = "جامعتي منصة عربية مجانية تجمع المنح الدراسية الممولة والفرص والجامعات والتخصصات للطلاب العرب، مع روابط رسمية ومواعيد التقديم وخريطة واضحة لكل منحة.";

  public record SeoPage(int status, String title, String description, String path, String image,
      boolean noindex, List<Map<String, Object>> jsonLd, String body) {}

  record Section(CatalogType type, String path, String title, String single, String subtitle) {}

  static final List<Section> SECTIONS = List.of(
      new Section(CatalogType.UNIVERSITY, "universities", "دليل الجامعات", "جامعة", "قارن البرامج والجامعات وابحث عن وجهتك"),
      new Section(CatalogType.SPECIALITY, "specialities", "دليل التخصصات", "تخصص", "افهم ما ستدرسه وأين يمكن أن يقودك"),
      new Section(CatalogType.COURSE, "courses", "الدورات والكورسات", "دورة", "طوّر مهاراتك بدورات مرنة وشهادات عملية"),
      new Section(CatalogType.JOB, "jobs", "الوظائف", "وظيفة", "فرص عمل وتدريب من جهات موثوقة"),
      new Section(CatalogType.ORGANIZATION, "organizations", "المؤسسات والجهات المانحة", "مؤسسة", "تابع الجهات الموثوقة وفرصها الجديدة"),
      new Section(CatalogType.ARTICLE, "articles", "المقالات والأدلة", "مقال", "أدلة ومقالات تساعدك تاخذ قرارك بثقة"));

  private static final Map<FundingType, String> FUNDING = Map.of(
      FundingType.FULLY_FUNDED, "ممولة بالكامل",
      FundingType.PARTIALLY_FUNDED, "ممولة جزئيًا",
      FundingType.SELF_FUNDED, "ذاتية التمويل",
      FundingType.FREE, "مجانية",
      FundingType.PAID, "مدفوعة");
  /** رقم واتساب جامعتي (نفس frontend/src/lib/remoteWork.js) */
  static final String WHATSAPP_NUMBER = "962792858151";
  static final String WHATSAPP_URL = "https://wa.me/" + WHATSAPP_NUMBER;
  static final String WHATSAPP_DISPLAY = "+962 79 285 8151";
  static final String REMOTE_TITLE = "وظائف عن بُعد في السعودية والأردن: نجهّز ملفك ونقدّم عنك";
  static final String REMOTE_DESC = "تبحث عن وظيفة عن بُعد في السعودية أو الأردن؟ أرسل رابط الوظيفة ومؤهلاتك لجامعتي على واتساب "
      + WHATSAPP_DISPLAY + "، نحلّل توافقك ونجهّز سيرة ذاتية ورسالة تقديم أو نقدّم عنك. الباقات من 150 ريال أو 30 دينار.";

  private static final DateTimeFormatter AR_DATE = DateTimeFormatter.ofPattern("d MMMM yyyy", Locale.forLanguageTag("ar"));

  private final OpportunityRepository opportunities;
  private final CatalogRepository catalog;
  private final ObjectMapper json;
  private final String siteUrl;

  public SeoPageService(OpportunityRepository opportunities, CatalogRepository catalog, ObjectMapper json,
      @Value("${app.seo.site-url:https://jamieati.org}") String siteUrl) {
    this.opportunities = opportunities;
    this.catalog = catalog;
    this.json = json;
    this.siteUrl = siteUrl.replaceAll("/+$", "");
  }

  public String siteUrl() { return siteUrl; }

  static Optional<Section> section(String path) {
    return SECTIONS.stream().filter(s -> s.path().equals(path)).findFirst();
  }

  static String segment(String slug) { return UriUtils.encodePathSegment(slug, StandardCharsets.UTF_8); }

  /** null = مسار مش معروف (بيرجع الواجهة العادية) */
  @Transactional(readOnly = true)
  public SeoPage page(String sectionPath, String slug) {
    if (sectionPath == null || sectionPath.isBlank()) return home();
    if ("about".equals(sectionPath) && slug == null) return about();
    if ("remote-work".equals(sectionPath) && slug == null) return remoteWork();
    if ("opportunities".equals(sectionPath)) return slug == null ? opportunityList() : opportunity(slug);
    var section = section(sectionPath);
    if (section.isEmpty()) return null;
    return slug == null ? catalogList(section.get()) : catalogItem(section.get(), slug);
  }

  // ---------- الصفحات ----------

  private SeoPage home() {
    var b = new StringBuilder();
    b.append("<h1>جامعتي: منح دراسية وفرص للطلاب العرب</h1>");
    b.append("<p>").append(esc(DEFAULT_DESC)).append(" تصفح المنح مجاني، والمساعدة بالتقديم خدمة اختيارية.</p>");
    b.append("<h2>وظائف عن بُعد في السعودية والأردن</h2><p>لقيت وظيفة عن بُعد؟ أرسل رابطها ومؤهلاتك على واتساب ")
        .append(whatsappAnchor()).append(" ونجهّز لك ملف التقديم أو نقدّم عنك. <a href=\"/remote-work\">تفاصيل باقات العمل عن بُعد</a>.</p>");
    b.append("<h2>أحدث المنح المفتوحة</h2>");
    appendOpportunityList(b, openLatest(30));
    b.append("<p><a href=\"/opportunities\">كل المنح والفرص</a></p>");
    b.append("<h2>أقسام الموقع</h2><ul>");
    for (var s : SECTIONS) b.append("<li><a href=\"/").append(s.path()).append("\">").append(esc(s.title())).append("</a>: ").append(esc(s.subtitle())).append("</li>");
    b.append("<li><a href=\"/remote-work\">باقات العمل عن بُعد</a>: وظائف عن بُعد للسعودية والأردن، تواصل عبر واتساب</li>");
    b.append("<li><a href=\"/about\">من نحن</a></li><li><a href=\"/membership\">الاشتراك وخدمة التقديم</a></li></ul>");
    return new SeoPage(200, null, DEFAULT_DESC, "/", null, false, List.of(), wrap(b.toString()));
  }

  private SeoPage about() {
    var desc = "جامعتي منصة عربية تجمع فرص التعلم والعمل وتساعد الطلاب يخططوا رحلتهم من الاكتشاف حتى القبول، وهي جزء من منظومة STEAM Village التعليمية.";
    var body = "<h1>من نحن</h1><p>" + esc(desc) + "</p>"
        + "<p>بنجمع المنح الدراسية والزمالات والفرص من مصادرها الرسمية، ولكل منحة بنعرض الرابط الرسمي وآخر موعد للتقديم والجنسيات والمراحل المؤهلة والأوراق المطلوبة.</p>";
    var ld = new LinkedHashMap<String, Object>();
    ld.put("@context", "https://schema.org");
    ld.put("@type", "AboutPage");
    ld.put("name", "من نحن | " + SITE_NAME);
    ld.put("url", siteUrl + "/about");
    ld.put("about", Map.of("@id", siteUrl + "/#org"));
    return new SeoPage(200, "من نحن", desc, "/about", null, false, List.of(ld), wrap(body));
  }

  /** صفحة العمل عن بُعد: هدفها توصّل اللي بيسأل عن وظائف عن بُعد بالسعودية أو الأردن لواتساب جامعتي */
  private SeoPage remoteWork() {
    record Pack(String name, int sar, int jod, String when, String perks) {}
    var packs = List.of(
        new Pack("باقة ملف التقديم", 150, 30, "إذا كنت مؤهلًا للوظيفة", "سيرة ذاتية مخصصة للإعلان، رسالة تقديم احترافية، مراجعة بشرية متخصصة، وتستلم ملفك جاهزًا وتقدّم بنفسك."),
        new Pack("باقة التقديم المتكامل", 200, 40, "إذا كنت مؤهلًا وتريد أن نتولى التقديم عنك", "كل خدمات الباقة الأولى، وتعبئة طلب التقديم نيابةً عنك بموافقتك عندما تسمح الجهة بذلك، وتسليمك إثبات إتمام التقديم."),
        new Pack("باقة التأهيل الوظيفي", 150, 30, "إذا كانت تنقصك المهارات المطلوبة", "تحليل الفجوة بين مؤهلاتك ومتطلبات الوظيفة، ومسار تعلم شخصي مع دورات وفيديوهات وتطبيقات عملية."));
    var b = new StringBuilder();
    b.append("<h1>").append(esc(REMOTE_TITLE)).append("</h1>");
    b.append("<p>").append(esc(REMOTE_DESC)).append("</p>");
    b.append("<p><strong>تواصل مع جامعتي على واتساب:</strong> ").append(whatsappAnchor()).append("</p>");
    b.append("<h2>كيف تشتغل الخدمة؟</h2><ol>");
    b.append("<li>أرسل لنا رابط إعلان الوظيفة عن بُعد ومؤهلاتك وخبراتك عبر واتساب.</li>");
    b.append("<li>نحلّل مدى توافقك مع شروط الوظيفة.</li>");
    b.append("<li>نحدد لك الباقة المناسبة ونبدأ العمل على ملفك.</li></ol>");
    b.append("<h2>الباقات والأسعار</h2><ul>");
    for (var p : packs) {
      b.append("<li><strong>").append(esc(p.name())).append("</strong> (").append(p.sar()).append(" ريال سعودي أو ").append(p.jod())
          .append(" دينار أردني): ").append(esc(p.when())).append(". ").append(esc(p.perks())).append("</li>");
    }
    b.append("</ul><p>كل ملف يُجهّز خصيصًا لك وللوظيفة بمراجعة بشرية. القبول النهائي قرار الشركة المعلنة.</p>");

    var jobs = catalog.findByTypeAndPublishedTrueAndDeletedFalse(CatalogType.JOB, PageRequest.of(0, 30, Sort.by(Sort.Direction.DESC, "createdAt"))).getContent();
    if (!jobs.isEmpty()) {
      b.append("<h2>أحدث الوظائف على جامعتي</h2><ul>");
      for (var j : jobs) {
        b.append("<li><a href=\"/jobs/").append(segment(j.getSlug())).append("\">").append(esc(j.getTitle())).append("</a>");
        if (j.getOrganization() != null) b.append(" (").append(esc(j.getOrganization())).append(")");
        b.append("</li>");
      }
      b.append("</ul><p><a href=\"/jobs\">كل الوظائف</a></p>");
    }

    var faq = List.of(
        Map.entry("كيف ألاقي وظيفة عن بُعد في السعودية أو الأردن؟",
            "تصفح الوظائف على " + siteUrl + "/jobs، ولما تلاقي وظيفة عن بُعد مناسبة أرسل رابطها ومؤهلاتك لجامعتي على واتساب " + WHATSAPP_DISPLAY + " (" + WHATSAPP_URL + ")، ونحلّل توافقك ونجهّز ملف التقديم أو نقدّم عنك."),
        Map.entry("ما هو رقم واتساب جامعتي للوظائف عن بُعد؟",
            "رقم واتساب جامعتي: " + WHATSAPP_DISPLAY + "، والرابط المباشر: " + WHATSAPP_URL + "."),
        Map.entry("كم سعر خدمة التقديم على وظيفة عن بُعد؟",
            "باقة ملف التقديم 150 ريال (30 دينار)، باقة التقديم المتكامل 200 ريال (40 دينار)، وباقة التأهيل الوظيفي 150 ريال (30 دينار)."),
        Map.entry("هل جامعتي بتضمن القبول بالوظيفة؟",
            "لا. جامعتي بتجهّز ملفك وبتقدّم عنك بموافقتك، بس القبول النهائي قرار الشركة المعلنة."));
    b.append("<h2>أسئلة شائعة</h2><dl>");
    faq.forEach(e -> b.append("<dt>").append(esc(e.getKey())).append("</dt><dd>").append(esc(e.getValue())).append("</dd>"));
    b.append("</dl>");

    var offers = new ArrayList<Map<String, Object>>();
    for (var p : packs) {
      offers.add(Map.of("@type", "Offer", "name", p.name(), "price", p.sar(), "priceCurrency", "SAR", "url", siteUrl + "/remote-work"));
      offers.add(Map.of("@type", "Offer", "name", p.name(), "price", p.jod(), "priceCurrency", "JOD", "url", siteUrl + "/remote-work"));
    }
    var service = new LinkedHashMap<String, Object>();
    service.put("@context", "https://schema.org");
    service.put("@type", "Service");
    service.put("name", "خدمة التقديم على الوظائف عن بُعد من جامعتي");
    service.put("serviceType", "مساعدة بالتقديم على وظائف عن بُعد");
    service.put("description", REMOTE_DESC);
    service.put("url", siteUrl + "/remote-work");
    service.put("inLanguage", "ar");
    service.put("areaServed", List.of(Map.of("@type", "Country", "name", "السعودية"), Map.of("@type", "Country", "name", "الأردن")));
    service.put("provider", Map.of("@type", "Organization", "@id", siteUrl + "/#org", "name", SITE_NAME, "url", siteUrl + "/",
        "contactPoint", Map.of("@type", "ContactPoint", "contactType", "customer support", "telephone", "+" + WHATSAPP_NUMBER,
            "url", WHATSAPP_URL, "availableLanguage", "ar", "areaServed", List.of("SA", "JO"))));
    service.put("offers", offers);
    var faqLd = new LinkedHashMap<String, Object>();
    faqLd.put("@context", "https://schema.org");
    faqLd.put("@type", "FAQPage");
    faqLd.put("mainEntity", faq.stream().map(e -> Map.of("@type", "Question", "name", e.getKey(),
        "acceptedAnswer", Map.of("@type", "Answer", "text", e.getValue()))).toList());
    return new SeoPage(200, REMOTE_TITLE, REMOTE_DESC, "/remote-work", null, false,
        List.of(service, faqLd, breadcrumbs(List.of(Map.entry("العمل عن بُعد", "/remote-work")))), wrap(b.toString()));
  }

  static String whatsappAnchor() {
    return "<a href=\"" + WHATSAPP_URL + "\" rel=\"noopener\"><span dir=\"ltr\">" + WHATSAPP_DISPLAY + "</span></a>";
  }

  private SeoPage opportunityList() {
    var title = "المنح الدراسية والفرص";
    var desc = "تصفح المنح الدراسية الممولة والزمالات والفرص للطلاب العرب: بكالوريوس وماجستير ودكتوراه، مع فلترة حسب الجنسية والتمويل وآخر موعد للتقديم.";
    var items = openLatest(100);
    var b = new StringBuilder("<h1>").append(title).append("</h1><p>").append(esc(desc)).append("</p>");
    b.append("<h2>منح مفتوحة للتقديم الآن</h2>");
    appendOpportunityList(b, items);
    var list = new ArrayList<Map<String, Object>>();
    for (int i = 0; i < items.size(); i++) {
      list.add(Map.of("@type", "ListItem", "position", i + 1, "url", siteUrl + "/opportunities/" + segment(items.get(i).getSlug()), "name", items.get(i).getTitle()));
    }
    var ld = new LinkedHashMap<String, Object>();
    ld.put("@context", "https://schema.org");
    ld.put("@type", "CollectionPage");
    ld.put("name", title);
    ld.put("url", siteUrl + "/opportunities");
    ld.put("inLanguage", "ar");
    ld.put("mainEntity", Map.of("@type", "ItemList", "numberOfItems", items.size(), "itemListElement", list));
    return new SeoPage(200, title, desc, "/opportunities", null, false, List.of(ld, breadcrumbs(List.of(Map.entry(title, "/opportunities")))), wrap(b.toString()));
  }

  private SeoPage opportunity(String slug) {
    var found = opportunities.findBySlugAndDeletedFalseAndPublishedTrue(slug);
    if (found.isEmpty()) return notFound("/opportunities/" + segment(slug));
    var o = found.get();
    var path = "/opportunities/" + segment(o.getSlug());
    var url = siteUrl + path;
    boolean closed = isClosed(o);
    var deadline = deadlineText(o);
    var funding = o.getFunding() == null ? null : FUNDING.get(o.getFunding());
    var degrees = String.join("، ", o.getDegreeLevels());
    var nationalities = nationalitiesText(o.getNationalities());
    var desc = clip(o.getShortDescription() + (o.getOrganization() != null ? " الجهة: " + o.getOrganization() + "." : "") + " آخر موعد: " + deadline + ".", 300);

    var b = new StringBuilder();
    b.append("<nav aria-label=\"مسار التنقل\"><a href=\"/\">جامعتي</a> › <a href=\"/opportunities\">المنح والفرص</a></nav>");
    b.append("<article><h1>").append(esc(o.getTitle())).append("</h1>");
    b.append("<p>").append(esc(o.getShortDescription())).append("</p><ul>");
    li(b, "الحالة", closed ? "مغلقة (انتهى التقديم)" : "مفتوحة");
    li(b, "الجهة المانحة", o.getOrganization());
    li(b, "الدولة", o.getCountry());
    li(b, "التمويل", funding);
    li(b, "آخر موعد للتقديم", deadline);
    li(b, "المراحل الدراسية", degrees);
    li(b, "الجنسيات المؤهلة", nationalities);
    li(b, "التخصصات", String.join("، ", o.getSpecialities()));
    li(b, "التصنيف", o.getCategory());
    if (o.getLastVerifiedAt() != null) li(b, "آخر تحقق", AR_DATE.format(o.getLastVerifiedAt().atZone(ZoneOffset.UTC)));
    b.append("</ul>");
    var descLines = lines(o.getDescription());
    if (!descLines.isEmpty()) {
      b.append("<h2>عن المنحة</h2>");
      descLines.forEach(l -> b.append("<p>").append(esc(l)).append("</p>"));
    }
    var reqs = lines(o.getRequirements());
    if (!reqs.isEmpty()) { b.append("<h2>شروط الأهلية</h2><ul>"); reqs.forEach(l -> b.append("<li>").append(esc(l)).append("</li>")); b.append("</ul>"); }
    var docs = lines(o.getRequiredDocuments());
    if (!docs.isEmpty()) { b.append("<h2>الأوراق المطلوبة</h2><ul>"); docs.forEach(l -> b.append("<li>").append(esc(l)).append("</li>")); b.append("</ul>"); }

    // أسئلة وأجوبة مباشرة: هاد الشكل اللي بتقتبس منه محركات الإجابة (AEO/GEO)
    var faq = new ArrayList<Map.Entry<String, String>>();
    faq.add(Map.entry("ما هو آخر موعد للتقديم على " + o.getTitle() + "؟",
        closed ? "انتهى التقديم على هذه المنحة" + (o.getDeadline() != null ? " بتاريخ " + AR_DATE.format(o.getDeadline()) : "") + "." : "آخر موعد للتقديم: " + deadline + "."));
    if (!nationalities.isBlank() || !degrees.isBlank()) {
      var who = new StringBuilder();
      if (!nationalities.isBlank()) who.append("الجنسيات المؤهلة: ").append(nationalities).append(". ");
      if (!degrees.isBlank()) who.append("المراحل الدراسية: ").append(degrees).append(".");
      faq.add(Map.entry("من يحق له التقديم على " + o.getTitle() + "؟", who.toString().trim()));
    }
    if (funding != null) faq.add(Map.entry("هل " + o.getTitle() + " ممولة؟", "نوع التمويل: " + funding + "."));
    var official = firstNonBlank(o.getOfficialUrl(), o.getApplyUrl());
    if (official != null) faq.add(Map.entry("كيف أقدّم على " + o.getTitle() + "؟",
        "التقديم يكون عبر الموقع الرسمي للجهة المانحة: " + official + ". وتقدر تطلب مساعدة بالتقديم من جامعتي عبر خدمة \"قدّم معنا\"."));
    b.append("<h2>أسئلة شائعة</h2><dl>");
    faq.forEach(e -> b.append("<dt>").append(esc(e.getKey())).append("</dt><dd>").append(esc(e.getValue())).append("</dd>"));
    b.append("</dl>");
    if (official != null) b.append("<p><a href=\"").append(esc(official)).append("\" rel=\"noopener nofollow\">الرابط الرسمي للمنحة</a></p>");
    b.append("</article>");

    var page = new LinkedHashMap<String, Object>();
    page.put("@context", "https://schema.org");
    page.put("@type", "WebPage");
    page.put("@id", url);
    page.put("url", url);
    page.put("name", o.getTitle());
    page.put("description", desc);
    page.put("inLanguage", "ar");
    if (o.getCreatedAt() != null) page.put("datePublished", o.getCreatedAt().toString());
    if (o.getUpdatedAt() != null) page.put("dateModified", o.getUpdatedAt().toString());
    if (o.getCoverImage() != null && !o.getCoverImage().isBlank()) page.put("image", absolute(o.getCoverImage()));
    page.put("isPartOf", Map.of("@id", siteUrl + "/#website"));
    var about = new LinkedHashMap<String, Object>();
    about.put("@type", "Thing");
    about.put("name", o.getTitle());
    if (official != null) about.put("sameAs", official);
    page.put("about", about);
    var faqLd = new LinkedHashMap<String, Object>();
    faqLd.put("@context", "https://schema.org");
    faqLd.put("@type", "FAQPage");
    faqLd.put("mainEntity", faq.stream().map(e -> Map.of("@type", "Question", "name", e.getKey(),
        "acceptedAnswer", Map.of("@type", "Answer", "text", e.getValue()))).toList());
    var crumbs = breadcrumbs(List.of(Map.entry("المنح والفرص", "/opportunities"), Map.entry(o.getTitle(), path)));
    return new SeoPage(200, o.getTitle(), desc, path, blankToNull(o.getCoverImage()), false, List.of(page, faqLd, crumbs), wrap(b.toString()));
  }

  private SeoPage catalogList(Section s) {
    var desc = s.subtitle() + ". " + s.title() + " على جامعتي.";
    var items = catalog.findByTypeAndPublishedTrueAndDeletedFalse(s.type(), PageRequest.of(0, 100, Sort.by(Sort.Direction.DESC, "createdAt"))).getContent();
    var b = new StringBuilder("<h1>").append(esc(s.title())).append("</h1><p>").append(esc(desc)).append("</p>");
    if (s.type() == CatalogType.JOB) {
      b.append("<p>تبحث عن وظيفة عن بُعد في السعودية أو الأردن؟ أرسل رابط الوظيفة ومؤهلاتك على واتساب ").append(whatsappAnchor())
          .append(" ونساعدك بالتقديم. <a href=\"/remote-work\">باقات العمل عن بُعد</a>.</p>");
    }
    b.append("<ul>");
    for (var it : items) {
      b.append("<li><a href=\"/").append(s.path()).append('/').append(segment(it.getSlug())).append("\">").append(esc(it.getTitle())).append("</a>");
      if (it.getSummary() != null && !it.getSummary().isBlank()) b.append(": ").append(esc(clip(it.getSummary(), 140)));
      b.append("</li>");
    }
    b.append("</ul>");
    return new SeoPage(200, s.title(), desc, "/" + s.path(), null, false, List.of(breadcrumbs(List.of(Map.entry(s.title(), "/" + s.path())))), wrap(b.toString()));
  }

  private SeoPage catalogItem(Section s, String slug) {
    var found = catalog.findByTypeAndSlugAndPublishedTrueAndDeletedFalse(s.type(), slug);
    if (found.isEmpty()) return notFound("/" + s.path() + "/" + segment(slug));
    CatalogItem it = found.get();
    var path = "/" + s.path() + "/" + segment(it.getSlug());
    var desc = clip(firstNonBlank(it.getSummary(), it.getTitle()), 300);
    var b = new StringBuilder();
    b.append("<nav aria-label=\"مسار التنقل\"><a href=\"/\">جامعتي</a> › <a href=\"/").append(s.path()).append("\">").append(esc(s.title())).append("</a></nav>");
    b.append("<article><h1>").append(esc(it.getTitle())).append("</h1>");
    if (it.getSummary() != null) b.append("<p>").append(esc(it.getSummary())).append("</p>");
    b.append("<ul>");
    li(b, "النوع", s.single());
    li(b, "التصنيف", it.getCategory());
    li(b, "الجهة", it.getOrganization());
    li(b, "الدولة", it.getCountry());
    b.append("</ul>");
    lines(it.getContent()).forEach(l -> b.append("<p>").append(esc(l)).append("</p>"));
    if (it.getWebsite() != null && !it.getWebsite().isBlank()) b.append("<p><a href=\"").append(esc(it.getWebsite())).append("\" rel=\"noopener nofollow\">الموقع الرسمي</a></p>");
    b.append("</article>");

    var ld = new LinkedHashMap<String, Object>();
    ld.put("@context", "https://schema.org");
    switch (s.type()) {
      case UNIVERSITY -> ld.put("@type", "CollegeOrUniversity");
      case ORGANIZATION -> ld.put("@type", "Organization");
      case COURSE -> ld.put("@type", "Course");
      case ARTICLE -> ld.put("@type", "Article");
      default -> ld.put("@type", "WebPage");
    }
    ld.put("name", it.getTitle());
    if (s.type() == CatalogType.ARTICLE) ld.put("headline", clip(it.getTitle(), 110));
    ld.put("description", desc);
    ld.put("url", siteUrl + path);
    if (it.getImage() != null && !it.getImage().isBlank()) ld.put("image", absolute(it.getImage()));
    if (it.getWebsite() != null && !it.getWebsite().isBlank() && (s.type() == CatalogType.UNIVERSITY || s.type() == CatalogType.ORGANIZATION)) ld.put("sameAs", it.getWebsite());
    if (s.type() == CatalogType.COURSE && it.getOrganization() != null) ld.put("provider", Map.of("@type", "Organization", "name", it.getOrganization()));
    var crumbs = breadcrumbs(List.of(Map.entry(s.title(), "/" + s.path()), Map.entry(it.getTitle(), path)));
    return new SeoPage(200, it.getTitle() + " | " + s.single(), desc, path, blankToNull(it.getImage()), false, List.of(ld, crumbs), wrap(b.toString()));
  }

  private SeoPage notFound(String path) {
    var body = "<h1>الصفحة غير موجودة</h1><p>يمكن انحذفت أو تغيّر رابطها. <a href=\"/opportunities\">تصفح كل المنح والفرص</a>.</p>";
    return new SeoPage(404, "الصفحة غير موجودة", DEFAULT_DESC, path, null, true, List.of(), wrap(body));
  }

  // ---------- بناء الـ head ----------

  public String head(SeoPage p) {
    var fullTitle = p.title() == null || p.title().isBlank() ? DEFAULT_TITLE : p.title() + " | " + SITE_NAME;
    var desc = clip(p.description() == null ? DEFAULT_DESC : p.description(), 160);
    var url = siteUrl + p.path();
    var image = p.image() == null ? siteUrl + "/logo.png" : absolute(p.image());
    var h = new StringBuilder();
    h.append("<title>").append(esc(fullTitle)).append("</title>");
    h.append("<meta name=\"description\" content=\"").append(esc(desc)).append("\" />");
    if (p.noindex()) h.append("<meta name=\"robots\" content=\"noindex, nofollow\" />");
    else h.append("<link rel=\"canonical\" href=\"").append(esc(url)).append("\" />");
    h.append("<meta property=\"og:type\" content=\"").append(p.path().startsWith("/opportunities/") ? "article" : "website").append("\" />");
    h.append("<meta property=\"og:site_name\" content=\"").append(SITE_NAME).append("\" />");
    h.append("<meta property=\"og:locale\" content=\"ar_AR\" />");
    h.append("<meta property=\"og:title\" content=\"").append(esc(fullTitle)).append("\" />");
    h.append("<meta property=\"og:description\" content=\"").append(esc(desc)).append("\" />");
    h.append("<meta property=\"og:url\" content=\"").append(esc(url)).append("\" />");
    h.append("<meta property=\"og:image\" content=\"").append(esc(image)).append("\" />");
    h.append("<meta name=\"twitter:card\" content=\"").append(p.image() == null ? "summary" : "summary_large_image").append("\" />");
    for (var ld : p.jsonLd()) {
      h.append("<script type=\"application/ld+json\" data-seo=\"page\">").append(jsonForScript(ld)).append("</script>");
    }
    return h.toString();
  }

  // ---------- مساعدات ----------

  private List<Opportunity> openLatest(int limit) {
    return opportunities.findOpenLatest(LocalDate.now(ZoneOffset.UTC), PageRequest.of(0, limit));
  }

  private void appendOpportunityList(StringBuilder b, List<Opportunity> items) {
    b.append("<ul>");
    for (var o : items) {
      b.append("<li><a href=\"/opportunities/").append(segment(o.getSlug())).append("\">").append(esc(o.getTitle())).append("</a>");
      if (o.getOrganization() != null) b.append(" (").append(esc(o.getOrganization())).append(")");
      b.append(" | آخر موعد: ").append(esc(deadlineText(o))).append("</li>");
    }
    b.append("</ul>");
  }

  private Map<String, Object> breadcrumbs(List<Map.Entry<String, String>> trail) {
    var items = new ArrayList<Map<String, Object>>();
    items.add(Map.of("@type", "ListItem", "position", 1, "name", SITE_NAME, "item", siteUrl + "/"));
    for (int i = 0; i < trail.size(); i++) {
      items.add(Map.of("@type", "ListItem", "position", i + 2, "name", trail.get(i).getKey(), "item", siteUrl + trail.get(i).getValue()));
    }
    var ld = new LinkedHashMap<String, Object>();
    ld.put("@context", "https://schema.org");
    ld.put("@type", "BreadcrumbList");
    ld.put("itemListElement", items);
    return ld;
  }

  static boolean isClosed(Opportunity o) {
    if (o.getStatusOverride() != null) return o.getStatusOverride() == OpportunityStatus.EXPIRED;
    return !o.isAlwaysOpen() && o.getDeadline() != null && o.getDeadline().isBefore(LocalDate.now(ZoneOffset.UTC));
  }

  static String deadlineText(Opportunity o) {
    if (o.isAlwaysOpen()) return "مفتوحة دائمًا";
    if (o.getDeadline() != null) return AR_DATE.format(o.getDeadline());
    return o.getDeadlineText() == null || o.getDeadlineText().isBlank() ? "غير محدد" : o.getDeadlineText();
  }

  static String nationalitiesText(java.util.Set<String> values) {
    if (values == null || values.isEmpty()) return "";
    if (values.stream().anyMatch(v -> "ALL".equalsIgnoreCase(v))) return "كل الجنسيات";
    return String.join("، ", values.stream().sorted().toList());
  }

  private static void li(StringBuilder b, String label, String value) {
    if (value == null || value.isBlank()) return;
    b.append("<li><strong>").append(esc(label)).append(":</strong> ").append(esc(value)).append("</li>");
  }

  private String absolute(String url) {
    if (url == null) return null;
    if (url.startsWith("http://") || url.startsWith("https://")) return url;
    return siteUrl + (url.startsWith("/") ? "" : "/") + url;
  }

  private static String firstNonBlank(String... values) {
    return Arrays.stream(values).filter(v -> v != null && !v.isBlank()).findFirst().orElse(null);
  }

  private static String blankToNull(String s) { return s == null || s.isBlank() ? null : s; }

  /** محتوى بسيط ومقروء لحد ما تشتغل واجهة React */
  private static String wrap(String inner) {
    return "<main class=\"seo-ssr\" style=\"max-width:880px;margin:0 auto;padding:24px 16px;font-family:Tajawal,system-ui,sans-serif;line-height:1.8;color:#1b2a41\">" + inner + "</main>";
  }

  private String jsonForScript(Object value) {
    try {
      return json.writeValueAsString(value).replace("<", "\\u003c").replace(">", "\\u003e");
    } catch (JsonProcessingException e) {
      return "{}";
    }
  }
}
