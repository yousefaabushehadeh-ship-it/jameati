# نشر جامعتي على Hetzner (سيرفر واحد لكل اشي)

السيرفر الواحد بيشغّل 3 أشياء بـ Docker:
- **db**: MySQL 8.4 (البيانات محفوظة بـ volume)
- **api**: الباك إند (Spring Boot)
- **web**: الموقع (React) عن طريق Caddy، مع شهادة HTTPS تلقائية

الموقع والـ API على نفس الدومين، فما في مشاكل CORS أو كوكيز.

## 1) اعمل السيرفر
بـ Hetzner Cloud → **Add Server**:
- Location: Falkenstein أو Nuremberg أو Helsinki
- Image: **Ubuntu 24.04**
- Type: **CX23** (2 vCPU / 4GB) أو أكبر. بيشتغل كمان على سيرفر **1GB** (السكربت بيعمل swap 4GB وبيخفف إعدادات Java و MySQL لحاله)، بس بيكون أبطأ. بتقدر تكبّره بعدين من **Rescale** بدون ما تخسر البيانات.
- SSH key: ضيف مفتاحك، أو خليه يبعتلك باسوورد root على الإيميل
- خلي IPv4 مفعّل

## 2) ادخل على السيرفر وشغّل سطرين
من PowerShell على جهازك:
```
ssh root@IP-السيرفر
```
بعدين جوا السيرفر:
```
git clone https://github.com/yousefaabushehadeh-ship-it/jameati.git
cd jameati && bash deploy/hetzner/setup.sh
```
رح يسألك عن إيميل الأدمن، وبعد 5 لـ 10 دقايق بيطبعلك:
- رابط الموقع (مثلاً `https://1.2.3.4.sslip.io`)
- مفتاح Tab ورابط استقبال الفرص
- إيميل وباسوورد الأدمن

## دومين خاص (اختياري)
1. بلوحة الدومين (مثلاً Namecheap ← Domain List ← Manage ← **Advanced DNS**):
   - احذف أي سجل قديم لـ `@` و `www` (CNAME أو URL Redirect تبع الـ parking)
   - ضيف **A Record**: Host `@` ← Value `IP السيرفر`
   - ضيف **A Record**: Host `www` ← Value `IP السيرفر`
2. استنى 5 لـ 30 دقيقة، وبعدين على السيرفر:
```
cd ~/jameati && git pull && bash deploy/hetzner/set-domain.sh example.com
```
السكربت بيتأكد من الـ DNS، بيغيّر الإعدادات (الكوكيز، CORS، روابط الإيميل)، وبيطلع شهادة HTTPS لحاله. `www` بتحوّل للدومين الأساسي.

## تحديث بعد أي تعديل بالكود
السيرفر بيشيك GitHub **كل 10 دقايق** وبينزّل أي تعديل جديد لحاله (السجل: `/var/log/jameati-update.log`).
إذا بدك تحدّث فورًا:
```
cd jameati && bash deploy/hetzner/setup.sh
```

## باسوورد الأدمن والإيميل
- نسيت باسوورد الأدمن؟ على السيرفر: `bash ~/jameati/deploy/hetzner/rotate-secrets.sh admin`. بيعمل باسوورد جديد، بيجرب الدخول فيه بنفسه، وبيقلك إذا نجح.
- عشان توصل روابط "نسيت كلمة المرور" للمستخدمين لازم إيميل يبعت منه: `bash ~/jameati/deploy/hetzner/set-mail.sh`
  (مع Gmail: فعّل التحقق بخطوتين، وبعدين اعمل App Password من https://myaccount.google.com/apppasswords وحطه لما يسألك).

## أوامر مفيدة
```
docker compose -f deploy/hetzner/docker-compose.yml --env-file deploy/hetzner/.env ps
docker compose -f deploy/hetzner/docker-compose.yml --env-file deploy/hetzner/.env logs -f api
```

## نسخة احتياطية لقاعدة البيانات
```
docker compose -f deploy/hetzner/docker-compose.yml --env-file deploy/hetzner/.env exec -T db \
  sh -c 'mysqldump -u root -p"$MYSQL_ROOT_PASSWORD" jameati' | gzip > backup-$(date +%F).sql.gz
```
(أو فعّل **Backups** من لوحة Hetzner، بتزيد 20% على سعر السيرفر.)

## نقل الموقع لسيرفر جديد (أي استضافة Ubuntu)
1. **على السيرفر القديم**: `cd ~/jameati && git pull && sudo bash deploy/hetzner/backup.sh`
   بيطلع ملف `/root/jameati-backup-<التاريخ>.tar.gz` فيه قاعدة البيانات والملفات المرفوعة وملف `.env` (أسرار، لا ترفعه على GitHub).
2. **على السيرفر الجديد** (Ubuntu 24.04): انقل الملف من القديم، واسترجعه:
   ```
   scp root@IP-القديم:/root/jameati-backup-*.tar.gz /root/
   git clone https://github.com/yousefaabushehadeh-ship-it/jameati.git && cd jameati
   sudo bash deploy/hetzner/restore.sh /root/jameati-backup-*.tar.gz
   ```
   نفس الباسووردات ونفس مفتاح Tab، فما في داعي تغيّر اشي بـ Tab.
3. افحص الموقع على السيرفر الجديد، بعدين غيّر سجلات A لـ `@` و `www` بـ Namecheap للـ IP الجديد (خلي سجل TXT تبع الإيميل). Caddy بيطلع شهادة HTTPS لحاله.
4. خلي السيرفر القديم أسبوع على الأقل قبل ما تحذفه.

### ملاحظات Contabo
- اختار صورة **Ubuntu 24.04** وقت الطلب. إيميل الترحيب بيجيب IP السيرفر وباسوورد root.
- ادخل من PowerShell: `ssh root@IP-الجديد` (أو من VNC بلوحة Contabo إذا SSH ما زبط).
- أمر `scp` بالخطوة 2 بيسألك عن باسوورد root تبع السيرفر **القديم**.
- قبل ما تغيّر الـ DNS، بتقدر تفحص الموقع الجديد من جهازك بـ `curl -k --resolve jamieati.org:443:IP-الجديد https://jamieati.org/api/v1/public/opportunities?size=1`
