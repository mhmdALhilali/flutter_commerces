# دليل تكامل Firebase

هذا الدليل يشرح كيفية ربط التطبيق بخدمات Firebase الحقيقية. تم تصميم التطبيق ليعمل مع قاعدة بيانات محلية (Isar) بشكل افتراضي، مع وجود نقاط تكامل جاهزة لـ Firebase.

## الخطوة 1: إعداد مشروع Firebase

1. اذهب إلى [Firebase Console](https://console.firebase.google.com/).
2. أنشئ مشروعاً جديداً باسم `e-commerce-flutter`.
3. قم بتفعيل الخدمات التالية:
   - **Authentication**: فعل خيارات التسجيل (Email/Password, Google).
   - **Cloud Firestore**: أنشئ قاعدة بيانات (Start in Test Mode للتطوير).
   - **Storage**: فعل خدمة التخزين لرفع صور المنتجات.

## الخطوة 2: ربط التطبيق بـ Firebase

### لنظام Android:
1. في Firebase Console، أضف تطبيق Android باستخدام الـ Package Name: `com.example.flutter_commerces`.
2. حمل ملف `google-services.json`.
3. انقله إلى المجلد: `android/app/google-services.json`.
4. تأكد من إعدادات `android/build.gradle` و `android/app/build.gradle` (تمت إضافتها مسبقاً، لكن تأكد من التطابق مع آخر إصدار).

### لنظام iOS (إن وجد):
1. أضف تطبيق iOS.
2. حمل ملف `GoogleService-Info.plist`.
3. انقله إلى المجلد: `ios/Runner/GoogleService-Info.plist`.

## الخطوة 3: تفعيل الاعتماديات

افتح ملف `pubspec.yaml` وقم بإزالة التعليق (Uncomment) عن مكتبات Firebase:

```yaml
  # firebase_core: ^2.24.2
  # firebase_auth: ^4.16.0
  # cloud_firestore: ^4.14.0
  # firebase_storage: ^11.6.0
```

ثم نفذ الأمر:
```bash
flutter pub get
```

## الخطوة 4: كتابة الكود

لقد تم تجهيز ملفات الخدمات بهذه الهياكل:

1. **المصادقة (`lib/services/firebase/auth_service.dart`)**:
   - ابحث عن التعليقات `// TODO: Firebase Auth`
   - استبدل `UnimplementedError` بكود `FirebaseAuth.instance`.

2. **قاعدة البيانات (`lib/services/firebase/firestore_service.dart`)**:
   - ابحث عن التعليقات `// TODO: Firestore`
   - اربط عمليات CRUD بـ `FirebaseFirestore.instance`.
   - يمكنك مزامنة البيانات من Isar إلى Firestore والعكس.

3. **تخزين الصور (`lib/services/firebase/storage_service.dart`)**:
   - ابحث عن التعليقات `// TODO: Firebase Storage`
   - استخدم `FirebaseStorage.instance` لرفع الصور والحصول على الروابط.

## الخطوة 5: تهيئة Firebase

في ملف `lib/main.dart`، قم بتفعيل التهيئة:

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Uncomment this after adding google-services.json
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );

  // ... باقي الكود
}
```

## نصائح إضافية

- استخدم `Isar` للتخزين المؤقت (Caching) لتقليل قراءات Firestore وللعمل offline.
- عند إضافة منتج، ارفعه أولاً لـ Firebase، ثم احفظه محلياً.
- استخدم `StreamBuilder` في الواجهات التي تتطلب تحديثاً لحظياً من Firestore.
