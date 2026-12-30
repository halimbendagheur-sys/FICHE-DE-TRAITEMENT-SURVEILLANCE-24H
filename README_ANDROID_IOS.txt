================================================================
  FDT Réanimation 24h — حزمة Android (.APK) و iOS (.IPA)
================================================================

الطريقة 1 (الأسهل — بدون Mac وبدون Android Studio):
البناء السحابي المجاني عبر GitHub Actions
----------------------------------------------------------------
1. أنشئ مستودعاً (Repository) على موقع https://github.com
2. ارفع جميع ملفات هذا المجلد (بما فيها المجلد المخفي .github/workflows/build-mobile.yml)
   إلى الفرع main.
3. ادخل إلى تبويب Actions في GitHub -> ستعمل عملية:
   "Build Android APK & iOS IPA" تلقائياً.
4. عند انتهائها (حوالي 5 دقائق)، اضغط عليها وحمّل من Artifacts:
   - FDT-Reanimation-24h-Android-APK   -> ملف FDT-Reanimation-24h.apk
     (يُثبّت مباشرة على أي هاتف أو تابلت Android)
   - FDT-Reanimation-24h-iOS-IPA       -> ملف FDT-Reanimation-24h-unsigned.ipa
     (يُثبّت على iPhone/iPad عبر أداة Sideloadly أو AltStore أو Xcode على Mac)

الطريقة 2 (على Windows مع Android Studio):
----------------------------------------------------------------
1. ثبّت Node.js LTS و Java JDK 21 و Android Studio.
2. اضغط مرتين على الملف: BUILD_ANDROID_APK.bat
3. ستحصل على ملف: FDT-Reanimation-24h.apk

الطريقة 3 (الأسرع بدون أي تحميل — PWA مباشرةً):
----------------------------------------------------------------
- Android (Chrome): افتح رابط التطبيق -> القائمة ⋮ -> تثبيت التطبيق.
- iPhone/iPad (Safari): افتح رابط التطبيق -> زر المشاركة -> إضافة إلى الشاشة الرئيسية.
- أو عبر https://www.pwabuilder.com لاستخراج APK من رابط التطبيق مباشرة.

----------------------------------------------------------------
Méthode 1 (Sans Mac ni Android Studio) : GitHub Actions
  1. Créez un dépôt sur https://github.com et envoyez ce dossier
     (y compris .github/workflows/build-mobile.yml).
  2. Ouvrez l'onglet Actions -> téléchargez depuis Artifacts :
     - FDT-Reanimation-24h.apk (Android)
     - FDT-Reanimation-24h-unsigned.ipa (iOS via Sideloadly/AltStore/Xcode)

Méthode 2 (Windows local) : Lancez BUILD_ANDROID_APK.bat.
================================================================
