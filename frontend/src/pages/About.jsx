import { useSeo } from '../lib/seo';
import ParentCompany from '../components/ParentCompany';

export default function About() {
  useSeo({ title: 'من نحن', description: 'جامعتي منصة عربية تجمع فرص التعلم والعمل وتساعد الطلاب يخططوا رحلتهم من الاكتشاف حتى القبول، وهي جزء من منظومة STEAM Village التعليمية.', path: '/about' });
  return (
    <section className="container section">
      <h1 className="about-title">من نحن</h1>
      <p className="about-lead">
        جامعتي منصة عربية تجمع فرص التعلم والعمل وتساعد الطلاب يخططوا رحلتهم من الاكتشاف حتى القبول، وهي جزء من منظومة STEAM Village التعليمية.
      </p>
      <ParentCompany full />
    </section>
  );
}
