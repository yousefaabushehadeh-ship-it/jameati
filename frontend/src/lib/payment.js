// معلومات الدفع البنكي (من بطاقة STEAM Village الرسمية). عدّلها هون فقط.
export const PAYMENT = {
  saudi: {
    title: 'التحويل البنكي من السعودية',
    fields: [
      { label: 'اسم المستفيد', value: 'WALEED MUATH HASSAN ABU SHHADAH', ltr: true },
      { label: 'رقم الآيبان', value: 'SA8036036036000481851935', ltr: true, mono: true },
    ],
  },
  jordan: {
    title: 'التحويل البنكي من الأردن',
    fields: [
      { label: 'اسم البنك', value: 'بنك الاتحاد', copy: false },
      { label: 'اسم كليك (CliQ)', value: 'EECTL', ltr: true, mono: true },
      { label: 'رقم الحساب', value: '0240169243215101', ltr: true, mono: true },
      { label: 'اسم الحساب', value: 'مركز خبراء التعليم المستقبلي للتدريب واللغات' },
    ],
  },
  contact: { name: 'م. بنان البنا', phone: '0792858151', wa: 'https://wa.me/962792858151' },
};
