import { useState } from 'react';
import Icon from './Icon';
import { PAYMENT } from '../lib/payment';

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

/** بطاقة معلومات الدفع البنكي (السعودية + الأردن) مع رقم التواصل */
export default function PaymentInfo({ compact = false }) {
  const c = PAYMENT.contact;
  return (
    <div className={`pay-info ${compact ? 'pay-info-compact' : ''}`}>
      {!compact && (
        <div className="pay-info-head">
          <span className="eyebrow">STEAM Village · مركز خبراء التعليم المستقبلي</span>
          <h2>معلومات الدفع البنكي</h2>
          <p className="muted">حوّل المبلغ على الحساب المناسب لبلدك، وبعدها ابعتلنا صورة الإيصال.</p>
        </div>
      )}
      <div className="pay-grid">
        <BankCard bank={PAYMENT.saudi} flag="🇸🇦" />
        <BankCard bank={PAYMENT.jordan} flag="🇯🇴" />
      </div>
      <div className="pay-contact">
        <span className="muted">للاستفسار والتواصل عن معلومات الدفع</span>
        <a className="btn btn-sky" href={c.wa} target="_blank" rel="noopener noreferrer">
          <Icon name="whatsapp" size={18} /> {c.name} <span dir="ltr">{c.phone}</span>
        </a>
      </div>
    </div>
  );
}
