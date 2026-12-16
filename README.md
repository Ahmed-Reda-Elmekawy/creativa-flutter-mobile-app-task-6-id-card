# كرياتيفا — Task 6: ID Card

إعادة تنفيذ بطاقة التعريف الشخصية من تصميم المدربة باستخدام Flutter، بالبيانات الشخصية والصورة، مع وضع اسم **Creativa** فوق اسم الشركة.

## الملفات
- `lib/main.dart`: نقطة تشغيل التطبيق.
- `lib/screens/id_card.dart`: شاشة البطاقة كاملة (الهيدر، الشريط التركوازي، الصورة، البيانات، الفوتر).
- `assets/task6/profile_placeholder.png`: الصورة الشخصية المستخدمة في البطاقة.
- `test/widget_test.dart`: اختبار واجهة يتحقق من العلامة والبيانات.

## البيانات المستخدمة داخل الكود
- العلامة العلوية: `Creativa`
- اسم الشركة: `CREATIVA MANSOURA`
- الاسم: `Ahmed El-Mekawy` — المسمى: `Flutter Trainee`
- ID: `59b8c2e` — DOB: `01-08-1996`
- Phone: `0109 459 7301` — E-mail: `ahmed.reda.elmeakwy@gmail.com`
- Join: `20-10-2026` — Expire: `02-12-2026`

## التشغيل
```sh
flutter create --platforms=android --project-name creativa_flutter_tasks .
flutter pub get
flutter run -d DEVICE_ID
```

## التحقق
- `flutter analyze`: No issues found.
- `flutter test`: 1/1 passed.
- تم التشغيل فعليًا على محاكي Android 17 (API 37).
