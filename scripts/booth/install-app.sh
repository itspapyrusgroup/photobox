#!/usr/bin/env bash
# Pasang / perbarui / kembalikan aplikasi desktop di booth. Jalankan sebagai user booth (bukan root).
#
#   ./scripts/booth/install-app.sh photobox-linux-ubuntu22-x64-....tar.gz   # pasang versi baru lalu restart aplikasi
#   ./scripts/booth/install-app.sh --rollback                               # kembali ke versi sebelumnya
#   ./scripts/booth/install-app.sh --list                                   # daftar versi terpasang
#
# Tiap versi diekstrak ke ~/photobox/releases/<waktu>-<nama>; ~/photobox/current menunjuk ke versi aktif.
# 3 versi terakhir disimpan untuk rollback. Data aplikasi (pengaturan, cache) tidak tersentuh.
set -euo pipefail

APP_HOME="$HOME/photobox"
RELEASES="$APP_HOME/releases"
KEEP=3
mkdir -p "$RELEASES"

restart_app() {
  if systemctl --user cat photobox.service >/dev/null 2>&1; then
    systemctl --user restart photobox.service
    sleep 3
    systemctl --user --no-pager --lines=0 status photobox.service || true
  else
    echo "Layanan 'photobox' belum ada; jalankan scripts/booth/setup-booth.sh, atau jalankan manual: $APP_HOME/current/papyrusphotobox"
  fi
}

case "${1:-}" in
  --list)
    ls -1 "$RELEASES"; echo "aktif: $(readlink "$APP_HOME/current" || echo -)"; exit 0 ;;
  --rollback)
    active="$(readlink -f "$APP_HOME/current" || true)"
    prev="$(ls -1d "$RELEASES"/*/ 2>/dev/null | sed 's:/$::' | grep -vxF "$active" | tail -1 || true)"
    [ -n "$prev" ] || { echo "Tidak ada versi sebelumnya." >&2; exit 1; }
    ln -sfn "$prev" "$APP_HOME/current.tmp" && mv -T "$APP_HOME/current.tmp" "$APP_HOME/current"
    echo "Kembali ke: $prev"; restart_app; exit 0 ;;
  ""|-h|--help)
    sed -n '2,10p' "$0"; exit 1 ;;
esac

ARCHIVE="$1"
[ -f "$ARCHIVE" ] || { echo "File tidak ada: $ARCHIVE" >&2; exit 1; }
DEST="$RELEASES/$(date +%Y%m%d-%H%M%S)-$(basename "$ARCHIVE" .tar.gz)"
mkdir -p "$DEST"
tar -C "$DEST" -xzf "$ARCHIVE"
[ -x "$DEST/papyrusphotobox" ] || { echo "Isi arsip tidak valid (papyrusphotobox tidak ada)." >&2; rm -rf "$DEST"; exit 1; }

# Pastikan binari bisa jalan di OS ini (glibc/pustaka) SEBELUM mengganti versi aktif.
missing="$(ldd "$DEST/papyrusphotobox" "$DEST"/lib/*.so 2>&1 | grep -E 'not found|GLIBC_[0-9.]+.*not found' | sort -u || true)"
if [ -n "$missing" ]; then
  echo "Versi ini TIDAK bisa jalan di booth ini (pustaka kurang / glibc terlalu baru):" >&2
  echo "$missing" >&2
  rm -rf "$DEST"; exit 1
fi

# Ganti versi aktif secara atomik.
ln -sfn "$DEST" "$APP_HOME/current.tmp" && mv -T "$APP_HOME/current.tmp" "$APP_HOME/current"
echo "Terpasang: $DEST"

# Simpan KEEP versi terakhir.
ls -1d "$RELEASES"/*/ | sed 's:/$::' | head -n -"$KEEP" | while read -r old; do
  [ "$old" = "$(readlink -f "$APP_HOME/current")" ] || rm -rf "$old"
done

restart_app
