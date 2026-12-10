import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import Icon from './Icon';

export const PRICES = { APPLY: 150, ANNUAL: 25 };

// زر "قدّم معنا" بصفحة المنحة: بيوضح الخدمة قبل ما يروح الطالب على الدفع
export default function ApplyWithUs({ o, compact = false }) {
  const [open, setOpen] = useState(false);
  return (
    <>
      {compact ? (
        <button type="button" className="link-btn" onClick={() => setOpen(true)}>قدّم معنا ←</button>
      ) : (
        <div className="apply-box">
          <strong><Icon name="cap" size={18} /> بدك نقدّم معك؟</strong>
          <p className="muted small">فريق جامعتي بيقدّملك هالمنحة خطوة بخطوة.</p>
          <button type="button" className="btn btn-gold btn-block btn-lg" onClick={() => setOpen(true)}>قدّم معنا</button>
        </div>
      )}
      {open && <ApplyDialog o={o} onClose={() => setOpen(false)} />}
    </>
  );
}

function ApplyDialog({ o, onClose }) {
  const [ok, setOk] = useState(false);
  useEffect(() => {
    const k = (e) => e.key === 'Escape' && onClose();
    document.addEventListener('keydown', k);
    document.body.style.overflow = 'hidden';
    return () => { document.removeEventListener('keydown', k); document.body.style.overflow = ''; };
  }, [onClose]);

  return (
    <div className="modal-back" onClick={onClose}>
      <div className="modal" role="dialog" aria-modal="true" aria-labelledby="apply-title" onClick={(e) => e.stopPropagation()}>
        <button type="button" className="modal-x" onClick={onClose} aria-label="إغلاق">×</button>
        <span className="eyebrow">خدمة تقديم المنحة</span>
        <h2 id="apply-title">نقدّم معك على {o.title}</h2>
        <div className="price price-navy">{PRICES.APPLY} <small>د.أ</small> <span className="muted-xs">مرة وحدة</span></div>
        <ul className="modal-list">
          <li><Icon name="check" size={18} /> نقدّملك المنحة بأدق التفاصيل وبكل عناية.</li>
          <li><Icon name="check" size={18} /> نراجع أوراقك وشهاداتك ونجهّز رسالة الدافع معك.</li>
          <li><Icon name="check" size={18} /> نضل معك ونساعدك لآخر لحظة.</li>
        </ul>
        <div className="alert alert-warn">
          <Icon name="info" size={18} />
          <span>القبول قرار الجهة المانحة، فما بنقدر نضمنلك المنحة 100%. اللي بنضمنه إنه طلبك يطلع بأفضل شكل.</span>
        </div>
        <label className="modal-check">
          <input type="checkbox" checked={ok} onChange={(e) => setOk(e.target.checked)} />
          فهمت، وبدي أكمل
        </label>
        <Link
          className={`btn btn-sky btn-block btn-lg ${ok ? '' : 'disabled'}`}
          aria-disabled={!ok}
          to={ok ? `/membership?plan=CONSULTATION&for=${encodeURIComponent(o.slug)}` : '#'}
          onClick={(e) => { if (!ok) e.preventDefault(); }}
        >
          متابعة للدفع <Icon name="arrow" size={16} />
        </Link>
        <p className="muted-xs modal-foot">
          بدك بس استشارة؟ <Link to="/membership?plan=ANNUAL">الاشتراك السنوي بـ {PRICES.ANNUAL} د.أ</Link> فيه استشارة ودورات وأدلة.
        </p>
      </div>
    </div>
  );
}
