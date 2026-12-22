package com.jameati.seo;

import java.util.List;

/** أدوات صغيرة لبناء HTML آمن (escape) وحقنه بقالب الواجهة. */
final class SeoHtml {
  static final String ROOT = "<div id=\"root\"></div>";
  static final String HEAD_START = "<!--seo:start-->";
  static final String HEAD_END = "<!--seo:end-->";

  private SeoHtml() {}

  static String esc(String s) {
    if (s == null) return "";
    var b = new StringBuilder(s.length() + 16);
    for (int i = 0; i < s.length(); i++) {
      char c = s.charAt(i);
      switch (c) {
        case '&' -> b.append("&amp;");
        case '<' -> b.append("&lt;");
        case '>' -> b.append("&gt;");
        case '"' -> b.append("&quot;");
        case '\'' -> b.append("&#39;");
        default -> b.append(c);
      }
    }
    return b.toString();
  }

  static String clip(String s, int max) {
    if (s == null) return "";
    var t = s.replaceAll("\\s+", " ").trim();
    return t.length() > max ? t.substring(0, max - 1).trim() + "…" : t;
  }

  static List<String> lines(String s) {
    if (s == null || s.isBlank()) return List.of();
    return s.lines().map(String::trim).map(l -> l.replaceFirst("^[-•*]\\s*", "")).filter(l -> !l.isBlank()).toList();
  }

  /** بيحط الـ head الجديد مكان القسم المعلّم بالقالب، والمحتوى جوا div#root (React بيستبدله لما يشتغل). */
  static String inject(String template, String head, String body) {
    int start = template.indexOf(HEAD_START);
    int end = template.indexOf(HEAD_END);
    if (start < 0 || end < start || !template.contains(ROOT)) return null;
    var withHead = template.substring(0, start) + head + template.substring(end + HEAD_END.length());
    return withHead.replace(ROOT, "<div id=\"root\">" + body + "</div>");
  }
}
