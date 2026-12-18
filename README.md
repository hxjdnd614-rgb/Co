# المرحلة الأولى: لينكس حقيقي بسطح مكتب على أندرويد

الهدف: Debian ARM64 حقيقي مع سطح مكتب XFCE يشتغل على Infinix Smart 8.
(تشغيل exe بـ Wine وBox64 يجي في المرحلة الثانية.)

## الطريقة السريعة (للتجربة اليوم)

1. نزّل التطبيقين من GitHub Releases (مو من Google Play):
   - Termux: https://github.com/termux/termux-app/releases
   - Termux:X11: https://github.com/termux/termux-x11/releases
2. افتح Termux وشغّل:
   ```
   pkg install -y git
   git clone <رابط مستودعك> linux-desktop-apk
   bash linux-desktop-apk/scripts/install-linux.sh
   ```
3. بعد التركيب:
   ```
   ~/start-desktop.sh
   ```
   تفتح شاشة Termux:X11 وفيها سطح مكتب XFCE.

## بناء APK خاص فيك (GitHub Actions)

1. ارفع هذا المجلد على مستودع GitHub جديد.
2. من تبويب Actions شغّل workflow اسمه **Build APKs**.
3. حمّل الـ APK من Artifacts بعد ما يخلص البناء.

## ملاحظات

- الرسم حالياً بالمعالج (llvmpipe) لأنه الأثبت على Mali. التسريع نضبطه بعدين.
- المساحة المطلوبة تقريباً 2 إلى 3 جيجا.
- هذا الـ workflow ما اتجرّب عندي، ممكن يحتاج تعديل بسيط حسب تغييرات مستودعات Termux.
