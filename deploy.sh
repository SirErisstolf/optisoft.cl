#!/bin/bash
set -e

cd "$(dirname "$0")"

if [ ! -f .ftpconfig ]; then
    echo "❌ Missing .ftpconfig file."
    echo "   Copy .ftpconfig.example to .ftpconfig and fill in your credentials."
    exit 1
fi

source .ftpconfig

: "${FTP_HOST:?FTP_HOST not defined in .ftpconfig}"
: "${FTP_USER:?FTP_USER not defined in .ftpconfig}"
: "${FTP_PASS:?FTP_PASS not defined in .ftpconfig}"
: "${FTP_REMOTE_PATH:?FTP_REMOTE_PATH not defined in .ftpconfig}"

DRY_RUN=""
if [ "$1" = "--dry-run" ] || [ "$1" = "-n" ]; then
    DRY_RUN="--dry-run"
    echo "🔍 Dry-run mode (nothing will be uploaded)"
fi

if ! command -v lftp >/dev/null 2>&1; then
    echo "❌ lftp is not installed. Install with: brew install lftp"
    exit 1
fi

echo "🚀 Deploying Optisoft to $FTP_HOST:$FTP_REMOTE_PATH ..."

LFTP_SCRIPT=$(mktemp -t optisoft_deploy.XXXXXX.lftp)
trap 'rm -f "$LFTP_SCRIPT"' EXIT

cat > "$LFTP_SCRIPT" << EOF
set ftp:ssl-allow no
set net:timeout 15
set net:max-retries 2
set net:reconnect-interval-base 5

open -u $FTP_USER,$FTP_PASS $FTP_HOST

cd $FTP_REMOTE_PATH || exit 1

mirror --reverse --delete --verbose $DRY_RUN \\
    --exclude-glob .git/ \\
    --exclude-glob .git \\
    --exclude-glob node_modules/ \\
    --exclude-glob .DS_Store \\
    --exclude-glob .ftpconfig \\
    --exclude-glob .ftpconfig.example \\
    --exclude-glob deploy.sh \\
    --exclude-glob '*.lftp' \\
    --exclude-glob README.md \\
    --exclude '^\\.well-known/?\$' \\
    --exclude '^cgi-bin/?\$' \\
    --exclude '^\\.htaccess\$' \\
    ./ ./

bye
EOF

lftp -f "$LFTP_SCRIPT"

if [ -z "$DRY_RUN" ]; then
    echo "✅ Deploy complete."
    [ -n "$SITE_URL" ] && echo "🌐 $SITE_URL"
else
    echo "✅ Dry-run complete (nothing was uploaded)."
fi
