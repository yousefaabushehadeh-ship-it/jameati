#!/usr/bin/env bash
# نسخة احتياطية كاملة لجامعتي (قاعدة البيانات + الملفات المرفوعة + ملف الأسرار .env) بملف واحد.
#   sudo bash deploy/hetzner/backup.sh            → /root/jameati-backup-<التاريخ>.tar.gz
# الملف فيه أسرار (باسووردات ومفتاح Tab): لا تحطه على GitHub ولا تبعته لحدا.
set -euo pipefail
cd "$(dirname "$0")/../.."
ENV_FILE=deploy/hetzner/.env
COMPOSE=(docker compose -f deploy/hetzner/docker-compose.yml --env-file "$ENV_FILE")
[ -f "$ENV_FILE" ] || { echo "ما لقيت $ENV_FILE"; exit 1; }

STAMP="$(date -u +%Y%m%d-%H%M)"
WORK="$(mktemp -d)"; trap 'rm -rf "$WORK"' EXIT
OUT="${1:-/root/jameati-backup-$STAMP.tar.gz}"
umask 077

echo "==> نسخ قاعدة البيانات"
"${COMPOSE[@]}" up -d db >/dev/null
for _ in $(seq 1 60); do "${COMPOSE[@]}" exec -T db sh -c 'mysqladmin ping -h 127.0.0.1 -uroot -p"$MYSQL_ROOT_PASSWORD" --silent' 2>/dev/null && break; sleep 3; done
"${COMPOSE[@]}" exec -T db sh -c 'exec mysqldump -uroot -p"$MYSQL_ROOT_PASSWORD" --single-transaction --routines --triggers --events --default-character-set=utf8mb4 --databases jameati' > "$WORK/db.sql"
grep -q "Dump completed" "$WORK/db.sql" || { echo "❌ نسخ قاعدة البيانات ما كمل"; exit 1; }

echo "==> نسخ الملفات المرفوعة (/app/data)"
VOL=jameati_api-data
docker run --rm -v "$VOL":/data:ro -v "$WORK":/out alpine tar czf /out/api-data.tar.gz -C /data .

cp "$ENV_FILE" "$WORK/env"
git rev-parse HEAD > "$WORK/commit.txt"
{ echo "tables: $(grep -c '^CREATE TABLE' "$WORK/db.sql")"; echo "db.sql bytes: $(wc -c < "$WORK/db.sql")"; } > "$WORK/info.txt"

tar czf "$OUT" -C "$WORK" .
echo
cat "$WORK/info.txt"
echo "✅ النسخة جاهزة: $OUT  ($(du -h "$OUT" | cut -f1))"
