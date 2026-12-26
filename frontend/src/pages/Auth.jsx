import { useNoIndex } from '../lib/seo';
import { useEffect, useState } from 'react';
import { Link, useLocation, useNavigate, useSearchParams } from 'react-router-dom';
import { useAuth } from '../lib/auth';
import { post } from '../lib/api';
import { Field } from '../components/ui';
import { isStaff } from './AdminDrafts';
import { WHATSAPP_NUMBER } from '../lib/remoteWork';

function AuthCard({ title, sub, children }) {
  return (
    <div className="auth">
      <div className="card auth-card">
        <span className="eyebrow">مرحبًا بك في جامعتي</span>
        <h1>{title}</h1>
        {sub && <p className="auth-sub">{sub}</p>}
        {children}
      </div>
    </div>
  );
}

export function Login() {
  useNoIndex('تسجيل الدخول');
  const { login } = useAuth();
  const nav = useNavigate();
  const loc = useLocation();
  const [form, setForm] = useState({ email: '', password: '', rememberMe: true });
  const [err, setErr] = useState('');
  const [busy, setBusy] = useState(false);

  const submit = async (e) => {
    e.preventDefault();
    setBusy(true); setErr('');
    try {
      const u = await login(form.email.trim(), form.password, form.rememberMe);
      nav(loc.state?.from || (isStaff(u) ? '/admin/drafts' : '/me'), { replace: true });
    } catch (e2) { setErr(e2?.status === 429 ? 'جربت كثير بوقت قصير. استنى دقيقة وجرب مرة ثانية.' : e2.message); }
    setBusy(false);
  };

  return (
    <AuthCard title="تسجيل الدخول" sub="تابع فرصك وخططك من حيث توقفت.">
      <form onSubmit={submit} className="form">
        <Field label="البريد الإلكتروني"><input type="email" required dir="ltr" placeholder="name@example.com" value={form.email} onChange={(e) => setForm({ ...form, email: e.target.value })} /></Field>
        <Field label="كلمة المرور"><input type="password" required dir="ltr" placeholder="••••••••" value={form.password} onChange={(e) => setForm({ ...form, password: e.target.value })} /></Field>
        <div className="auth-row">
          <label className="check"><input type="checkbox" checked={form.rememberMe} onChange={(e) => setForm({ ...form, rememberMe: e.target.checked })} /> تذكرني</label>
          <Link to="/forgot-password" className="link-sky">نسيت كلمة المرور؟</Link>
        </div>
        {err && <div className="alert alert-error">{err}</div>}
        <button className="btn btn-sky btn-block btn-lg" disabled={busy}>{busy ? 'لحظة…' : 'دخول'}</button>
      </form>
      <p className="auth-alt">ليس لديك حساب؟ <Link to="/register" className="link-sky">أنشئ حسابًا مجانًا</Link></p>
    </AuthCard>
  );
}

export function Register() {
  useNoIndex('إنشاء حساب');
  const { register } = useAuth();
  const nav = useNavigate();
  const [form, setForm] = useState({ fullName: '', email: '', phone: '', password: '' });
  const [err, setErr] = useState('');
  const [busy, setBusy] = useState(false);
  const set = (k) => (e) => setForm({ ...form, [k]: e.target.value });

  const submit = async (e) => {
    e.preventDefault();
    setBusy(true); setErr('');
    try {
      await register(form);
      nav('/me?tab=profile', { replace: true });
    } catch (e2) { setErr(e2.message); }
    setBusy(false);
  };

  return (
    <AuthCard title="إنشاء حساب جديد" sub="ابدأ بتنظيم فرصك وبناء ملفك مجانًا.">
      <form onSubmit={submit} className="form">
        <Field label="الاسم الكامل"><input required maxLength={120} placeholder="مثال: ليان أحمد" value={form.fullName} onChange={set('fullName')} /></Field>
        <Field label="البريد الإلكتروني"><input type="email" required dir="ltr" placeholder="name@example.com" value={form.email} onChange={set('email')} /></Field>
        <Field label="رقم الهاتف"><input type="tel" required placeholder="مثال: 0791234567" value={form.phone} onChange={set('phone')} /></Field>
        <Field label="كلمة المرور" hint="استخدم 8 أحرف على الأقل لكلمة مرور أقوى، ننصح بحرف كبير وحرف صغير ورقم ورمز مثل ! أو @."><input type="password" dir="ltr" required minLength={8} maxLength={72} value={form.password} onChange={set('password')} /></Field>
        {err && <div className="alert alert-error">{err}</div>}
        <button className="btn btn-sky btn-block btn-lg" disabled={busy}>{busy ? 'لحظة…' : 'إنشاء الحساب'}</button>
      </form>
      <p className="auth-alt">لديك حساب؟ <Link to="/login" className="link-sky">سجّل الدخول</Link></p>
    </AuthCard>
  );
}

const SUPPORT_WA = `https://wa.me/${WHATSAPP_NUMBER}?text=${encodeURIComponent('مرحبا، ما وصلني رابط استعادة كلمة المرور على جامعتي')}`;

function friendly(e2) {
  if (e2?.status === 429) return 'جربت كثير بوقت قصير. استنى دقيقة وجرب مرة ثانية.';
  if (!e2?.status) return 'ما قدرنا نوصل للسيرفر. تأكد من الإنترنت وجرب مرة ثانية.';
  return e2.message;
}

export function ForgotPassword() {
  useNoIndex('استعادة كلمة المرور');
  const [email, setEmail] = useState('');
  const [sent, setSent] = useState('');
  const [err, setErr] = useState('');
  const [busy, setBusy] = useState(false);
  const [wait, setWait] = useState(0);

  useEffect(() => {
    if (!wait) return undefined;
    const t = setTimeout(() => setWait((w) => w - 1), 1000);
    return () => clearTimeout(t);
  }, [wait]);

  const submit = async (e) => {
    e?.preventDefault();
    if (busy || wait) return;
    setBusy(true); setErr('');
    try {
      await post('/auth/forgot-password', { email: email.trim() });
      setSent(email.trim());
      setWait(60);
    } catch (e2) { setErr(friendly(e2)); }
    setBusy(false);
  };

  if (sent) {
    return (
      <AuthCard title="شيّك إيميلك" sub="إذا البريد مسجّل عنا، بعتنالك رابط لتعيين كلمة مرور جديدة.">
        <div className="alert alert-ok">أرسلنا الرابط إلى <b dir="ltr">{sent}</b></div>
        <ul className="auth-tips">
          <li>الرابط صالح لمدة 30 دقيقة ولمرة وحدة بس.</li>
          <li>إذا ما لقيته بالوارد، شوف مجلد السبام أو الرسائل غير المرغوب فيها.</li>
        </ul>
        {err && <div className="alert alert-error">{err}</div>}
        <button type="button" className="btn btn-white btn-block" onClick={submit} disabled={busy || wait > 0}>
          {busy ? 'لحظة…' : wait > 0 ? `إعادة الإرسال بعد ${wait} ثانية` : 'ابعت الرابط مرة ثانية'}
        </button>
        <p className="auth-alt">
          <button type="button" className="link-sky link-btn" onClick={() => { setSent(''); setWait(0); }}>استخدم بريد ثاني</button>
          {' · '}
          <a href={SUPPORT_WA} target="_blank" rel="noreferrer" className="link-sky">ما وصلك؟ راسلنا واتساب</a>
        </p>
        <p className="auth-alt"><Link to="/login" className="link-sky">رجوع لتسجيل الدخول</Link></p>
      </AuthCard>
    );
  }

  return (
    <AuthCard title="نسيت كلمة المرور" sub="اكتب بريدك ورح نبعتلك رابط آمن لإعادة التعيين.">
      <form onSubmit={submit} className="form">
        <Field label="البريد الإلكتروني">
          <input type="email" required dir="ltr" autoComplete="email" autoFocus placeholder="name@example.com" value={email} onChange={(e) => setEmail(e.target.value)} />
        </Field>
        {err && <div className="alert alert-error">{err}</div>}
        <button className="btn btn-sky btn-block btn-lg" disabled={busy}>{busy ? 'جاري الإرسال…' : 'أرسل الرابط'}</button>
      </form>
      <p className="auth-alt">تذكرتها؟ <Link to="/login" className="link-sky">سجّل الدخول</Link></p>
    </AuthCard>
  );
}

export function ResetPassword() {
  useNoIndex('تعيين كلمة المرور');
  const [params] = useSearchParams();
  const nav = useNavigate();
  const token = params.get('token');
  const [password, setPassword] = useState('');
  const [confirm, setConfirm] = useState('');
  const [show, setShow] = useState(false);
  const [done, setDone] = useState('');
  const [err, setErr] = useState('');
  const [busy, setBusy] = useState(false);

  useEffect(() => {
    if (!done) return undefined;
    const t = setTimeout(() => nav('/login', { replace: true }), 3000);
    return () => clearTimeout(t);
  }, [done, nav]);

  if (!token) {
    return (
      <AuthCard title="الرابط ناقص" sub="افتح الرابط من الإيميل مثل ما هو، أو اطلب رابط جديد.">
        <Link to="/forgot-password" className="btn btn-sky btn-block btn-lg">اطلب رابط جديد</Link>
      </AuthCard>
    );
  }

  const submit = async (e) => {
    e.preventDefault(); setErr('');
    if (password.length < 8) return setErr('كلمة المرور لازم تكون 8 أحرف على الأقل.');
    if (password !== confirm) return setErr('كلمتا المرور مش متطابقتين.');
    setBusy(true);
    try {
      const r = await post('/auth/reset-password', { token, password });
      setDone(r?.message || 'تم تغيير كلمة المرور.');
    } catch (e2) { setErr(friendly(e2)); }
    setBusy(false);
  };

  if (done) {
    return (
      <AuthCard title="تم ✓" sub="رح نحولك لصفحة الدخول خلال ثواني.">
        <div className="alert alert-ok">{done}</div>
        <Link to="/login" className="btn btn-sky btn-block btn-lg">سجّل الدخول</Link>
      </AuthCard>
    );
  }

  const expired = /منتهي|غير صالح/.test(err);
  return (
    <AuthCard title="كلمة مرور جديدة" sub="اختار كلمة مرور قوية ما استخدمتها قبل.">
      <form onSubmit={submit} className="form" noValidate>
        <Field label="كلمة المرور الجديدة" hint="8 أحرف على الأقل، ويفضّل حرف كبير وصغير ورقم.">
          <div className="pw-wrap">
            <input type={show ? 'text' : 'password'} required dir="ltr" autoComplete="new-password" autoFocus minLength={8} maxLength={72} value={password} onChange={(e) => setPassword(e.target.value)} />
            <button type="button" className="pw-toggle" onClick={() => setShow((v) => !v)}>{show ? 'إخفاء' : 'إظهار'}</button>
          </div>
        </Field>
        <Field label="أعد كتابة كلمة المرور">
          <input type={show ? 'text' : 'password'} required dir="ltr" autoComplete="new-password" minLength={8} maxLength={72} value={confirm} onChange={(e) => setConfirm(e.target.value)} />
        </Field>
        {err && <div className="alert alert-error">{err}</div>}
        {expired && <Link to="/forgot-password" className="btn btn-white btn-block">اطلب رابط جديد</Link>}
        <button className="btn btn-sky btn-block btn-lg" disabled={busy}>{busy ? 'جاري الحفظ…' : 'حفظ كلمة المرور'}</button>
      </form>
    </AuthCard>
  );
}

export function VerifyEmail() {
  useNoIndex('تأكيد البريد');
  const [params] = useSearchParams();
  const [state, setState] = useState({ msg: 'جاري تأكيد بريدك…', ok: null });
  useEffect(() => {
    post('/auth/verify-email', { token: params.get('token') })
      .then((r) => setState({ msg: r?.message || 'تم تأكيد بريدك ✓', ok: true }))
      .catch((e) => setState({ msg: e.message, ok: false }));
  }, [params]);
  return (
    <AuthCard title="تأكيد البريد">
      <div className={`alert ${state.ok === false ? 'alert-error' : 'alert-ok'}`}>{state.msg}</div>
      <Link to="/">الرئيسية</Link>
    </AuthCard>
  );
}
