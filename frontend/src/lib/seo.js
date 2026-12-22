import { useEffect } from 'react';

// SEO لكل صفحة: العنوان والوصف والرابط الأساسي (canonical) وبيانات Open Graph.
// السيرفر بيرسل نفس هالبيانات بصفحات المنح والكتالوج، وهون منحدّثها لما المستخدم يتنقل جوا الموقع.
export const SITE_URL = 'https://jamieati.org';
export const SITE_NAME = 'جامعتي';
const DEFAULT_DESC = 'جامعتي منصة عربية مجانية تجمع المنح الدراسية الممولة والفرص والجامعات والتخصصات للطلاب العرب، مع روابط رسمية ومواعيد التقديم.';

function setMeta(attr, key, content) {
  let el = document.head.querySelector(`meta[${attr}="${key}"]`);
  if (content == null) { el?.remove(); return; }
  if (!el) {
    el = document.createElement('meta');
    el.setAttribute(attr, key);
    document.head.appendChild(el);
  }
  el.setAttribute('content', content);
}

function setCanonical(href) {
  let el = document.head.querySelector('link[rel="canonical"]');
  if (!el) {
    el = document.createElement('link');
    el.setAttribute('rel', 'canonical');
    document.head.appendChild(el);
  }
  el.setAttribute('href', href);
}

export function clip(text, max = 160) {
  const s = String(text || '').replace(/\s+/g, ' ').trim();
  return s.length > max ? `${s.slice(0, max - 1).trim()}…` : s;
}

export function useSeo({ title, description, path, image, noindex = false, jsonLd } = {}) {
  const ld = jsonLd ? JSON.stringify(jsonLd) : '';
  useEffect(() => {
    if (title === undefined) return; // الصفحة لسا بتحمّل
    const fullTitle = title ? `${title} | ${SITE_NAME}` : `${SITE_NAME} | منح دراسية وفرص للطلاب العرب`;
    const desc = clip(description || DEFAULT_DESC);
    const url = SITE_URL + (path ?? window.location.pathname);
    document.title = fullTitle;
    setMeta('name', 'description', desc);
    setMeta('name', 'robots', noindex ? 'noindex, nofollow' : null);
    setCanonical(url);
    setMeta('property', 'og:title', fullTitle);
    setMeta('property', 'og:description', desc);
    setMeta('property', 'og:url', url);
    setMeta('property', 'og:image', image || `${SITE_URL}/logo.png`);

    document.head.querySelectorAll('script[data-seo="page"]').forEach((s) => s.remove());
    if (ld) {
      const s = document.createElement('script');
      s.type = 'application/ld+json';
      s.dataset.seo = 'page';
      s.textContent = ld;
      document.head.appendChild(s);
    }
  }, [title, description, path, image, noindex, ld]);
}

// للصفحات الخاصة (الدخول، مساحتي، لوحة الإدارة): ما بدنا تنأرشف
export function useNoIndex(title) {
  useSeo({ title, noindex: true });
}
