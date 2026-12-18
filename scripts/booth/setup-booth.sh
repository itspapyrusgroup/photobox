#!/usr/bin/env bash
# Setup sekali per booth desktop (Ubuntu 22.04, GNOME). Aman dijalankan ulang.
#
# Jalankan dari TERMINAL DI DESKTOP BOOTH, login sebagai user booth (BUKAN root, BUKAN lewat ssh), karena pengaturan
# GNOME butuh sesi desktop. Bagian sistem memakai sudo (akan diminta password).
#
#   ./scripts/booth/setup-booth.sh                 # semua langkah, restart otomatis jam 04:00
#   REBOOT_TIME=03:30 ./scripts/booth/setup-booth.sh
#   NO_AUTOLOGIN=1 ./scripts/booth/setup-booth.sh  # jangan ubah login otomatis
#
# Yang dilakukan:
#   1. Aplikasi jalan sebagai layanan systemd user "photobox": mulai otomatis setelah login, hidup lagi bila crash.
#   2. PC restart otomatis tiap hari (REBOOT_TIME, default 04:00): kebocoran yang belum ketahuan tidak sempat menumpuk.
#   3. Login otomatis user ini (wajib agar aplikasi hidup lagi setelah restart).
#   4. gvfs-gphoto2 dimatikan & auto-mount media mati: Ubuntu tidak "merebut" USB kamera.
#   5. USB autosuspend mati: port kamera tidak ditidurkan.
#   6. Update otomatis Ubuntu & snap ditahan: pustaka kamera tidak berubah diam-diam.
#   7. Layar tidak mati/terkunci.
#
# Aplikasi dipasang/diperbarui dengan scripts/booth/install-app.sh.
set -euo pipefail

if [ "$(id -u)" -eq 0 ]; then
  echo "Jangan jalankan sebagai root. Jalankan sebagai user booth (sudo akan diminta bila perlu)." >&2
  exit 1
fi
if [ -z "${DBUS_SESSION_BUS_ADDRESS:-}" ]; then
  echo "Sesi desktop tidak terdeteksi. Jalankan dari terminal di desktop booth, bukan lewat ssh." >&2
  exit 1
fi

BOOTH_USER="$(id -un)"
APP_HOME="$HOME/photobox"
REBOOT_TIME="${REBOOT_TIME:-04:00}"
step() { printf '\n==> %s\n' "$*"; }

step "1. Layanan systemd user 'photobox'"
mkdir -p "$HOME/.config/systemd/user" "$APP_HOME"
cat > "$HOME/.config/systemd/user/photobox.service" <<UNIT
[Unit]
Description=Papyrus Photobox
PartOf=graphical-session.target
After=graphical-session.target
# Tanpa batas percobaan: booth harus terus mencoba hidup lagi.
StartLimitIntervalSec=0

[Service]
Type=simple
ExecStart=$APP_HOME/current/papyrusphotobox
WorkingDirectory=$APP_HOME/current
Restart=always
RestartSec=5
# Aplikasi menangani SIGTERM (menandai berhenti wajar) lalu keluar; beri waktu sebelum dipaksa.
TimeoutStopSec=10
LimitNOFILE=65536

[Install]
WantedBy=graphical-session.target
UNIT
systemctl --user daemon-reload
systemctl --user enable photobox.service
# Autostart lama (.desktop) akan membuat aplikasi jalan DUA kali (bentrok port 8080 & USB kamera): dinonaktifkan.
for f in "$HOME"/.config/autostart/*.desktop; do
  [ -e "$f" ] || continue
  if grep -qiE 'papyrus|photobox' "$f"; then
    mv "$f" "$f.disabled-by-setup"
    echo "Autostart lama dinonaktifkan: $f"
  fi
done
if [ ! -x "$APP_HOME/current/papyrusphotobox" ]; then
  echo "Aplikasi belum terpasang di $APP_HOME/current. Pasang dengan: scripts/booth/install-app.sh <file.tar.gz>"
fi

step "2. Restart PC otomatis tiap hari jam $REBOOT_TIME"
sudo tee /etc/systemd/system/photobox-nightly-reboot.service >/dev/null <<'UNIT'
[Unit]
Description=Restart harian booth Papyrus Photobox

[Service]
Type=oneshot
ExecStart=/usr/bin/systemctl reboot
UNIT
sudo tee /etc/systemd/system/photobox-nightly-reboot.timer >/dev/null <<UNIT
[Unit]
Description=Restart harian booth Papyrus Photobox ($REBOOT_TIME)

[Timer]
OnCalendar=*-*-* $REBOOT_TIME:00
# Jangan "mengejar" jadwal yang terlewat (mis. PC mati semalam), agar tidak restart saat jam buka.
Persistent=false

[Install]
WantedBy=timers.target
UNIT
sudo systemctl daemon-reload
sudo systemctl enable --now photobox-nightly-reboot.timer

step "3. Login otomatis user $BOOTH_USER"
if [ -n "${NO_AUTOLOGIN:-}" ]; then
  echo "Dilewati (NO_AUTOLOGIN)."
elif [ -f /etc/gdm3/custom.conf ]; then
  sudo cp -n /etc/gdm3/custom.conf /etc/gdm3/custom.conf.before-photobox
  sudo python3 - "$BOOTH_USER" <<'PY'
import re, sys
user = sys.argv[1]
p = '/etc/gdm3/custom.conf'
s = open(p).read()
s = re.sub(r'(?m)^#?\s*AutomaticLoginEnable\s*=.*\n', '', s)
s = re.sub(r'(?m)^#?\s*AutomaticLogin\s*=.*\n', '', s)
s = re.sub(r'(?m)^\[daemon\]\s*\n', f'[daemon]\nAutomaticLoginEnable=true\nAutomaticLogin={user}\n', s, count=1)
open(p, 'w').write(s)
PY
  grep -A2 '^\[daemon\]' /etc/gdm3/custom.conf
else
  echo "PERINGATAN: /etc/gdm3/custom.conf tidak ada; atur login otomatis secara manual."
fi

step "4. gvfs-gphoto2 & auto-mount kamera dimatikan"
systemctl --user stop gvfs-gphoto2-volume-monitor.service 2>/dev/null || true
systemctl --user mask gvfs-gphoto2-volume-monitor.service
pkill -f gvfsd-gphoto2 2>/dev/null || true
gsettings set org.gnome.desktop.media-handling automount false
gsettings set org.gnome.desktop.media-handling automount-open false
gsettings set org.gnome.desktop.media-handling autorun-never true

step "5. USB autosuspend dimatikan"
sudo tee /etc/udev/rules.d/90-photobox-usb-power.rules >/dev/null <<'RULE'
# Booth Papyrus Photobox: port USB (kamera, printer) tidak pernah ditidurkan.
ACTION=="add|change", SUBSYSTEM=="usb", TEST=="power/control", ATTR{power/control}="on"
RULE
sudo udevadm control --reload-rules
sudo udevadm trigger --subsystem-match=usb --action=change

step "6. Update otomatis Ubuntu & snap ditahan"
sudo tee /etc/apt/apt.conf.d/20auto-upgrades >/dev/null <<'APT'
APT::Periodic::Update-Package-Lists "0";
APT::Periodic::Unattended-Upgrade "0";
APT
sudo systemctl disable --now unattended-upgrades.service 2>/dev/null || true
sudo systemctl disable --now apt-daily.timer apt-daily-upgrade.timer 2>/dev/null || true
if command -v snap >/dev/null; then sudo snap refresh --hold >/dev/null 2>&1 || true; fi
gsettings set com.ubuntu.update-notifier no-show-notifications true 2>/dev/null || true

step "7. Layar tidak mati/terkunci"
gsettings set org.gnome.desktop.session idle-delay 0
gsettings set org.gnome.desktop.screensaver lock-enabled false
gsettings set org.gnome.desktop.screensaver idle-activation-enabled false
gsettings set org.gnome.settings-daemon.plugins.power sleep-inactive-ac-type 'nothing'
gsettings set org.gnome.desktop.notifications show-banners false

step "Selesai. Ringkasan:"
echo "  layanan aplikasi : $(systemctl --user is-enabled photobox.service)"
echo "  restart harian   : $(systemctl is-enabled photobox-nightly-reboot.timer), berikutnya $(systemctl list-timers photobox-nightly-reboot.timer --no-legend | awk '{print $1, $2, $3}')"
echo "  gvfs-gphoto2     : $(systemctl --user is-enabled gvfs-gphoto2-volume-monitor.service 2>/dev/null || echo masked)"
echo
echo "Perintah harian:"
echo "  systemctl --user status photobox      # status aplikasi"
echo "  systemctl --user restart photobox     # restart aplikasi saja"
echo "  systemctl --user stop photobox        # hentikan (mis. untuk perawatan; hidup lagi setelah login berikutnya)"
echo "  journalctl --user -u photobox -f      # log aplikasi"
