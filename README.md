# آياتي - مشروع Flutter مبدئي

هذا مشروع بداية نظيف لتطبيق آياتي.

## حل مشكلة android/app/build.gradle
ملف GitHub Actions يحتوي على خطوة `Generate Android platform` قبل البناء.
إذا لم يكن مجلد Android موجودًا، ينشئ Flutter ملفات المنصة تلقائيًا قبل `flutter pub get` و`flutter build`.

## البناء
1. ارفع محتويات هذا المجلد إلى مستودع GitHub.
2. افتح تبويب Actions.
3. شغّل `Build Ayati APK` أو ادفع commit إلى main/master.
4. بعد نجاح البناء، نزّل artifact باسم `ayati-release-apk`.

## ملاحظة مهمة
هذه نسخة تأسيسية بواجهة أولية، وليست التطبيق النهائي. وظائف اختيار السور والصوت ومزامنة الآيات وتصدير MP4 لم تُنفّذ بعد.
