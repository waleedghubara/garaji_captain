# Garagi Captain — iOS

سورس تطبيق الكابتن (Flutter) المطلوب لبناء نسخة الآيفون ونشرها على App Store.

## المحتويات

| المسار | الوصف |
|---|---|
| `apps/captain/` | تطبيق الكابتن (مشروع iOS بداخله في `ios/`) |
| `packages/garaji_core/` | حزمة داخلية يعتمد عليها التطبيق (مربوطة بمسار نسبي، لا تغيّروا مكانها) |

## المتطلبات

- Flutter **3.47.0** بالضبط (مذكور في `.fvmrc`)
- Xcode حديث + CocoaPods
- أقل إصدار iOS مدعوم: 15.0

## البناء

```bash
cd apps/captain
flutter pub get
cd ios && pod install && cd ..

flutter build ipa --release \
  --dart-define=GARAJI_ENV=prod \
  --dart-define=GARAJI_APP=captain
```

بعدها ارفعوا الملف من `build/ios/ipa/` عن طريق Transporter، أو افتحوا
`build/ios/archive/Runner.xcarchive` من Xcode Organizer.

إذا تبنون من Xcode مباشرة (Product → Archive)، شغّلوا أمر `flutter build ipa` أعلاه مرة وحدة قبلها حتى تنضبط إعدادات Flutter.

## الإعدادات

- **Bundle ID:** `com.waleedghubara.garaji.driver`
- **Firebase:** register this Bundle ID as an iOS app in Firebase and replace `ios/Runner/GoogleService-Info.plist` and the iOS options in `lib/firebase_options.dart` before release.
- **الإصدار:** `2.0.0+19` (من `pubspec.yaml`). لكل رفع جديد زيدوا رقم البناء: `--build-number=20`
- **التوقيع:** اختاروا الـ Team مالتكم من Xcode → Runner → Signing & Capabilities
- **Capabilities المطلوبة** (موجودة مسبقاً بالملفات):
  - Push Notifications
  - Background Modes: Location updates و Remote notifications
- **Firebase:** مضبوط داخل `lib/firebase_options.dart`. وموجود أيضاً `ios/Runner/GoogleService-Info.plist` إذا احتجتوه.

## الإشعارات (مهم)

حتى توصل إشعارات الطلبات للكابتن على الآيفون، لازم مفتاح APNs ينضاف لمشروع Firebase مالنا:

1. سوّوا مفتاح APNs (ملف `.p8`) من حساب Apple Developer اللي راح تنشرون منه.
2. أرسلوا لنا الملف ويا **Key ID** و**Team ID**، وإحنا نضيفه بـ Firebase.

## مراجعة Apple

- التطبيق يستخدم الموقع بالخلفية حتى يستلم الكابتن الطلبات القريبة ويتابع الراكب موقعه أثناء الرحلة. نصوص الأذونات موجودة بـ `Info.plist`.
- حساب كابتن تجريبي لفريق المراجعة نرسله لكم بشكل منفصل عند الطلب.

## ملاحظة

هذا السورس مخصّص لبناء التطبيق ونشره فقط، وأي تعديل على الكود يكون بالتنسيق ويانا.
