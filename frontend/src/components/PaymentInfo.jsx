import { useState } from 'react';
import Icon from './Icon';
import { PAYMENT } from '../lib/payment';
import { detectCurrency, saveCurrency } from '../lib/remoteWork';

// نفس تخمين البلد تبع صفحة العمل عن بُعد: الأردن -> حساب الأردن، غير هيك -> حساب السعودية
const COUNTRIES = [
  { code: 'SAR', key: 'saudi', name: 'السعودية', flag: '🇸🇦' },
  { code: 'JOD', key: 'jordan', name: 'الأردن', flag: '🇯🇴' },
];

function CopyBtn({ value }) {
  const [done, setDone] = useState(false);
  const copy = async () => {
    try { await navigator.clipboard.writeText(value); setDone(true); setTimeout(() => setDone(false), 1800); } catch { /* المتصفح منع النسخ */ }
  };
  return (
    <button type="button" className={`pay-copy ${done ? 'on' : ''}`} onClick={copy} aria-label="نسخ">
      {done ? <><Icon name="check" size={15} /> تم النسخ</> : 'نسخ'}
    </button>
  );
}

function BankCard({ bank, flag }) {
  return (
    <div className="pay-card">
      <div className="pay-card-head"><span aria-hidden="true">{flag}</span> {bank.title}</div>
      <dl className="pay-card-body">
        {bank.fields.map((f) => (
          <div className="pay-row" key={f.label}>
            <dt>{f.label}</dt>
            <dd>
              <span className={f.mono ? 'pay-mono' : ''} dir={f.ltr ? 'ltr' : undefined}>{f.value}</span>
              {f.copy !== false && <CopyBtn value={f.value} />}
            </dd>
          </div>
        ))}
      </dl>
    </div>
  );
}

/** معلومات الدفع البنكي حسب بلد الزائر (السعودية أو الأردن) مع زر تبديل ورقم التواصل */
export default function PaymentInfo({ compact = false }) {
  const c = PAYMENT.contact;
  const [code, setCode] = useState(detectCurrency);
  const country = COUNTRIES.find((x) => x.code === code) || COUNTRIES[0];
  const pick = (v) => { setCode(v); saveCurrency(v); };
  return (
    <div className={`pay-info ${compact ? 'pay-info-compact' : ''}`}>
      {!compact && (
        <div className="pay-info-head">
          <span className="eyebrow">STEAM Village · مركز خبراء التعليم المستقبلي</span>
          <h2>معلومات الدفع البنكي</h2>
          <p className="muted">طلعنالك حساب بلدك. إذا بتحوّل من البلد الثاني اختاره تحت.</p>
        </div>
      )}
      <div className="rw-cur pay-switch" role="group" aria-label="بلد التحويل">
        <span>بتحوّل من:</span>
        {COUNTRIES.map((x) => (
          <button key={x.code} type="button" className={country.code === x.code ? 'on' : ''} aria-pressed={country.code === x.code} onClick={() => pick(x.code)}>
            {x.flag} {x.name}
          </button>
        ))}
      </div>
      <BankCard bank={PAYMENT[country.key]} flag={country.flag} />
      <div className="pay-contact">
        <span className="muted">للاستفسار والتواصل عن معلومات الدفع</span>
        <a className="btn btn-sky" href={c.wa} target="_blank" rel="noopener noreferrer">
          <Icon name="whatsapp" size={18} /> {c.name} <span dir="ltr">{c.phone}</span>
        </a>
      </div>
    </div>
  );
}
