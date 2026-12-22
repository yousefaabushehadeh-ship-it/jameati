#!/usr/bin/env bash
# استرجاع نسخة backup.sh على سيرفر جديد (بعد git clone للريبو).
#   sudo bash deploy/hetzner/restore.sh /root/jameati-backup-XXXX.tar.gz
# بيرجّع .env نفسه (نفس الباسووردات ومفتاح Tab)، بيستورد قاعدة البيانات والملفات، وبيشغّل الموقع.
set -euo pipefail
cd "$(dirname "$0")/../.."
REPO_DIR="$(pwd)"
BACKUP="${1:-}"
[ -f "$BACKUP" ] || { echo "استعمال: sudo bash deploy/hetzner/restore.sh <ملف النسخة>"; exit 1; }
[ "$(id -u)" -eq 0 ] || { echo "شغّله بـ sudo"; exit 1; }
ENV_FILE=deploy/hetzner/.env
COMPOSE=(docker compose -f deploy/hetzner/docker-compose.yml --env-file "$ENV_FILE")
WORK="$(mktemp -d)"; trap 'rm -rf "$WORK"' EXIT
tar xzf "$BACKUP" -C "$WORK"
[ -f "$WORK/db.sql" ] && [ -f "$WORK/env" ] || { echo "الملف مش نسخة من backup.sh"; exit 1; }
cat "$WORK/info.txt" 2>/dev/null || true

# Docker و swap والجدار الناري: نفس خطوات setup.sh
if ! command -v docker >/dev/null 2>&1 || ! docker compose version >/dev/null 2>&1; then
  curl -fsSL https://get.docker.com | sh || { apt-get update -y; apt-get install -y docker.io docker-compose-v2; }
  systemctl enable --now docker
fi
MEM_MB=$(awk '/MemTotal/ {print int($2/1024)}' /proc/meminfo)
if ! swapon --show | grep -q .; then
  SWAP_GB=2; [ "$MEM_MB" -lt 2500 ] && SWAP_GB=4
  fallocate -l "${SWAP_GB}G" /swapfile && chmod 600 /swapfile && mkswap /swapfile >/dev/null && swapon /swapfile
  grep -q '/swapfile' /etc/fstab || echo '/swapfile none swap sw 0 0' >> /etc/fstab
fi
if command -v ufw >/dev/null 2>&1; then ufw allow 22/tcp >/dev/null; ufw allow 80/tcp >/dev/null; ufw allow 443 >/dev/null; ufw --force enable >/dev/null; fi

[ -f "$ENV_FILE" ] && cp "$ENV_FILE" "$ENV_FILE.before-restore"
install -m 600 "$WORK/env" "$ENV_FILE"
# السيرفر القديم كان 1GB؛ إذا الجديد أكبر، شيل إعدادات توفير الذاكرة
if [ "$MEM_MB" -ge 2500 ]; then
  sed -i '/^# سيرفر صغير/d;/^JAVA_OPTS=/d;/^MYSQL_BUFFER_POOL=/d;/^MYSQL_PERF_SCHEMA=/d' "$ENV_FILE"
  echo 'JAVA_OPTS="-Xmx1g -XX:+UseSerialGC"' >> "$ENV_FILE"
fi
# حساب الأدمن موجود بقاعدة البيانات، ما في داعي ينعمل من جديد
sed -i 's/^BOOTSTRAP_ADMIN_ENABLED=.*/BOOTSTRAP_ADMIN_ENABLED=false/' "$ENV_FILE"

echo "==> تشغيل قاعدة البيانات واستيراد النسخة"
"${COMPOSE[@]}" up -d db
for _ in $(seq 1 60); do "${COMPOSE[@]}" exec -T db sh -c 'mysqladmin ping -h 127.0.0.1 -uroot -p"$MYSQL_ROOT_PASSWORD" --silent' 2>/dev/null && break; sleep 3; done
sleep 5
"${COMPOSE[@]}" exec -T db sh -c 'exec mysql -uroot -p"$MYSQL_ROOT_PASSWORD" --default-character-set=utf8mb4' < "$WORK/db.sql"

echo "==> استرجاع الملفات المرفوعة"
docker volume create jameati_api-data >/dev/null
docker run --rm -v jameati_api-data:/data -v "$WORK":/in:ro alpine sh -c 'tar xzf /in/api-data.tar.gz -C /data'

echo "==> بناء وتشغيل الموقع (5 لـ 10 دقايق)"
"${COMPOSE[@]}" up -d --build

echo "*/10 * * * * root bash $REPO_DIR/deploy/hetzner/auto-update.sh >> /var/log/jameati-update.log 2>&1" > /etc/cron.d/jameati-update
chmod 644 /etc/cron.d/jameati-update

for _ in $(seq 1 90); do
  "${COMPOSE[@]}" exec -T api curl -fsS http://localhost:8080/actuator/health >/dev/null 2>&1 && { READY=true; break; }
  sleep 5
done
"${COMPOSE[@]}" exec -T db sh -c 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" -N -e "select count(*) from jameati.opportunities"' 2>/dev/null | sed 's/^/عدد الفرص بقاعدة البيانات: /' || true
[ "${READY:-false}" = true ] && echo "✅ الباك إند شغال. الخطوة الجاية: غيّر سجلات A للدومين لـ IP هالسيرفر." || echo "⚠️ الباك إند لسا ما جهز: docker compose -f deploy/hetzner/docker-compose.yml logs -f api"
