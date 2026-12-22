package com.jameati.seo;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

/**
 * بيجيب index.html المبني تبع الواجهة من Caddy (منفذ داخلي بالشبكة تبع docker)،
 * عشان نحقن فيه عنوان ووصف ومحتوى كل صفحة قبل ما نرجعه لمحركات البحث والذكاء الاصطناعي.
 * النسخة بتنخزن ثواني قليلة بس، لأنه أسماء ملفات الـ JS بتتغير مع كل بناء جديد للواجهة.
 */
@Component
public class SeoTemplateProvider {
  private static final Logger log = LoggerFactory.getLogger(SeoTemplateProvider.class);
  private static final Duration TTL = Duration.ofSeconds(15);

  private final String templateUrl;
  private final HttpClient client;
  private volatile String cached;
  private volatile long cachedAt;

  public SeoTemplateProvider(@Value("${app.seo.template-url:http://web:8088/index.html}") String templateUrl) {
    this.templateUrl = templateUrl;
    this.client = HttpClient.newBuilder()
        .proxy(HttpClient.Builder.NO_PROXY)
        .connectTimeout(Duration.ofSeconds(2))
        .build();
  }

  public Optional<String> template() {
    var now = System.currentTimeMillis();
    var current = cached;
    if (current != null && now - cachedAt < TTL.toMillis()) return Optional.of(current);
    try {
      var response = client.send(
          HttpRequest.newBuilder(URI.create(templateUrl)).timeout(Duration.ofSeconds(3)).GET().build(),
          HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
      var body = response.body();
      if (response.statusCode() == 200 && body != null && body.contains(SeoHtml.ROOT)) {
        cached = body;
        cachedAt = now;
        return Optional.of(body);
      }
      log.warn("SEO template fetch returned status {}", response.statusCode());
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
    } catch (Exception e) {
      log.debug("SEO template unavailable: {}", e.toString());
    }
    return Optional.empty();
  }
}
