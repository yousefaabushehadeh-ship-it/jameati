import { useSeo } from '../lib/seo';
import { useState } from 'react';
import { Link, useSearchParams } from 'react-router-dom';
import { api, get } from '../lib/api';
import { useFetch } from '../lib/useFetch';
import { useAuth } from '../lib/auth';
import Icon from '../components/Icon';
import PaymentInfo from '../components/PaymentInfo';
import { ErrorBox, Field, Loading } from '../components/ui';
import { date, num } from '../lib/format';

const PLAN_INFO = {
  ANNUAL: { title: 'الاشتراك السنوي', sub: 'سنة كاملة · استشارة ومحتوى', perks: ['استشارة مع فريق جامعتي لتختار المنحة المناسبة', 'كامل الدورات والأدلة والمقالات', 'تنبيهات المواعيد النهائية'] },
  QUARTERLY: { title: 'باقة 3 شهور', sub: '3 شهور', perks: ['وصول كامل للمحتوى لمدة 3 شهور'] },
  CONSULTATION: { title: 'تقديم المنحة', sub: 'نقدّم معك على منحة', perks: ['نقدّملك المنحة بأدق التفاصيل وبكل عناية', 'نراجع أوراقك ونجهّز رسالة الدافع معك', 'نضل معك ونساعدك لآخر لحظة'] },
};
const NO_GUARANTEE = 'القبول قرار الجهة المانحة، فما بنقدر نضمنلك المنحة 100%. اللي بنضمنه إنه طلبك يطلع بأفضل شكل.';
const CUR = { JOD: 'د.أ', USD: '$' };

export default function Membership() {
  useSeo({ title: 'الاشتراك وخدمة التقديم على المنح', description: 'تصفح المنح على جامعتي مجاني. الخدمات المدفوعة الاختيارية: الاشتراك السنوي، وخدمة "قدّم معنا" للمساعدة بالتقديم على المنحة خطوة بخطوة.', path: '/membership' });
  const { user } = useAuth();
  const plan = useFetch(() => get('/public/membership-plan'), [user?.id]);
  const [params] = useSearchParams();
  const [selected, setSelected] = useState(params.get('plan') || 'ANNUAL');
  const forSlug = params.get('for');
  const target = useFetch(() => (forSlug ? get(`/public/opportunities/${forSlug}`) : Promise.resolve(null)), [forSlug]);

  if (plan.loading) return <Loading />;
  if (plan.error) return <div className="container section"><ErrorBox error={plan.error} onRetry={plan.reload} /></div>;
  const p = plan.data;
  const packages = (p.packages || []).filter((x) => x.code !== 'QUARTERLY');
  const pkg = packages.find((x) => x.code === selected) || packages[0];

  return (
    <>
      <section className="plans-hero">
        <div className="container">
          <span className="pill-ghost pill-gold"><Icon name="crown" size={15} /> الاشتراك والتقديم</span>
          <h1>المنح مجانية، وإحنا معك بالتقديم</h1>
          <p>كل المنح وتفاصيلها وروابط تقديمها مجانية للكل. عنا خيارين: الاشتراك السنوي فيه استشارة ودورات وأدلة، وخدمة تقديم المنحة لما بدك فريق جامعتي يقدّم معك.</p>
          {p.active && <div className="alert alert-ok">عضويتك فعّالة لغاية {date(p.expiresAt)} 🎉</div>}
          <span className="step-label">الخطوة الأولى</span>
          <div className="plans">
            {packages.map((x) => {
              const info = PLAN_INFO[x.code] || { title: x.code, perks: [] };
              const on = pkg?.code === x.code;
              return (
                <div key={x.code} className={`plan ${on ? 'plan-on' : ''}`}>
                  <span className="muted-xs">{on ? 'الباقة المختارة' : 'باقة'}</span>
                  <h3>{info.title}</h3>
                  <span className="muted-xs">{info.sub}{x.billingPeriodMonths ? ` · ${num(x.billingPeriodMonths)} شهرًا` : ''}</span>
                  <div className="price">{Number(x.price).toFixed(2)} <small>{CUR[x.currency] || x.currency}</small></div>
                  <ul>{info.perks.map((k) => <li key={k}><Icon name="check" size={18} /> {k}</li>)}</ul>
                  <button className={`btn btn-block btn-lg ${on ? 'btn-sky' : 'btn-outline'}`} onClick={() => setSelected(x.code)}>
                    {on ? <><Icon name="cap" size={18} /> الباقة المختارة</> : <><Icon name="calendar" size={18} /> اختيار الباقة</>}
                  </button>
                </div>
              );
            })}
          </div>
        </div>
      </section>
      {pkg && (
        <section className="container section">
          <div className="checkout-grid">
            <div className="card checkout-summary">
              <span className="muted-xs">الباقة المختارة</span>
              <h3>{PLAN_INFO[pkg.code]?.title}</h3>
              <span className="muted-xs">{PLAN_INFO[pkg.code]?.sub}</span>
              <div className="price price-navy">{Number(pkg.price).toFixed(2)} <small>{CUR[pkg.currency] || pkg.currency}</small></div>
              {pkg.code === 'CONSULTATION' && target.data && <p className="small">المنحة: <strong>{target.data.title}</strong></p>}
              {pkg.code === 'CONSULTATION' && <div className="alert alert-warn"><Icon name="info" size={18} /><span>{NO_GUARANTEE}</span></div>}
            </div>
            <div className="card checkout">
              <span className="eyebrow">الخطوة الثانية</span>
              <h2>اختر طريقة الدفع</h2>
              <p className="muted">حوّل المبلغ على أحد الحسابات تحت، وبعدها ارفع صورة الإيصال واضغط متابعة.</p>
              <PaymentInfo compact />
              {user ? <Checkout pkg={pkg} plan={p} target={pkg.code === 'CONSULTATION' ? target.data : null} onDone={plan.reload} /> : (
                <Link className="btn btn-sky btn-lg" to="/login" state={{ from: `/membership?plan=${pkg.code}${forSlug ? `&for=${forSlug}` : ''}` }}>سجّل الدخول للمتابعة <Icon name="arrow" size={16} /></Link>
              )}
            </div>
          </div>
        </section>
      )}
    </>
  );
}

function Checkout({ pkg, plan, target, onDone }) {
  const { user } = useAuth();
  const [form, setForm] = useState({ name: user.fullName, email: user.email, paymentReference: '' });
  const [file, setFile] = useState(null);
  const [state, setState] = useState({ busy: false, msg: '', err: '' });

  const submit = async (e) => {
    e.preventDefault();
    setState({ busy: true, msg: '', err: '' });
    const fd = new FormData();
    fd.append('name', form.name);
    fd.append('email', form.email);
    if (form.paymentReference) fd.append('paymentReference', form.paymentReference);
    fd.append('planCode', pkg.code);
    fd.append('receiptImage', file);
    try {
      const r = await api('/me/memberships/checkout', { method: 'POST', body: fd });
      // نربط الطلب بالمنحة اللي اختارها عشان تبين بمتابعة طلباته
      if (target?.id) await api('/me/applications', { method: 'POST', body: { opportunityId: target.id, status: 'PLANNING', notes: 'طلب خدمة تقديم المنحة مع جامعتي' } }).catch(() => {});
      setState({ busy: false, err: '', msg: r.status === 'PAID' ? (pkg.code === 'CONSULTATION' ? 'تم تأكيد طلب التقديم ✓ فريق جامعتي رح يتواصل معك.' : 'تم تفعيل اشتراكك ✓') : 'وصلنا طلبك، رح نراجع الإيصال ونتواصل معك قريبًا.' });
      onDone();
    } catch (e2) { setState({ busy: false, msg: '', err: e2.message }); }
  };

  if (state.msg) return <div className="alert alert-ok">{state.msg}</div>;
  return (
    <form className="form" onSubmit={submit}>
      <div className="pay-method on">
        <Icon name="upload" size={22} />
        <div>
          <strong>تحويل بنكي أو CliQ ورفع الإيصال</strong>
          <span className="muted-xs">بعد ما تحوّل على أحد الحسابات فوق، ارفع صورة الإيصال هون.</span>
        </div>
      </div>
      <div className="form-2">
        <Field label="الاسم"><input required value={form.name} onChange={(e) => setForm({ ...form, name: e.target.value })} /></Field>
        <Field label="البريد"><input type="email" dir="ltr" required value={form.email} onChange={(e) => setForm({ ...form, email: e.target.value })} /></Field>
      </div>
      <Field label="رقم مرجع الحوالة (اختياري)"><input value={form.paymentReference} onChange={(e) => setForm({ ...form, paymentReference: e.target.value })} /></Field>
      <Field label="صورة الإيصال"><input type="file" accept="image/*,application/pdf" required onChange={(e) => setFile(e.target.files[0])} /></Field>
      {state.err && <div className="alert alert-error">{state.err}</div>}
      <button className="btn btn-sky btn-lg" disabled={state.busy}>{state.busy ? 'جاري الإرسال…' : 'متابعة'} <Icon name="arrow" size={16} /></button>
    </form>
  );
}
