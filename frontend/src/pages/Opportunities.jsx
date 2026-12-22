import { useSeo } from '../lib/seo';
import { useSearchParams } from 'react-router-dom';
import { get, qs } from '../lib/api';
import { useFetch } from '../lib/useFetch';
import { usePaged } from '../lib/usePaged';
import { Chips, Empty, ErrorBox, Loading, MembershipBanner, OpportunityCard, PageHero } from '../components/ui';
import { ARAB_COUNTRIES, FUNDING, STATUS, num } from '../lib/format';

export default function Opportunities() {
  useSeo({ title: 'المنح الدراسية والفرص', description: 'تصفح المنح الدراسية الممولة والزمالات والفرص للطلاب العرب: بكالوريوس وماجستير ودكتوراه، مع فلترة حسب الجنسية والتمويل وآخر موعد للتقديم.', path: '/opportunities' });
  const [params, setParams] = useSearchParams();
  const f = Object.fromEntries(params.entries());

  const cats = useFetch(() => get('/public/settings?namespace=categories'));
  const res = usePaged(
    (page) => get(`/public/opportunities${qs({ q: f.q, category: f.category, funding: f.funding, status: f.status, nationality: f.nationality, page, size: 12 })}`),
    [params.toString()]
  );
  const set = (k, v) => {
    const next = new URLSearchParams(params);
    if (v) next.set(k, v); else next.delete(k);
    setParams(next, { replace: true });
  };
  const categories = (cats.data?.records || []).filter((c) => c.active !== false).map((c) => c.title);
  const free = res.items.filter((i) => !i.accessLocked).length;

  return (
    <>
      <PageHero
        count={res.total ? `${num(res.total)} فرصة` : '... فرصة'}
        title={f.category || 'الفرص والمنح'}
        sub="منح دراسية وتدريب وتطوع وزمالات، كلها من مصادرها الرسمية"
        placeholder="ابحث عن منحة، تدريب، دولة..."
        defaultValue={f.q || ''}
        onSearch={(v) => set('q', v)}
        art="/students.svg"
      />
      <div className="container section">
        <Chips options={categories} value={f.category || ''} onChange={(v) => set('category', v)} />
        <div className="filter-row">
          <select className="select-pill" value={f.funding || ''} onChange={(e) => set('funding', e.target.value)}>
            <option value="">كل أنواع التمويل</option>
            {Object.entries(FUNDING).map(([k, v]) => <option key={k} value={k}>{v}</option>)}
          </select>
          <select className="select-pill" value={f.status || ''} onChange={(e) => set('status', e.target.value)}>
            <option value="">كل الحالات</option>
            {Object.entries(STATUS).map(([k, v]) => <option key={k} value={k}>{v.label}</option>)}
          </select>
          <select className="select-pill" value={f.nationality || ''} onChange={(e) => set('nationality', e.target.value)} aria-label="جنسيتك">
            <option value="">كل الجنسيات</option>
            {ARAB_COUNTRIES.map((c) => <option key={c} value={c}>متاحة لجنسية: {c}</option>)}
          </select>
        </div>
        <MembershipBanner free={free} />
        <div className="list-toolbar"><span className="muted">عرض {num(res.items.length)} من {num(res.total)} نتيجة</span></div>
        {res.error && <ErrorBox error={res.error} onRetry={res.reload} />}
        {!res.loading && !res.error && res.items.length === 0 && <Empty />}
        <div className="grid">{res.items.map((o) => <OpportunityCard key={o.id} o={o} />)}</div>
        {res.loading && <Loading />}
        {!res.loading && res.hasMore && <div className="pagination"><button className="btn btn-outline" onClick={res.more}>تحميل المزيد</button></div>}
      </div>
    </>
  );
}
