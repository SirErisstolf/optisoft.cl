#!/bin/bash
# Deploys the optisoft.cl site to cPanel's public_html over FTPS.
#
# SAFETY: public_html also holds other sites' folders (e.g. mi-negocio.optisoft.cl),
# .htaccess, .well-known and cgi-bin. So this script NEVER mirrors the whole folder with
# --delete. It only uploads the site's own files: index.html, favicon.svg, robots.txt,
# sitemap.xml and the assets/ folder (only assets/ is synced with --delete, inside itself).
#
# Usage: ./deploy.sh            upload
#        ./deploy.sh --dry-run  show what would change in assets/, upload nothing
set -e
cd "$(dirname "$0")"

if [ ! -f .ftpconfig ]; then
  echo "❌ Missing .ftpconfig (copy .ftpconfig.example and fill it in)."
  exit 1
fi
source .ftpconfig
: "${FTP_HOST:?FTP_HOST not defined in .ftpconfig}"
: "${FTP_USER:?FTP_USER not defined in .ftpconfig}"
: "${FTP_PASS:?FTP_PASS not defined in .ftpconfig}"
: "${FTP_REMOTE_PATH:?FTP_REMOTE_PATH not defined in .ftpconfig}"
command -v lftp >/dev/null 2>&1 || { echo "❌ lftp is not installed: brew install lftp"; exit 1; }

FILES="index.html favicon.svg robots.txt sitemap.xml"
for f in $FILES; do [ -s "$f" ] || { echo "❌ $f is missing or empty"; exit 1; }; done
[ -d assets ] || { echo "❌ assets/ is missing"; exit 1; }

DRY=""
if [ "$1" = "--dry-run" ] || [ "$1" = "-n" ]; then DRY="--dry-run"; echo "🔍 Dry run (nothing will be uploaded)"; fi

SCRIPT=$(mktemp -t optisoft_deploy.XXXXXX)
trap 'rm -f "$SCRIPT"' EXIT
{
  echo "set ftp:ssl-allow yes"
  echo "set ftp:ssl-force yes"
  echo "set ssl:verify-certificate no"
  echo "set net:timeout 15"
  echo "set net:max-retries 2"
  echo "open -u \"$FTP_USER\",\"$FTP_PASS\" \"$FTP_HOST\""
  echo "cd \"$FTP_REMOTE_PATH\" || exit 1"
  echo "mirror --reverse --delete --verbose $DRY --exclude-glob .DS_Store ./assets ./assets"
  if [ -z "$DRY" ]; then
    for f in $FILES; do echo "put $f"; done
  fi
  echo "bye"
} > "$SCRIPT"

echo "🚀 Deploying optisoft.cl ..."
lftp -f "$SCRIPT"
if [ -z "$DRY" ]; then
  echo "✅ Done. ${SITE_URL:-}"
else
  echo "✅ Dry run done."
fi
