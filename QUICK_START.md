# ⚡ Quick Start Guide - Hyper Pro

## 🚀 للبدء السريع (في 5 دقائق)

### 1️⃣ التثبيت

```bash
# انتقل لمجلد المشروع
cd hyper_pro

# تثبيت Dependencies
flutter pub get
```

### 2️⃣ ~~إضافة الخطوط~~ ✅ (متضمن مسبقاً!)

**رائع!** الخط متضمن بالفعل في المشروع!

✅ خط **Geeza Pro (الجيزة)** - خط iPhone العريض
✅ موجود في: `assets/fonts/GeezaPro-Regular.ttf`
✅ **لا حاجة لتحميل أي شيء!**

### 3️⃣ توليد الكود

```bash
# توليد الكود المطلوب (مهم!)
flutter pub run build_runner build --delete-conflicting-outputs
```

⏳ الانتظار: 30-60 ثانية

### 4️⃣ التشغيل

```bash
# تشغيل التطبيق
flutter run
```

---

## 🎯 تسجيل الدخول

**PIN الافتراضي:** `1234`

```
Username: admin
PIN: 1234
Role: admin
```

---

## 📱 الشاشات المتوفرة حالياً

| الشاشة | الحالة | الملاحظات |
|--------|--------|-----------|
| Splash Screen | ✅ كامل | مع Animations |
| Login Screen | ✅ كامل | PIN input بتصميم iOS |
| POS Screen | 🔨 UI فقط | يحتاج Logic |
| Products | 📝 Placeholder | جاهز للتطوير |
| Invoices | 📝 Placeholder | جاهز للتطوير |
| Stock | 📝 Placeholder | جاهز للتطوير |
| Reports | 📝 Placeholder | جاهز للتطوير |
| Settings | ✅ كامل | يعرض "Developed By Hamza Abu Serriya" |
| Backup | 📝 Placeholder | جاهز للتطوير |

---

## 🗄️ قاعدة البيانات

### الجداول المتوفرة:

1. ✅ **Users** - مع مستخدم افتراضي
2. ✅ **Products** - جاهز للاستخدام
3. ✅ **Sales** - جاهز للاستخدام
4. ✅ **SaleItems** - جاهز للاستخدام
5. ✅ **StockMovements** - جاهز للاستخدام

### DAOs الجاهزة:

```dart
// Products DAO
final productsDao = ref.read(appDatabaseProvider).productsDao;
final products = await productsDao.getAllProducts();

// Sales DAO
final salesDao = ref.read(appDatabaseProvider).salesDao;
final todaySales = await salesDao.getTodaySales();
```

---

## 🎨 التصميم

### Liquid Glass Theme

استخدم دائماً:

```dart
// Container بتأثير Glass
Container(
  decoration: BoxDecoration(
    gradient: AppColors.glassGradient,
    borderRadius: BorderRadius.circular(20.r),
    border: Border.all(
      color: AppColors.glassBorder,
      width: 1,
    ),
  ),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(20.r),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: YourContent(),
    ),
  ),
)
```

### الألوان:

```dart
AppColors.primary         // #6C5CE7 (البنفسجي)
AppColors.secondary       // #0F0F1E (الأسود المزرق)
AppColors.success         // #00D9A3
AppColors.error           // #FF6B6B
AppColors.warning         // #FFA94D
```

### الخط:

```dart
// خط Geeza Pro (الجيزة) - خط iPhone العريض
fontFamily: 'GeezaPro'
```

### الأحجام:

```dart
// استخدم دائماً .sp, .w, .h
Text('Hello', style: TextStyle(fontSize: 16.sp))
SizedBox(height: 20.h)
Container(width: 100.w)
```

---

## 🔧 الأوامر المهمة

### Code Generation
```bash
# توليد مرة واحدة
flutter pub run build_runner build --delete-conflicting-outputs

# مراقبة مستمرة
flutter pub run build_runner watch
```

### Testing
```bash
# فحص الأخطاء
flutter analyze

# تشغيل tests
flutter test
```

### Building
```bash
# Android APK
flutter build apk --release

# iOS
flutter build ios --release
```

---

## 🎯 الخطوة التالية؟

### للمطورين الجدد:

1. 📖 اقرأ `README.md` للفهم الكامل
2. 📝 راجع `TODO.md` لمعرفة المهام
3. 🔍 افحص `PROJECT_STRUCTURE.md` لفهم البنية
4. 📚 اقرأ `INSTRUCTIONS.md` للتفاصيل التقنية

### للبدء بالتطوير:

**خيار 1: إكمال POS**
- 📍 الموقع: `lib/features/pos/`
- 🎯 الهدف: تطبيق منطق البيع الكامل

**خيار 2: إدارة المنتجات**
- 📍 الموقع: `lib/features/products/`
- 🎯 الهدف: CRUD كامل للمنتجات

**خيار 3: التقارير**
- 📍 الموقع: `lib/features/reports/`
- 🎯 الهدف: عرض تقارير بالرسوم البيانية

---

## 🆘 مشاكل شائعة وحلولها

### ❌ Build Runner لا يعمل

**الحل:**
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### ❌ الخط لا يظهر

**الحل:**
- الخط متضمن بالفعل في المشروع
- شغل `flutter clean` ثم `flutter run`

### ❌ Database errors

**الحل:**
```bash
# امسح البيانات وأعد التشغيل
flutter clean
flutter run
```

### ❌ Import errors

**الحل:**
- تأكد من تشغيل build_runner
- تأكد من عدم وجود أخطاء في الكود

---

## 📞 الحصول على المساعدة

### الموارد:

1. 📖 **README.md** - نظرة عامة شاملة
2. 📝 **INSTRUCTIONS.md** - تعليمات تفصيلية
3. ✅ **TODO.md** - قائمة المهام
4. 🏗️ **PROJECT_STRUCTURE.md** - بنية المشروع

### المراجع الخارجية:

- [Drift Documentation](https://drift.simonbinder.eu/)
- [Riverpod Documentation](https://riverpod.dev/)
- [go_router Documentation](https://pub.dev/packages/go_router)
- [Flutter Documentation](https://flutter.dev/docs)

---

## ✨ ملاحظة أخيرة

هذا المشروع مبني بـ **Clean Architecture** و **Best Practices**!

كل شيء منظم ومقسم بشكل احترافي. استمتع بالتطوير! 🚀

---

<div align="center">
  <h3>✨ Developed By Hamza Abu Serriya ✨</h3>
  <p>Senior Mobile Engineer</p>
  <p>صنع بحب باستخدام Flutter 💙</p>
</div>
