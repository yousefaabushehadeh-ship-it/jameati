#!/usr/bin/env bash
# تغيير باسوورد الأدمن و/أو مفتاح Tab، والقيم الجديدة بتنطبع على شاشتك بس.
#   sudo bash deploy/hetzner/rotate-secrets.sh            → الاثنين
#   sudo bash deploy/hetzner/rotate-secrets.sh admin      → باسوورد الأدمن بس
#   sudo bash deploy/hetzner/rotate-secrets.sh tab        → مفتاح Tab بس
# ملاحظة: تغيير BOOTSTRAP_ADMIN_PASSWORD بـ .env لحاله ما بيغيّر باسوورد أدمن موجود، عشان هيك السكربت بيعدّل قاعدة البيانات.
set -euo pipefail
cd "$(dirname "$0")/../.."
ENV_FILE=deploy/hetzner/.env
C=(docker compose -f deploy/hetzner/docker-compose.yml --env-file "$ENV_FILE")
WHAT="${1:-both}"
[ -f "$ENV_FILE" ] || { echo "ما لقيت $ENV_FILE"; exit 1; }

if [ "$WHAT" = both ] || [ "$WHAT" = admin ]; then
  ADMIN="$(grep '^BOOTSTRAP_ADMIN_EMAIL=' "$ENV_FILE" | cut -d= -f2- | tr -d '"' | tr 'A-Z' 'a-z')"
  [ -n "$ADMIN" ] || { echo "ما في BOOTSTRAP_ADMIN_EMAIL بـ .env"; exit 1; }
  NEWPW="$(openssl rand -base64 24 | tr -d '/+=' | cut -c1-20)"
  HASH="$("${C[@]}" exec -T web caddy hash-password --plaintext "$NEWPW")"   # bcrypt، بيقبله الباك إند
  case "$HASH" in '$2'*) ;; *) echo "❌ ما قدرت أعمل hash"; exit 1;; esac
  N="$("${C[@]}" exec -T db sh -c 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" -N jameati' 2>/dev/null <<SQL
UPDATE users SET password_hash='$HASH', enabled=1, deleted=0, updated_at=NOW(6) WHERE LOWER(email)='$ADMIN';
SELECT ROW_COUNT();
UPDATE refresh_tokens SET revoked_at=NOW(6) WHERE revoked_at IS NULL AND user_id IN (SELECT id FROM (SELECT id FROM users WHERE LOWER(email)='$ADMIN') u);
SQL
)"
  if [ "$(echo "$N" | head -1)" != 1 ]; then
    # الحساب مش موجود (تنصيب جديد مثلًا): بنخلي الباك إند ينشئه وهو بيقلع، وبعدين بنطفي bootstrap
    echo "ℹ️  ما لقيت حساب $ADMIN، رح أنشئه هلأ…"
    sed -i 's/^BOOTSTRAP_ADMIN_ENABLED=.*/BOOTSTRAP_ADMIN_ENABLED=true/; /^BOOTSTRAP_ADMIN_PASSWORD=/d' "$ENV_FILE"
    echo "BOOTSTRAP_ADMIN_PASSWORD=$NEWPW" >> "$ENV_FILE"
    "${C[@]}" up -d api >/dev/null
    CREATED=""
    for _ in $(seq 1 60); do
      sleep 5
      C2="$("${C[@]}" exec -T db sh -c 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" -N jameati' 2>/dev/null <<SQL
SELECT COUNT(*) FROM users WHERE LOWER(email)='$ADMIN';
SQL
)"
      [ "$(echo "$C2" | head -1)" = 1 ] && { CREATED=1; break; }
    done
    [ -n "$CREATED" ] || { sed -i 's/^BOOTSTRAP_ADMIN_ENABLED=.*/BOOTSTRAP_ADMIN_ENABLED=false/; s/^BOOTSTRAP_ADMIN_PASSWORD=.*/BOOTSTRAP_ADMIN_PASSWORD=/' "$ENV_FILE"; echo "❌ ما قدرت أنشئ حساب $ADMIN. ابعت ناتج: docker compose -f deploy/hetzner/docker-compose.yml logs --tail 40 api"; exit 1; }
  fi
  # الباسوورد القديم ما بيضل بـ .env، وbootstrap بيتطفى (إذا ضل شغال وفاضي، الباك إند ما بيقلع)
  sed -i 's/^BOOTSTRAP_ADMIN_ENABLED=.*/BOOTSTRAP_ADMIN_ENABLED=false/; s/^BOOTSTRAP_ADMIN_PASSWORD=.*/BOOTSTRAP_ADMIN_PASSWORD=/' "$ENV_FILE"
fi

if [ "$WHAT" = both ] || [ "$WHAT" = tab ]; then
  NEWKEY="$(openssl rand -hex 24)"
  sed -i '/^INTEGRATION_API_KEY=/d' "$ENV_FILE"; echo "INTEGRATION_API_KEY=$NEWKEY" >> "$ENV_FILE"
fi

"${C[@]}" up -d api >/dev/null   # بيعيد تشغيل الباك إند بالإعدادات الجديدة

# نجرب الدخول بالباسوورد الجديد من السيرفر نفسه، عشان نتأكد إنه شغال قبل ما تجربه إنت
if [ -n "${NEWPW:-}" ]; then
  DOMAIN="$(grep '^SITE_DOMAIN=' "$ENV_FILE" | cut -d= -f2- | tr -d '"')"
  LOGIN_OK=""
  for _ in $(seq 1 36); do
    CODE="$(curl -s -o /dev/null -w '%{http_code}' -X POST "https://$DOMAIN/api/v1/auth/login" \
      -H 'Content-Type: application/json' -d "{\"email\":\"$ADMIN\",\"password\":\"$NEWPW\"}" || true)"
    case "$CODE" in 200) LOGIN_OK=1; break;; 400|401|403) break;; esac
    sleep 5   # الباك إند لسا بيقلع
  done
fi
echo
echo "⚠️  هالقيم إلك بس: احفظها عندك وما تلصقها بأي شات."
if [ -n "${NEWPW:-}" ]; then
  echo "👤 إيميل الأدمن (اكتبه هيك بالضبط): $ADMIN"
  echo "🔒 الباسوورد الجديد: $NEWPW"
  if [ -n "$LOGIN_OK" ]; then echo "✅ جربت الدخول من السيرفر ونجح. انسخ الباسوورد (ما تكتبه بإيدك) وادخل من https://$DOMAIN/login"
  else echo "⚠️  الدخول ما نجح من السيرفر (آخر رد: $CODE). استنى دقيقة وجرب، وإذا ما زبط ابعت هالرقم بس."; fi
fi
[ -n "${NEWKEY:-}" ] && echo "🔑 مفتاح Tab الجديد (X-API-Key): $NEWKEY   ← حطه بوكيل واتساب، القديم بطّل يشتغل"
