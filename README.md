# Imposter Party

لعبة حفلات عربية أوفلاين بالكامل مبنية بـ Flutter وتعمل على Android وiOS بهاتف واحد يتم تمريره بين اللاعبين.

## الميزات

- دعم عربي RTL كامل.
- كلمات وصور + خيار بدون تصنيف.
- لاعب محتال عشوائي بكل جولة.
- مراحل: إعداد -> كشف سري -> مؤقت نقاش -> تصويت -> نتيجة.
- إدارة قاعدة البيانات محليًا (إضافة/حذف تصنيفات وكلمات وصور).
- تخزين محلي SQLite بدون إنترنت.
- إعدادات (أصوات/اهتزاز) + إحصائية عدد الألعاب.

## التقنيات

- Flutter (latest stable)
- Riverpod
- SQLite (`sqflite`)
- GoRouter

## التشغيل

1. ثبّت Flutter stable.
2. من جذر المشروع:
   - `flutter pub get`
   - `flutter run`

## بنية المجلدات

- `lib/core`
- `lib/models`
- `lib/services`
- `lib/features`
- `lib/widgets`

## البيانات الافتراضية

- كلمات افتراضية في `assets/data/default_words_ar.json` (50+ لكل تصنيف).
- مسارات صور placeholder في `assets/data/default_images_manifest.json` (20+ لكل تصنيف).

## ملاحظات الصور

- يمكنك استبدال placeholders بملفات PNG حقيقية داخل `assets/images/placeholders/`.
- التطبيق يدعم إضافة صور من المعرض وتخزين مسارها محليًا.
