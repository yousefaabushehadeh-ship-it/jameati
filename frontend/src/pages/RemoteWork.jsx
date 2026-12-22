import { useState } from 'react';
import { useSeo } from '../lib/seo';
import Icon from '../components/Icon';
import { Link } from 'react-router-dom';
import { CURRENCIES, REMOTE_JOBS_PATH, REMOTE_PACKAGES, detectCurrency, packageMessage, saveCurrency, waLink } from '../lib/remoteWork';

const STEPS = [
  ['file', 'أرسل لنا', 'رابط إعلان الوظيفة ومؤهلاتك وخبراتك عبر واتساب.'],
  ['search', 'نحلّل', 'مدى توافقك مع شروط الوظيفة.'],
  ['check', 'نحدد لك', 'الباقة المناسبة ونبدأ العمل على ملفك.'],
];

export default function RemoteWork() {
  useSeo({
    title: 'وظائف عن بعد بالسعودية أو الأردن',
    description: 'تبحث عن وظيفة عن بُعد في السعودية أو الأردن؟ أرسل رابط الوظيفة ومؤهلاتك لجامعتي على واتساب +962 79 285 8151، نحلّل توافقك ونجهّز سيرة ذاتية ورسالة تقديم أو نقدّم عنك. الباقات من 150 ريال أو 30 دينار.',
    path: '/remote-work',
  });
  const [cur, setCur] = useState(detectCurrency);
  const pick = (c) => { setCur(c); saveCurrency(c); };

  return (
    <>
      <section className="plans-hero">
        <div className="container">
          <span className="pill-ghost pill-gold"><Icon name="globe" size={15} /> باقات جامعتي للعمل عن بُعد</span>
          <h1>وظائف عن بعد بالسعودية أو الأردن</h1>
          <p>لقيت وظيفة تناسب طموحك؟ أرسل لنا رابط إعلان الوظيفة ومؤهلاتك وخبراتك. نحلّل مدى توافقك مع شروطها، ونحدد لك الباقة المناسبة.</p>
          <a className="btn btn-gold btn-lg rw-hero-cta" href={waLink(packageMessage())} target="_blank" rel="noopener noreferrer">
            <Icon name="whatsapp" size={20} /> أرسل رابط الوظيفة عبر واتساب
          </a>
          <p><Link to={REMOTE_JOBS_PATH} className="rw-jobs-link">ما لقيت وظيفة بعد؟ تصفّح وظائف عن بُعد متاحة للتقديم من السعودية ←</Link></p>

          <div className="rw-cur" role="group" aria-label="العملة">
            <span>الأسعار حسب بلدك:</span>
            {Object.entries(CURRENCIES).map(([c, info]) => (
              <button key={c} type="button" className={cur === c ? 'on' : ''} aria-pressed={cur === c} onClick={() => pick(c)}>
                {info.country} · {info.label}
              </button>
            ))}
          </div>

          <div className="plans rw-plans">
            {REMOTE_PACKAGES.map((p) => (
              <div key={p.code} className={`plan ${p.featured ? 'plan-on' : ''}`}>
                <span className="rw-num">{p.n}</span>
                <h3>{p.title}</h3>
                <span className="muted-xs">{p.when}:</span>
                <div className="price">{p.price[cur]} <small>{CURRENCIES[cur].label}</small></div>
                <ul>{p.perks.map((k) => <li key={k}><Icon name="check" size={18} /> {k}</li>)}</ul>
                <a
                  className={`btn btn-block btn-lg ${p.featured ? 'btn-sky' : 'btn-outline'}`}
                  href={waLink(packageMessage(p, cur))}
                  target="_blank"
                  rel="noopener noreferrer"
                >
                  <Icon name="whatsapp" size={18} /> اطلب الباقة عبر واتساب
                </a>
              </div>
            ))}
          </div>
        </div>
      </section>

      <section className="container section">
        <div className="rw-steps">
          {STEPS.map(([icon, t, d], i) => (
            <div key={t} className="card rw-step">
              <span className="tile-icon"><Icon name={icon} size={24} /></span>
              <div>
                <span className="eyebrow">الخطوة {i + 1}</span>
                <h3>{t}</h3>
                <p className="muted">{d}</p>
              </div>
            </div>
          ))}
        </div>
        <div className="alert alert-warn rw-note">
          <Icon name="info" size={18} />
          <span>كل ملف ومسار يُجهّز خصيصًا لك وللوظيفة، بمراجعة بشرية متخصصة. القبول النهائي قرار الشركة المعلنة.</span>
        </div>
        <div className="cta-gold">
          <h2>تواصل معنا عبر واتساب</h2>
          <p>أرسل رابط الوظيفة ومؤهلاتك، ونرد عليك بالباقة المناسبة.</p>
          <a className="btn btn-white btn-lg" href={waLink(packageMessage())} target="_blank" rel="noopener noreferrer">
            <Icon name="whatsapp" size={20} /> <span dir="ltr">+962 79 285 8151</span>
          </a>
        </div>
      </section>
    </>
  );
}
