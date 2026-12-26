import { useSeo } from '../lib/seo';
import { useState } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { get, pageOf } from '../lib/api';
import { useFetch } from '../lib/useFetch';
import { useAuth } from '../lib/auth';
import Icon from '../components/Icon';
import { CatalogCard, Loading, LockedStrip, OpportunityGrid, SectionHead } from '../components/ui';
import { CATALOG } from '../lib/format';
import { jobCoversForList } from '../lib/covers';
import ParentCompany from '../components/ParentCompany';
import { CURRENCIES, REMOTE_PACKAGES, detectCurrency, packageMessage, waLink } from '../lib/remoteWork';

function CatalogSection({ type, wide }) {
  const cfg = CATALOG[type];
  const res = useFetch(() => get(`/public/catalog/${type}/homepage?requestedLimit=${wide ? 2 : 4}`), [type]);
  const items = pageOf(res.data).items;
  const jobCovers = jobCoversForList(items);
  if (!res.loading && !items.length) return null;
  return (
    <section className="container section">
      <SectionHead icon={cfg.icon} eyebrow={cfg.eyebrow} title={cfg.homeTitle} sub={cfg.homeSub} more={cfg.more} moreTo={cfg.path} />
      {res.loading ? <Loading /> : (
        <div className={`grid ${wide ? 'grid-2' : ''}`}>{items.map((it, i) => <CatalogCard key={it.id} type={type} item={it} cover={type === 'JOB' ? jobCovers[i] : undefined} />)}</div>
      )}
    </section>
  );
}

export default function Home() {
  useSeo({ title: '', path: '/' });
  const [q, setQ] = useState('');
  const nav = useNavigate();
  const { user } = useAuth();
  const [rwCur] = useState(detectCurrency);
  const featured = useFetch(() => get('/public/opportunities/featured?limit=4'));
  const cats = useFetch(() => get('/public/settings?namespace=categories'));
  const plan = useFetch(() => get('/public/membership-plan'), [user?.id]);
  const all = useFetch(() => get('/public/opportunities?size=1'));

  const categories = (cats.data?.records || []).filter((c) => c.active !== false);
  const totalOpp = pageOf(all.data).total;
  const lockedCount = plan.data && !plan.data.active && totalOpp > (plan.data.freeLimit || 0) ? totalOpp - plan.data.freeLimit : 0;

  return (
    <>
      <section className="home-hero">
        <div className="container home-hero-inner">
          <div className="home-hero-copy">
            <span className="hero-count"><Icon name="sparkle" size={16} /> منصة الفرص التعليمية والمهنية</span>
            <h1>كل فرصة تحتاجها لرحلتك الجامعية والمهنية، بمكان واحد</h1>
            <p>منح ودورات وجامعات وتخصصات ووظائف من مصادرها الرسمية، مع أدوات تساعدك تخطط وتقدّم بثقة.</p>
            <form className="hero-search" onSubmit={(e) => { e.preventDefault(); nav(`/opportunities?q=${encodeURIComponent(q)}`); }}>
              <Icon name="search" size={22} className="hero-search-icon" />
              <input value={q} onChange={(e) => setQ(e.target.value)} placeholder="ابحث عن منحة، دورة، جامعة..." />
              <button className="btn btn-sky">بحث</button>
            </form>
            <div className="hero-cats">
              {categories.slice(0, 6).map((c) => (
                <Link key={c.id} to={`/opportunities?category=${encodeURIComponent(c.title)}`}>{c.title}</Link>
              ))}
            </div>
          </div>
          <div className="home-hero-tiles" aria-hidden="true">
            {['UNIVERSITY', 'SPECIALITY', 'COURSE', 'JOB'].map((t) => (
              <Link key={t} to={CATALOG[t].path} className="hero-tile">
                <Icon name={CATALOG[t].icon} size={28} />
                <strong>{CATALOG[t].nav}</strong>
              </Link>
            ))}
          </div>
        </div>
      </section>

      <section className="container section">
        <SectionHead icon="sparkle" eyebrow="الفرص المختارة" title="فرص مميزة لا تفوّتها" sub="اختيارات محدّثة من المصادر الرسمية." more="استكشف كل الفرص" moreTo="/opportunities" />
        {featured.loading ? <Loading /> : (
          <OpportunityGrid items={featured.data || []} />
        )}
        {lockedCount > 0 && <LockedStrip count={lockedCount} />}
      </section>

      <section className="container section">
        <div className="rw-teaser">
          <div>
            <span className="pill-ghost pill-gold"><Icon name="globe" size={15} /> باقات جامعتي للعمل عن بُعد</span>
            <h2>لقيت وظيفة تناسب طموحك؟</h2>
            <p>أرسل لنا رابط إعلان الوظيفة ومؤهلاتك وخبراتك. نحلّل مدى توافقك مع شروطها، ونحدد لك الباقة المناسبة. الباقات من {Math.min(...REMOTE_PACKAGES.map((x) => x.price[rwCur]))} {CURRENCIES[rwCur].label}.</p>
          </div>
          <div className="rw-teaser-actions">
            <a className="btn btn-gold btn-lg" href={waLink(packageMessage())} target="_blank" rel="noopener noreferrer"><Icon name="whatsapp" size={18} /> تواصل عبر واتساب</a>
            <Link className="btn btn-white btn-lg" to="/remote-work">شوف الباقات <Icon name="arrow" size={16} /></Link>
          </div>
        </div>
      </section>

      <CatalogSection type="COURSE" />
      <CatalogSection type="UNIVERSITY" wide />
      <CatalogSection type="SPECIALITY" />

      <section className="container section">
        <ParentCompany />
      </section>

      {!user && (
        <section className="container section">
          <div className="cta-gold">
            <h2>ابدأ رحلتك اليوم</h2>
            <p>أنشئ حسابك مجانًا، احفظ الفرص، وتابع طلباتك ومواعيدك بمكان واحد.</p>
            <Link to="/register" className="btn btn-white btn-lg">أنشئ حسابك مجانًا <Icon name="arrow" size={18} /></Link>
          </div>
        </section>
      )}
    </>
  );
}
