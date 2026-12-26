#!/usr/bin/env bash
# ضبط الإيميل عشان توصل روابط "نسيت كلمة المرور" وتأكيد البريد.
#   bash deploy/hetzner/set-mail.sh
# بيسألك عن بيانات SMTP (مثلًا Gmail مع "App Password")، وبيحفظها بـ .env بس، وما بيطبع الباسوورد.
set -euo pipefail
cd "$(dirname "$0")/../.."
ENV_FILE=deploy/hetzner/.env
C=(docker compose -f deploy/hetzner/docker-compose.yml --env-file "$ENV_FILE")
[ -f "$ENV_FILE" ] || { echo "ما لقيت $ENV_FILE"; exit 1; }

read -r -p "سيرفر SMTP [smtp.gmail.com]: " HOST < /dev/tty; HOST="${HOST:-smtp.gmail.com}"
read -r -p "المنفذ [587]: " PORT < /dev/tty; PORT="${PORT:-587}"
read -r -p "الإيميل اللي رح يبعت منه: " USER_ < /dev/tty
[ -n "$USER_" ] || { echo "❌ لازم تكتب الإيميل"; exit 1; }
read -r -s -p "باسوورد التطبيق (App Password، ما رح يبين وانت بتكتب): " PASS < /dev/tty; echo
PASS="$(printf '%s' "$PASS" | tr -d ' ')"   # Gmail بيعرضه بمسافات
[ -n "$PASS" ] || { echo "❌ لازم تكتب الباسوورد"; exit 1; }
read -r -p "اسم المرسل بالإنجليزي [Jameati]: " NAME < /dev/tty; NAME="${NAME:-Jameati}"

sed -i '/^SMTP_HOST=/d;/^SMTP_PORT=/d;/^SMTP_USERNAME=/d;/^SMTP_PASSWORD=/d;/^SMTP_AUTH=/d;/^SMTP_STARTTLS=/d;/^MAIL_FROM=/d' "$ENV_FILE"
{
  echo "SMTP_HOST=$HOST"
  echo "SMTP_PORT=$PORT"
  echo "SMTP_USERNAME=$USER_"
  echo "SMTP_PASSWORD=$PASS"
  echo "SMTP_AUTH=true"
  echo "SMTP_STARTTLS=true"
  echo "MAIL_FROM=\"$NAME <$USER_>\""
} >> "$ENV_FILE"

"${C[@]}" up -d api >/dev/null
echo "✅ انحفظ. بعد دقيقة جرّب \"نسيت كلمة المرور\" من الموقع، وشوف الوارد والسبام."
