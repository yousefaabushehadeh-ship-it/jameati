import { useSearchParams } from 'react-router-dom';
import { get, qs } from '../lib/api';
import { usePaged } from '../lib/usePaged';
import { CatalogCard, Chips, Empty, ErrorBox, Loading, LockedStrip, MembershipBanner, PageHero } from '../components/ui';
import { CATALOG, num } from '../lib/format';
import { useSeo } from '../lib/seo';
import { Link } from 'react-router-dom';
import Icon from '../components/Icon';
import { jobCoversForList } from '../lib/covers';
import { REMOTE_JOBS_CATEGORY, packageMessage, waLink } from '../lib/remoteWork';

const SORTS = [['createdAt,desc', 'الأحدث'], ['views,desc', 'الأكثر مشاهدة'], ['rating,desc', 'الأعلى تقييمًا']];

export default function CatalogList({ type }) {
  const cfg = CATALOG[type];
  const [params, setParams] = useSearchParams();
  const q = params.get('q') || '';
  const category = params.get('category') || '';
  const sort = params.get('sort') || 'createdAt,desc';
  useSeo({ title: cfg.title, description: `${cfg.subtitle}. ${cfg.title} على جامعتي.`, path: cfg.path });

  const res = usePaged(
    (page) => get(`/public/catalog/${type}${qs({
      q, category, page, size: 12, sort: cfg.sorts ? sort : undefined,
      countryMix: type === 'UNIVERSITY' || undefined, easyFirst: type === 'JOB' || undefined,
    })}`),
    [type, q, category, sort]
  );
  const jobCovers = type === 'JOB' ? jobCoversForList(res.items) : [];

  const set = (k, v) => {
    const next = new URLSearchParams(params);
    if (v) next.set(k, v); else next.delete(k);
    setParams(next, { replace: true });
  };
  const free = res.items.filter((i) => !i.accessLocked).length;
  const locked = res.items.some((i) => i.accessLocked);

  return (
    <>
      <PageHero
        count={res.total ? `${num(res.total)} ${cfg.unit}` : `... ${cfg.unit}`}
        title={cfg.title}
        sub={cfg.subtitle}
        placeholder={cfg.search}
        defaultValue={q}
        onSearch={(v) => set('q', v)}
      />
      <div className="container section">
        {cfg.categories.length > 0 && <Chips options={cfg.categories} value={category} onChange={(v) => set('category', v)} />}
        {type === 'JOB' && category === REMOTE_JOBS_CATEGORY && (
          <div className="rw-list-banner">
            <div>
              <strong>وظائف عن بُعد متاحة للتقديم من السعودية</strong>
              <p className="muted-xs">تحققنا من كل وظيفة من صفحة التوظيف الرسمية للشركة. لقيت وظيفة تناسبك؟ نجهّزلك ملف التقديم أو نقدّم عنك.</p>
            </div>
            <div className="row-wrap">
              <a className="btn btn-gold" href={waLink(packageMessage())} target="_blank" rel="noopener noreferrer"><Icon name="whatsapp" size={18} /> واتساب</a>
              <Link className="btn btn-outline" to="/remote-work">الباقات</Link>
            </div>
          </div>
        )}
        {locked && <MembershipBanner free={free} />}
        <div className="list-toolbar">
          <span className="muted">عرض {num(res.items.length)} من {num(res.total)} نتيجة</span>
          {cfg.sorts && (
            <div className="chips chips-sm">
              {SORTS.map(([v, l]) => <button key={v} className={`chip ${sort === v ? 'active-soft' : ''}`} onClick={() => set('sort', v)}>{l}</button>)}
            </div>
          )}
        </div>
        {res.error && <ErrorBox error={res.error} onRetry={res.reload} />}
        {!res.loading && !res.error && res.items.length === 0 && <Empty />}
        <div className="grid">{res.items.map((it, i) => <CatalogCard key={it.id} type={type} item={it} cover={jobCovers[i]} />)}</div>
        {res.loading && <Loading />}
        {!res.loading && res.hasMore && (
          <div className="pagination"><button className="btn btn-outline" onClick={res.more}>تحميل المزيد</button></div>
        )}
        {locked && !res.hasMore && !res.loading && res.total > free && <LockedStrip count={res.total - free} />}
      </div>
    </>
  );
}
