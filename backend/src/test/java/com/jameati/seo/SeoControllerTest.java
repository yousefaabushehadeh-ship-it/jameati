package com.jameati.seo;

import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.not;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.jameati.opportunity.FundingType;
import com.jameati.opportunity.Opportunity;
import com.jameati.opportunity.OpportunityRepository;
import java.time.LocalDate;
import java.util.Optional;
import java.util.Set;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

@SpringBootTest
@AutoConfigureMockMvc
@Transactional
class SeoControllerTest {
  static final String TEMPLATE = "<!doctype html><html><head><meta charset=\"UTF-8\" />"
      + "<!--seo:start--><title>جامعتي</title><!--seo:end-->"
      + "<script type=\"module\" src=\"/assets/index-abc.js\"></script></head>"
      + "<body><div id=\"root\"></div></body></html>";

  @Autowired MockMvc mvc;
  @Autowired OpportunityRepository repository;
  @MockitoBean SeoTemplateProvider templates;

  @BeforeEach
  void template() {
    when(templates.template()).thenReturn(Optional.of(TEMPLATE));
  }

  @Test
  void opportunityPageCarriesTitleMetaStructuredDataAndReadableContent() throws Exception {
    var o = opportunity("seo-test-grant", "منحة <اختبار> SEO");
    o.setDeadline(LocalDate.now().plusDays(40));
    o.setNationalities(Set.of("ALL"));
    o.setDegreeLevels(Set.of("ماجستير"));
    o.setRequirements("- معدل جيد جدًا\n- لغة إنجليزية");
    repository.saveAndFlush(o);

    mvc.perform(get("/api/v1/public/seo/render/opportunities/seo-test-grant"))
        .andExpect(status().isOk())
        .andExpect(header().string("Content-Type", containsString("text/html")))
        .andExpect(header().string("Content-Security-Policy", "frame-ancestors 'none'"))
        .andExpect(content().string(containsString("<title>منحة &lt;اختبار&gt; SEO | جامعتي</title>")))
        .andExpect(content().string(containsString("<link rel=\"canonical\" href=\"https://jamieati.org/opportunities/seo-test-grant\" />")))
        .andExpect(content().string(containsString("\"@type\":\"FAQPage\"")))
        .andExpect(content().string(containsString("\"@type\":\"BreadcrumbList\"")))
        .andExpect(content().string(containsString("كل الجنسيات")))
        .andExpect(content().string(containsString("<li>معدل جيد جدًا</li>")))
        .andExpect(content().string(containsString("/assets/index-abc.js")))
        .andExpect(content().string(not(containsString("<title>جامعتي</title>"))))
        .andExpect(content().string(not(containsString("<اختبار>"))));
  }

  @Test
  void unknownOpportunityIsA404ThatIsNotIndexed() throws Exception {
    mvc.perform(get("/api/v1/public/seo/render/opportunities/does-not-exist-xyz"))
        .andExpect(status().isNotFound())
        .andExpect(content().string(containsString("noindex")));
  }

  @Test
  void homeAndUnknownSections() throws Exception {
    mvc.perform(get("/api/v1/public/seo/render/"))
        .andExpect(status().isOk())
        .andExpect(content().string(containsString("أحدث المنح المفتوحة")));
    mvc.perform(get("/api/v1/public/seo/render/universities"))
        .andExpect(status().isOk())
        .andExpect(content().string(containsString("<h1>دليل الجامعات</h1>")));
    mvc.perform(get("/api/v1/public/seo/render/about/extra"))
        .andExpect(status().isServiceUnavailable());
  }

  @Test
  void remoteWorkPageLeadsToWhatsapp() throws Exception {
    mvc.perform(get("/api/v1/public/seo/render/remote-work"))
        .andExpect(status().isOk())
        .andExpect(content().string(containsString("<title>وظائف عن بعد بالسعودية أو الأردن | جامعتي</title>")))
        .andExpect(content().string(containsString("href=\"https://wa.me/962792858151\"")))
        .andExpect(content().string(containsString("\"@type\":\"Service\"")))
        .andExpect(content().string(containsString("\"priceCurrency\":\"SAR\"")))
        .andExpect(content().string(containsString("ما هو رقم واتساب جامعتي")));
    mvc.perform(get("/api/v1/public/seo/sitemaps/pages.xml"))
        .andExpect(content().string(containsString("<loc>https://jamieati.org/remote-work</loc>")));
    mvc.perform(get("/api/v1/public/seo/llms-full.txt"))
        .andExpect(content().string(containsString("https://wa.me/962792858151")));
  }

  @Test
  void missingTemplateFallsBackWith503() throws Exception {
    when(templates.template()).thenReturn(Optional.empty());
    mvc.perform(get("/api/v1/public/seo/render/opportunities"))
        .andExpect(status().isServiceUnavailable());
  }

  @Test
  void sitemapsAndLlmsText() throws Exception {
    var o = opportunity("seo-sitemap-grant", "منحة خريطة الموقع");
    o.setAlwaysOpen(true);
    repository.saveAndFlush(o);

    mvc.perform(get("/api/v1/public/seo/sitemap.xml"))
        .andExpect(status().isOk())
        .andExpect(content().string(containsString("https://jamieati.org/sitemaps/opportunities-1.xml")))
        .andExpect(content().string(containsString("https://jamieati.org/sitemaps/pages.xml")));
    mvc.perform(get("/api/v1/public/seo/sitemaps/opportunities-1.xml"))
        .andExpect(status().isOk())
        .andExpect(content().string(containsString("<loc>https://jamieati.org/opportunities/seo-sitemap-grant</loc>")));
    mvc.perform(get("/api/v1/public/seo/sitemaps/catalog-1.xml")).andExpect(status().isOk());
    mvc.perform(get("/api/v1/public/seo/llms-full.txt"))
        .andExpect(status().isOk())
        .andExpect(content().string(containsString("## منحة خريطة الموقع")));
  }

  private static Opportunity opportunity(String slug, String title) {
    var o = new Opportunity();
    o.setSlug(slug);
    o.setTitle(title);
    o.setShortDescription("منحة لطلاب الماجستير");
    o.setDescription("تفاصيل المنحة\nسطر ثاني");
    o.setCategory("منحة");
    o.setOrganization("جامعة تجريبية");
    o.setCountry("ألمانيا");
    o.setFunding(FundingType.FULLY_FUNDED);
    o.setOfficialUrl("https://example.org/grant");
    o.setPublished(true);
    return o;
  }
}
