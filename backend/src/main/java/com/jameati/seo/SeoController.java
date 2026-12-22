package com.jameati.seo;

import static com.jameati.seo.SeoHtml.esc;

import com.jameati.catalog.CatalogRepository;
import com.jameati.catalog.CatalogType;
import com.jameati.opportunity.OpportunityRepository;
import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneOffset;
import java.util.Map;
import org.springframework.data.domain.PageRequest;
import org.springframework.http.CacheControl;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RestController;

/**
 * صفحات جاهزة لمحركات البحث والذكاء الاصطناعي. Caddy بيحوّل لهون:
 *   /، /opportunities، /opportunities/{slug}، أقسام الكتالوج وصفحاتها، /about  ←  /api/v1/public/seo/render/...
 *   /sitemap.xml و /sitemaps/*.xml و /llms-full.txt
 * إذا رجعنا 5xx (مثلًا الواجهة مش جاهزة) Caddy بيرجع index.html العادي، فالموقع ما بيوقف.
 */
@RestController
public class SeoController {
  static final int SITEMAP_PAGE = 40_000;
  private static final MediaType HTML = new MediaType("text", "html", java.nio.charset.StandardCharsets.UTF_8);
  private static final MediaType XML = new MediaType("application", "xml", java.nio.charset.StandardCharsets.UTF_8);
  private static final MediaType TEXT = new MediaType("text", "plain", java.nio.charset.StandardCharsets.UTF_8);

  private final SeoPageService pages;
  private final SeoTemplateProvider templates;
  private final OpportunityRepository opportunities;
  private final CatalogRepository catalog;

  public SeoController(SeoPageService pages, SeoTemplateProvider templates,
      OpportunityRepository opportunities, CatalogRepository catalog) {
    this.pages = pages;
    this.templates = templates;
    this.opportunities = opportunities;
    this.catalog = catalog;
  }

  @GetMapping({"/api/v1/public/seo/render", "/api/v1/public/seo/render/", "/api/v1/public/seo/render/{section}", "/api/v1/public/seo/render/{section}/{slug}"})
  ResponseEntity<String> render(@PathVariable(required = false) String section, @PathVariable(required = false) String slug) {
    var template = templates.template();
    if (template.isEmpty()) return ResponseEntity.status(HttpStatus.SERVICE_UNAVAILABLE).build();
    var page = pages.page(section, slug);
    if (page == null) return ResponseEntity.status(HttpStatus.SERVICE_UNAVAILABLE).build();
    var html = SeoHtml.inject(template.get(), pages.head(page), page.body());
    if (html == null) return ResponseEntity.status(HttpStatus.SERVICE_UNAVAILABLE).build();
    return ResponseEntity.status(page.status())
        .contentType(HTML)
        .cacheControl(CacheControl.noCache())
        // الصفحة بتحمّل خطوط Google وصور خارجية زي الواجهة العادية، فما بنطبق CSP تبع الـ API عليها
        .header("Content-Security-Policy", "frame-ancestors 'none'")
        .body(html);
  }

  @GetMapping("/api/v1/public/seo/sitemap.xml")
  @Transactional(readOnly = true)
  ResponseEntity<String> sitemapIndex() {
    var base = pages.siteUrl();
    var today = LocalDate.now(ZoneOffset.UTC).toString();
    var x = new StringBuilder("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<sitemapindex xmlns=\"http://www.sitemaps.org/schemas/sitemap/0.9\">\n");
    sitemapRef(x, base + "/sitemaps/pages.xml", today);
    long opp = opportunities.countByPublishedTrueAndDeletedFalse();
    for (int i = 0; i * (long) SITEMAP_PAGE < Math.max(opp, 1); i++) sitemapRef(x, base + "/sitemaps/opportunities-" + (i + 1) + ".xml", today);
    long cat = catalog.countByPublishedTrueAndDeletedFalse();
    for (int i = 0; i * (long) SITEMAP_PAGE < cat; i++) sitemapRef(x, base + "/sitemaps/catalog-" + (i + 1) + ".xml", today);
    x.append("</sitemapindex>\n");
    return xml(x.toString());
  }

  @GetMapping("/api/v1/public/seo/sitemaps/pages.xml")
  ResponseEntity<String> sitemapPages() {
    var base = pages.siteUrl();
    var x = urlsetStart();
    url(x, base + "/", null, "daily");
    url(x, base + "/opportunities", null, "daily");
    url(x, base + "/remote-work", null, "weekly");
    for (var s : SeoPageService.SECTIONS) url(x, base + "/" + s.path(), null, "weekly");
    for (var p : new String[] {"/about", "/membership", "/contact"}) url(x, base + p, null, "monthly");
    return xml(x.append("</urlset>\n").toString());
  }

  @GetMapping("/api/v1/public/seo/sitemaps/opportunities-{page}.xml")
  @Transactional(readOnly = true)
  ResponseEntity<String> sitemapOpportunities(@PathVariable int page) {
    if (page < 1) return ResponseEntity.notFound().build();
    var base = pages.siteUrl();
    var x = urlsetStart();
    for (var row : opportunities.findSitemapRows(PageRequest.of(page - 1, SITEMAP_PAGE))) {
      url(x, base + "/opportunities/" + SeoPageService.segment((String) row[0]), (Instant) row[1], null);
    }
    return xml(x.append("</urlset>\n").toString());
  }

  @GetMapping("/api/v1/public/seo/sitemaps/catalog-{page}.xml")
  @Transactional(readOnly = true)
  ResponseEntity<String> sitemapCatalog(@PathVariable int page) {
    if (page < 1) return ResponseEntity.notFound().build();
    var base = pages.siteUrl();
    Map<CatalogType, String> paths = new java.util.EnumMap<>(CatalogType.class);
    SeoPageService.SECTIONS.forEach(s -> paths.put(s.type(), s.path()));
    var x = urlsetStart();
    for (var row : catalog.findSitemapRows(PageRequest.of(page - 1, SITEMAP_PAGE))) {
      var path = paths.get((CatalogType) row[0]);
      if (path != null) url(x, base + "/" + path + "/" + SeoPageService.segment((String) row[1]), (Instant) row[2], null);
    }
    return xml(x.append("</urlset>\n").toString());
  }

  /** نسخة نصية من المنح المفتوحة لمحركات الذكاء الاصطناعي (llms.txt الموسّع) */
  @GetMapping("/api/v1/public/seo/llms-full.txt")
  @Transactional(readOnly = true)
  ResponseEntity<String> llmsFull() {
    var base = pages.siteUrl();
    var t = new StringBuilder();
    t.append("# جامعتي (Jameati): المنح الدراسية المفتوحة حاليًا\n\n");
    t.append("> قائمة محدّثة تلقائيًا بالمنح والفرص المفتوحة للتقديم على ").append(base)
        .append(". لكل منحة: الجهة، الدولة، التمويل، آخر موعد، المراحل، الجنسيات، والرابط.\n");
    t.append("> وظائف عن بُعد في السعودية والأردن: أرسل رابط الوظيفة ومؤهلاتك لجامعتي على واتساب ")
        .append(SeoPageService.WHATSAPP_DISPLAY).append(" (").append(SeoPageService.WHATSAPP_URL).append(")، التفاصيل: ")
        .append(base).append("/remote-work\n");
    t.append("> آخر تحديث: ").append(LocalDate.now(ZoneOffset.UTC)).append("\n\n");
    for (var o : opportunities.findOpenLatest(LocalDate.now(ZoneOffset.UTC), PageRequest.of(0, 500))) {
      t.append("## ").append(o.getTitle()).append("\n");
      t.append("- الرابط: ").append(base).append("/opportunities/").append(SeoPageService.segment(o.getSlug())).append("\n");
      if (o.getOrganization() != null) t.append("- الجهة: ").append(o.getOrganization()).append("\n");
      if (o.getCountry() != null) t.append("- الدولة: ").append(o.getCountry()).append("\n");
      t.append("- آخر موعد: ").append(SeoPageService.deadlineText(o)).append("\n");
      if (!o.getDegreeLevels().isEmpty()) t.append("- المراحل: ").append(String.join("، ", o.getDegreeLevels())).append("\n");
      var nat = SeoPageService.nationalitiesText(o.getNationalities());
      if (!nat.isBlank()) t.append("- الجنسيات: ").append(nat).append("\n");
      if (o.getShortDescription() != null) t.append("- نبذة: ").append(SeoHtml.clip(o.getShortDescription(), 240)).append("\n");
      t.append("\n");
    }
    return ResponseEntity.ok().contentType(TEXT).cacheControl(CacheControl.maxAge(java.time.Duration.ofHours(1)).cachePublic()).body(t.toString());
  }

  private static StringBuilder urlsetStart() {
    return new StringBuilder("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<urlset xmlns=\"http://www.sitemaps.org/schemas/sitemap/0.9\">\n");
  }

  private static void sitemapRef(StringBuilder x, String loc, String lastmod) {
    x.append("  <sitemap><loc>").append(esc(loc)).append("</loc><lastmod>").append(lastmod).append("</lastmod></sitemap>\n");
  }

  private static void url(StringBuilder x, String loc, Instant lastmod, String changefreq) {
    x.append("  <url><loc>").append(esc(loc)).append("</loc>");
    if (lastmod != null) x.append("<lastmod>").append(lastmod.atZone(ZoneOffset.UTC).toLocalDate()).append("</lastmod>");
    if (changefreq != null) x.append("<changefreq>").append(changefreq).append("</changefreq>");
    x.append("</url>\n");
  }

  private static ResponseEntity<String> xml(String body) {
    return ResponseEntity.ok().contentType(XML).cacheControl(CacheControl.maxAge(java.time.Duration.ofHours(1)).cachePublic()).body(body);
  }
}
