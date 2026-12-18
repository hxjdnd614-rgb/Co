#!/data/data/com.termux/files/usr/bin/bash
# تشغيل سطح مكتب لينكس XFCE على شاشة Termux:X11

# إيقاف أي جلسة قديمة
pkill -f "termux.x11" 2>/dev/null || true
pkill -f pulseaudio 2>/dev/null || true

# الصوت
pulseaudio --start --exit-idle-time=-1 \
  --load="module-native-protocol-tcp auth-ip-acl=127.0.0.1 auth-anonymous=1" 2>/dev/null || true

# سيرفر الشاشة
export XDG_RUNTIME_DIR="${TMPDIR:-/data/data/com.termux/files/usr/tmp}"
termux-x11 :0 >/dev/null 2>&1 &
sleep 3

# فتح تطبيق الشاشة
am start --user 0 -n com.termux.x11/com.termux.x11.MainActivity >/dev/null 2>&1

# تشغيل XFCE داخل Debian
proot-distro login debian --shared-tmp -- bash -c '
  export DISPLAY=:0
  export PULSE_SERVER=127.0.0.1
  export XDG_RUNTIME_DIR=/tmp
  # رسم بالمعالج (بدون تسريع GPU) عشان الثبات على Mali
  export LIBGL_ALWAYS_SOFTWARE=1
  export GALLIUM_DRIVER=llvmpipe
  dbus-launch --exit-with-session startxfce4
'
