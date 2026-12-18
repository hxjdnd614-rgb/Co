#!/data/data/com.termux/files/usr/bin/bash
# المرحلة الأولى: تركيب لينكس (Debian ARM64) بسطح مكتب XFCE عبر proot
# يشتغل مرة وحدة بس، بعدها استخدم start-desktop.sh
set -e

echo "[1/5] تحديث الحزم..."
pkg update -y && pkg upgrade -y

echo "[2/5] تركيب الأدوات الأساسية..."
pkg install -y x11-repo
pkg install -y proot-distro termux-x11-nightly pulseaudio wget

echo "[3/5] تنزيل Debian ARM64..."
proot-distro install debian || echo "Debian موجود مسبقاً"

echo "[4/5] تركيب سطح مكتب XFCE داخل Debian..."
proot-distro login debian --shared-tmp -- bash -c '
  export DEBIAN_FRONTEND=noninteractive
  apt update && apt upgrade -y
  apt install -y xfce4 xfce4-terminal dbus-x11 sudo nano wget curl \
      mesa-utils fonts-noto-core fonts-noto-ui-core
'

echo "[5/5] نسخ سكربت التشغيل..."
cp "$(dirname "$0")/start-desktop.sh" "$HOME/start-desktop.sh"
chmod +x "$HOME/start-desktop.sh"

echo ""
echo "تم التركيب. شغّل سطح المكتب بالأمر:  ~/start-desktop.sh"
