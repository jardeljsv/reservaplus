#!/usr/bin/env bash
set -euo pipefail
GLPI=${1:-/var/www/html/glpi}
HERE="$(cd "$(dirname "$0")" && pwd)"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
test -f "$GLPI/bin/console"
curl -fsSL https://github.com/celsocaninde/reservaplus/archive/d8097de367637e63758b893f8c101f8c54221c1a.zip -o "$WORK/base.zip"
unzip -q "$WORK/base.zip" -d "$WORK"
BASE="$WORK/reservaplus-d8097de367637e63758b893f8c101f8c54221c1a"
test -f "$BASE/setup.php"
DEST="$GLPI/plugins/reservaplus"
if [ -e "$GLPI/marketplace/reservaplus" ]; then echo "Plugin no marketplace: instalação interrompida."; exit 1; fi
if [ -e "$DEST" ]; then
  echo "Plugin existente: verificando compatibilidade com a base original 0.6.1."
  diff -qr --exclude=.git "$BASE" "$DEST" || { echo "Versão existente personalizada ou diferente; nada foi alterado."; exit 1; }
fi
cp -a "$HERE/atualizados/." "$BASE/"
mkdir -p "$BASE/public/js" "$BASE/public/css"
cp "$BASE/js/reservaplus.js" "$BASE/public/js/reservaplus.js"
cp "$BASE/css/reservaplus.css" "$BASE/public/css/reservaplus.css"
find "$BASE" -name '*.php' -type f -print0 | xargs -0 -n1 php -l >/dev/null
if [ -e "$DEST" ]; then
  BACKUP="/root/backup-reservaplus-ana-$(date +%Y%m%d-%H%M%S)"
  cp -a "$DEST" "$BACKUP"
  echo "Backup: $BACKUP"
  cp -a "$BASE/." "$DEST/"
else
  cp -a "$BASE" "$DEST"
fi
chown -R www-data:www-data "$DEST"
echo "Arquivos Reserva Plus 0.6.2 ANA preparados. Instale/atualize e ative no GLPI."
