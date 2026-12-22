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
UPDATE users SET password_hash='$HASH', updated_at=NOW(6) WHERE LOWER(email)='$ADMIN';
SELECT ROW_COUNT();
UPDATE refresh_tokens SET revoked_at=NOW(6) WHERE revoked_at IS NULL AND user_id IN (SELECT id FROM (SELECT id FROM users WHERE LOWER(email)='$ADMIN') u);
SQL
)"
  [ "$(echo "$N" | head -1)" = 1 ] || { echo "❌ ما لقيت حساب $ADMIN بقاعدة البيانات"; exit 1; }
  # الباسوورد القديم ما بيضل بـ .env، وbootstrap بيتطفى (إذا ضل شغال وفاضي، الباك إند ما بيقلع)
  sed -i 's/^BOOTSTRAP_ADMIN_ENABLED=.*/BOOTSTRAP_ADMIN_ENABLED=false/; s/^BOOTSTRAP_ADMIN_PASSWORD=.*/BOOTSTRAP_ADMIN_PASSWORD=/' "$ENV_FILE"
fi

if [ "$WHAT" = both ] || [ "$WHAT" = tab ]; then
  NEWKEY="$(openssl rand -hex 24)"
  sed -i '/^INTEGRATION_API_KEY=/d' "$ENV_FILE"; echo "INTEGRATION_API_KEY=$NEWKEY" >> "$ENV_FILE"
fi

"${C[@]}" up -d api >/dev/null   # بيعيد تشغيل الباك إند بالإعدادات الجديدة
echo
echo "⚠️  هالقيم إلك بس: احفظها عندك وما تلصقها بأي شات."
[ -n "${NEWPW:-}" ] && echo "👤 الأدمن: $ADMIN   الباسوورد الجديد: $NEWPW"
[ -n "${NEWKEY:-}" ] && echo "🔑 مفتاح Tab الجديد (X-API-Key): $NEWKEY   ← حطه بوكيل واتساب، القديم بطّل يشتغل"
