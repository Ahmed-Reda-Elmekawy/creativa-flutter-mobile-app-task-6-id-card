# كرياتيفا: تطوير تطبيقات Flutter، المهمة 6

## بطاقة التعريف

شاشة واحدة: بطاقة تعريف برأس داكن وشريط فيروزي وصورة وحقول وتذييل.

الصورة بديل رسومي قابل للاستبدال؛ لا يحتوي هذا المستودع على صورة أو بيانات شخصية حقيقية.

## التشغيل

نفّذ الأوامر من مجلد المشروع. ينشئ الأمر الأول مجلدات المنصات مرة واحدة دون الكتابة فوق الكود الحالي. استبدل `DEVICE_ID` بمعرّف الجهاز من القائمة.

```sh
flutter create --platforms=android,ios,web --project-name creativa_task_6 .
flutter pub get
flutter devices
flutter run -d DEVICE_ID
```

## تخصيص البطاقة على جهازك

يمكن وضع `CARD_GIVEN_NAME` و`CARD_FAMILY_NAME` و`CARD_ID` و`CARD_DOB` و`CARD_PHONE` و`CARD_EMAIL` و`CARD_JOIN` و`CARD_EXPIRE` في `card.local.json`. يمكن تعيين `CARD_PHOTO_BASE64` إلى بيانات الصورة بعد تحويلها محليًا إلى Base64. لا ترفع الملف إلى المستودع.

```sh
flutter run -d DEVICE_ID --dart-define-from-file=card.local.json
```
