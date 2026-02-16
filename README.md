# Hyper Pro - نظام نقطة البيع الاحترافي

<div align="center">
  <h3>🚀 Professional POS System with Clean Architecture</h3>
  <p>Built with Flutter, Drift (SQLite), Riverpod & Clean Architecture</p>
</div>

---

## 📋 المحتويات

- [نظرة عامة](#نظرة-عامة)
- [المميزات](#المميزات)
- [البنية المعمارية](#البنية-المعمارية)
- [التقنيات المستخدمة](#التقنيات-المستخدمة)
- [البدء](#البدء)
- [هيكل المشروع](#هيكل-المشروع)
- [توليد الكود](#توليد-الكود)
- [المطور](#المطور)

---

## 🎯 نظرة عامة

**Hyper Pro** هو نظام نقطة بيع احترافي مبني بـ Flutter مع التزام صارم بمبادئ Clean Architecture. يدعم التطبيق العمل بشكل كامل دون اتصال بالإنترنت (Offline-first) باستخدام قاعدة بيانات Drift (SQLite).

### 🎨 التصميم
- **Theme**: Liquid Glass بألوان البنفسجي الفاتح (`#6C5CE7`) والأسود المزرق (`#0F0F1E`)
- **UI Components**: تصميم iOS-style للـ Dialogs
- **Responsive**: استخدام `flutter_screenutil` لضبط جميع الأحجام
- **RTL Support**: دعم كامل للغة العربية

---

## ✨ المميزات

### 🛒 نظام POS
- واجهة بيع سريعة وسهلة الاستخدام
- البحث الفوري عن المنتجات
- مسح الباركود (Barcode Scanner)
- نظام خصومات متقدم (نسبة أو مبلغ ثابت)
- عربة تسوق ديناميكية

### 📦 إدارة المخزون
- تتبع تلقائي لحركات البيع والمرتجع
- تحديث فوري لقاعدة البيانات
- تنبيهات للمخزون المنخفض
- سجل كامل لحركات المخزون

### 📊 التقارير
- تقرير مبيعات اليوم
- تقرير مبيعات الشهر
- أكثر المنتجات مبيعاً
- رسوم بيانية تفاعلية (باستخدام FL Chart)

### 💾 النسخ الاحتياطي
- تصدير البيانات بصيغة JSON
- استيراد البيانات من ملفات JSON
- استخدام `file_picker` للوصول السهل للملفات

### 🔒 الأمان
- تشفير PIN محلياً باستخدام SHA-256
- عدم تخزين بيانات حساسة بشكل مكشوف
- مستخدم افتراضي (admin) مع PIN: 1234

---

## 🏗️ البنية المعمارية

التطبيق يتبع **Clean Architecture** بشكل صارم مع تقسيم واضح للطبقات:

```
├── Data Layer (طبقة البيانات)
│   ├── Data Sources (مصادر البيانات)
│   ├── Models (نماذج البيانات)
│   └── Repositories Implementation (تطبيق المستودعات)
│
├── Domain Layer (طبقة المنطق)
│   ├── Entities (الكيانات)
│   ├── Repositories (المستودعات - واجهات)
│   └── Use Cases (حالات الاستخدام)
│
└── Presentation Layer (طبقة العرض)
    ├── Providers (Riverpod)
    ├── Screens (الشاشات)
    └── Widgets (المكونات)
```

### Feature-based Structure
كل ميزة معزولة تماماً في مجلدها الخاص:
- `auth` - المصادقة
- `products` - المنتجات
- `pos` - نقطة البيع
- `invoices` - الفواتير
- `stock` - المخزون
- `reports` - التقارير
- `backup` - النسخ الاحتياطي
- `settings` - الإعدادات

---

## 🛠️ التقنيات المستخدمة

| التقنية | الإصدار | الاستخدام |
|---------|---------|-----------|
| **Flutter** | SDK 3.5.0+ | الإطار الأساسي |
| **Riverpod** | ^2.5.1 | State Management |
| **Drift (SQLite)** | ^2.18.0 | قاعدة البيانات المحلية |
| **go_router** | ^14.2.7 | التنقل Type-safe |
| **flutter_screenutil** | ^5.9.3 | Responsive UI |
| **fpdart** | ^1.1.0 | Functional Programming |
| **freezed** | ^2.5.7 | Code Generation |
| **fl_chart** | ^0.69.0 | الرسوم البيانية |
| **mobile_scanner** | ^5.2.3 | Barcode Scanner |
| **file_picker** | ^8.1.2 | اختيار الملفات |
| **crypto** | ^3.0.5 | التشفير |

---

## 🚀 البدء

### المتطلبات الأساسية
- Flutter SDK 3.5.0 أو أحدث
- Dart 3.5.0 أو أحدث

### التثبيت

1. **Clone المشروع**
```bash
git clone <repository-url>
cd hyper_pro
```

2. **تثبيت Dependencies**
```bash
flutter pub get
```

3. **~~إضافة خط Cairo~~ ✅ الخط متضمن!**
- ✅ خط **Geeza Pro (الجيزة)** متضمن في المشروع
- ✅ لا حاجة لتحميل أي خطوط إضافية
- الملف موجود: `assets/fonts/GeezaPro-Regular.ttf`

4. **توليد الكود**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

5. **تشغيل التطبيق**
```bash
flutter run
```

---

## 📁 هيكل المشروع

```
lib/
├── core/                      # الملفات الأساسية المشتركة
│   ├── constants/            # الثوابت (Colors, Strings, Sizes)
│   ├── errors/               # معالجة الأخطاء (Failures)
│   ├── utils/                # الأدوات المساعدة
│   ├── theme/                # التصميم (Liquid Glass Theme)
│   └── widgets/              # الـ Widgets المشتركة
│
├── features/                  # الميزات (Feature-based)
│   ├── auth/                 # المصادقة والتسجيل
│   ├── products/             # إدارة المنتجات
│   ├── pos/                  # نقطة البيع
│   ├── invoices/             # الفواتير
│   ├── stock/                # المخزون
│   ├── reports/              # التقارير
│   ├── backup/               # النسخ الاحتياطي
│   └── settings/             # الإعدادات
│
├── database/                  # قاعدة البيانات (Drift)
│   ├── tables/               # تعريفات الجداول
│   ├── daos/                 # Data Access Objects
│   └── app_database.dart     # ملف قاعدة البيانات الرئيسي
│
├── routes/                    # التنقل (go_router)
│   ├── app_router.dart       # تعريف المسارات
│   └── route_names.dart      # أسماء المسارات
│
└── main.dart                 # نقطة البداية
```

---

## 🔧 توليد الكود

التطبيق يستخدم `build_runner` لتوليد الكود تلقائياً:

### توليد الكود لأول مرة
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### المراقبة المستمرة أثناء التطوير
```bash
flutter pub run build_runner watch --delete-conflicting-outputs
```

### ما يتم توليده؟
- ✅ **Freezed**: Data classes مع copyWith, equality, toString
- ✅ **JSON Serializable**: toJson/fromJson methods
- ✅ **Riverpod Generator**: Providers مع Auto-dispose
- ✅ **Drift**: DAOs وجداول قاعدة البيانات

---

## 🔐 الأمان

### تشفير PIN
```dart
// التشفير
String hashedPin = EncryptionHelper.hashPin('1234');

// التحقق
bool isValid = EncryptionHelper.verifyPin('1234', hashedPin);
```

### المستخدم الافتراضي
- **Username**: admin
- **PIN**: 1234
- **Hash**: 03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4

---

## ⚡ الأداء

### معالجة قاعدة البيانات
- جميع استعلامات قاعدة البيانات تعمل بشكل Async
- استخدام `Isolates` عند الحاجة
- عدم حدوث Jank في الواجهة

### Reactive UI
- استخدام `watch()` في Drift للتحديثات الفورية
- Riverpod للـ State Management الفعّال

---

## 📱 الشاشات

### 1. Splash Screen
- شاشة البداية مع Animation
- التحقق من حالة المستخدم

### 2. Login Screen
- إدخال PIN بتصميم iOS
- Numpad مخصص
- التحقق من الصلاحيات

### 3. POS Screen
- عرض المنتجات في Grid
- البحث الفوري
- عربة التسوق
- نظام الخصومات
- Checkout

### 4. Products Screen
- قائمة المنتجات
- إضافة/تعديل/حذف
- البحث والتصفية

### 5. Reports Screen
- تقارير يومية وشهرية
- رسوم بيانية
- أكثر المنتجات مبيعاً

### 6. Settings Screen
- الإعدادات العامة
- **Developed By Hamza Abu Serriya** ✨

---

## 🎯 الخطوات القادمة

- [ ] إكمال تطبيق جميع Use Cases
- [ ] إضافة المزيد من التقارير التفصيلية
- [ ] تطبيق Barcode Scanner كاملاً
- [ ] إضافة دعم للطباعة (Receipts)
- [ ] تطبيق المزامنة مع Cloud (اختياري)
- [ ] دعم تعدد المستخدمين
- [ ] إضافة Dashboard احترافي

---

## 👨‍💻 المطور

<div align="center">
  <h3>✨ Developed By Hamza Abu Serriya ✨</h3>
  <p>Senior Mobile Engineer</p>
</div>

---

## 📄 الرخصة

هذا المشروع مفتوح المصدر ومتاح للاستخدام التعليمي والتجاري.

---

<div align="center">
  <p>صنع بـ ❤️ باستخدام Flutter</p>
  <p>© 2026 Hyper Pro. All rights reserved.</p>
</div>
