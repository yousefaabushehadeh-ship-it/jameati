import { useSeo } from '../lib/seo';
import PaymentInfo from '../components/PaymentInfo';

export default function Payment() {
  useSeo({ title: 'معلومات الدفع البنكي', description: 'معلومات التحويل البنكي لخدمات جامعتي من السعودية (آيبان) ومن الأردن (بنك الاتحاد وكليك).', path: '/payment' });
  return (
    <section className="container section">
      <PaymentInfo />
    </section>
  );
}
