# 🎯 تعليمات التشغيل الكاملة - Hyper Pro

## 📦 خطوات الإعداد الأولي

### 1. تحميل وتثبيت المشروع

```bash
# Clone المشروع
cd ~/projects
git clone <repository-url> hyper_pro
cd hyper_pro

# تثبيت Dependencies
flutter pub get
```

### 2. ~~إضافة ملفات الخط~~ ✅ (متضمن!)

الخط **متضمن بالفعل** في المشروع!

✅ **Geeza Pro (خط الجيزة)** - خط iPhone العريض
- الموقع: `assets/fonts/GeezaPro-Regular.ttf`
- الحجم: ~1.4 MB
- **لا حاجة لتحميل أي شيء!**

راجع `FONTS_GUIDE.md` للمزيد من التفاصيل.

### 3. توليد الكود المطلوب

```bash
# توليد الكود لأول مرة
flutter pub run build_runner build --delete-conflicting-outputs

# أو للمراقبة المستمرة (أثناء التطوير)
flutter pub run build_runner watch --delete-conflicting-outputs
```

**⚠️ مهم:** يجب تشغيل build_runner قبل تشغيل التطبيق!

### 4. التحقق من الإعداد

```bash
# التحقق من عدم وجود أخطاء
flutter analyze

# تشغيل التطبيق
flutter run
```

---

## 🔨 توليد الكود (Build Runner)

### متى تحتاج لتوليد الكود؟

يجب تشغيل `build_runner` في الحالات التالية:

1. ✅ بعد إضافة أو تعديل ملفات Drift (tables/daos)
2. ✅ بعد إضافة Freezed classes
3. ✅ بعد إضافة JSON Serialization
4. ✅ بعد إضافة Riverpod providers مع annotations
5. ✅ عند استنساخ المشروع لأول مرة

### أوامر Build Runner

```bash
# توليد مرة واحدة (للإنتاج)
flutter pub run build_runner build --delete-conflicting-outputs

# المراقبة المستمرة (للتطوير)
flutter pub run build_runner watch --delete-conflicting-outputs

# حذف الملفات القديمة وإعادة التوليد
flutter pub run build_runner build --delete-conflicting-outputs
```

### الملفات المولدة

بعد تشغيل build_runner، ستجد الملفات التالية:

```
lib/database/
├── app_database.g.dart          # Drift database
├── daos/
│   ├── products_dao.g.dart      # Products DAO
│   └── sales_dao.g.dart         # Sales DAO
│
lib/core/errors/
└── failures.freezed.dart        # Freezed classes
```

---

## 🗄️ قاعدة البيانات

### الجداول المتوفرة

1. **Users** - المستخدمين
2. **Products** - المنتجات
3. **Sales** - المبيعات
4. **SaleItems** - تفاصيل المبيعات
5. **StockMovements** - حركات المخزون

### المستخدم الافتراضي

عند أول تشغيل، يتم إنشاء مستخدم افتراضي:

- **Username**: admin
- **PIN**: 1234
- **Role**: admin

**تغيير PIN:**
```dart
// في database/app_database.dart
// سطر 32: pinHash
// احسب hash جديد:
print(EncryptionHelper.hashPin('your-new-pin'));
```

### موقع قاعدة البيانات

```
Android: /data/data/com.example.hyper_pro/files/hyper_pro.db
iOS: /var/mobile/Containers/Data/Application/.../Documents/hyper_pro.db
```

---

## 🎨 التصميم والثيم

### الألوان الرئيسية

```dart
// في lib/core/constants/app_colors.dart

Primary Color: #6C5CE7  (البنفسجي الفاتح)
Secondary Color: #0F0F1E  (الأسود المزرق)
Success: #00D9A3
Error: #FF6B6B
Warning: #FFA94D
```

### استخدام Liquid Glass Effect

```dart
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
      child: YourWidget(),
    ),
  ),
)
```

### الخط المستخدم

```dart
// خط Geeza Pro (الجيزة) - متضمن في المشروع
Text(
  'مرحباً بكم',
  style: TextStyle(
    fontFamily: 'GeezaPro',
    fontSize: 16.sp,
  ),
)
```

### Responsive Sizes

استخدم دائماً `.w` و `.h` مع الأحجام:

```dart
// ✅ صحيح
fontSize: 16.sp,
padding: EdgeInsets.all(16.w),
width: 200.w,
height: 100.h,

// ❌ خاطئ
fontSize: 16,
padding: EdgeInsets.all(16),
width: 200,
height: 100,
```

---

## 🧭 التنقل (Routing)

### استخدام go_router

```dart
// الانتقال لصفحة
context.go(RouteNames.pos);

// الانتقال مع معاملات
context.go('/products/form?id=123');

// الرجوع للخلف
context.pop();

// استبدال الصفحة
context.pushReplacement(RouteNames.login);
```

### إضافة صفحة جديدة

1. أنشئ الشاشة في `lib/features/feature_name/presentation/screens/`
2. أضف Route في `lib/routes/app_router.dart`
3. أضف اسم Route في `lib/routes/route_names.dart`

---

## 🔐 المصادقة

### تسجيل الدخول

```dart
// في login_screen.dart
// PIN الافتراضي: 1234
// بعد التحقق بنجاح، يتم الانتقال إلى POS
```

### إضافة مستخدم جديد

```dart
// TODO: Implement in auth feature
// Use EncryptionHelper.hashPin() للتشفير
```

---

## 📱 الميزات المتاحة

### 1. نظام POS (قيد التطوير)

**الموقع:** `lib/features/pos/`

**المطلوب تطبيقه:**
- [ ] تحميل المنتجات من قاعدة البيانات
- [ ] البحث في المنتجات
- [ ] إضافة للسلة
- [ ] حساب المجموع
- [ ] تطبيق الخصومات
- [ ] إتمام البيع

### 2. إدارة المنتجات (جاهز للتطبيق)

**الموقع:** `lib/features/products/`

**DAO متوفر:** `ProductsDao`

**الوظائف المتاحة:**
```dart
// الحصول على جميع المنتجات
final products = await productsDao.getAllProducts();

// البحث
final results = await productsDao.searchProducts('query');

// إضافة منتج
await productsDao.insertProduct(ProductsCompanion(...));

// تحديث
await productsDao.updateProduct(product);

// حذف
await productsDao.deleteProduct(id);
```

### 3. الفواتير (جاهز للتطبيق)

**الموقع:** `lib/features/invoices/`

**DAO متوفر:** `SalesDao`

### 4. التقارير (جاهز للتطبيق)

**الموقع:** `lib/features/reports/`

**الوظائف المتاحة:**
```dart
// مبيعات اليوم
final todayTotal = await salesDao.calculateTodayTotalSales();

// أكثر المنتجات مبيعاً
final topProducts = await salesDao.getTopSellingProducts(10);
```

---

## 🎯 خطوات التطوير الموصى بها

### المرحلة 1: إكمال POS (أولوية عالية)

1. **تحميل المنتجات**
   - استخدم `ProductsDao.watchAllProducts()`
   - اعرضها في Grid

2. **البحث**
   - استخدم `ProductsDao.searchProducts()`
   - تحديث فوري في UI

3. **السلة**
   - أنشئ `CartProvider` بـ Riverpod
   - احفظ حالة السلة

4. **Checkout**
   - احسب المجموع
   - طبّق الخصم
   - احفظ في `Sales` و `SaleItems`
   - حدّث `Stock`

### المرحلة 2: المنتجات والمخزون

1. إكمال صفحة قائمة المنتجات
2. صفحة إضافة/تعديل منتج
3. صفحة حركات المخزون

### المرحلة 3: التقارير

1. تقرير مبيعات اليوم
2. تقرير مبيعات الشهر
3. رسوم بيانية بـ FL Chart

### المرحلة 4: النسخ الاحتياطي

1. Export to JSON
2. Import from JSON
3. استخدام `file_picker`

---

## 🐛 حل المشاكل الشائعة

### 1. أخطاء Build Runner

```bash
# حذف الملفات القديمة
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### 2. Database not found

```bash
# امسح البيانات وأعد التشغيل
flutter clean
flutter run
```

### 3. Riverpod errors

تأكد من:
- `ProviderScope` في main.dart
- استخدام `ref.watch()` في build method
- استخدام `ref.read()` في callbacks

### 4. الخط لا يظهر

تأكد من:
- الخط متضمن في المشروع (`assets/fonts/GeezaPro-Regular.ttf`)
- `pubspec.yaml` يحتوي على تعريف الخط
- تشغيل `flutter clean` ثم `flutter run`

---

## 📊 الأداء

### نصائح للأداء الأمثل

1. **استخدم Stream builders مع Drift**
```dart
StreamBuilder<List<ProductEntity>>(
  stream: productsDao.watchAllProducts(),
  builder: (context, snapshot) { ... },
);
```

2. **استخدم const constructors**
```dart
// ✅ صحيح
const Text('Hello');

// ❌ خاطئ
Text('Hello');
```

3. **Isolates للعمليات الثقيلة**
```dart
// في حالة معالجة JSON كبير
await compute(parseJson, jsonString);
```

---

## 🚀 بناء للإنتاج

### Android

```bash
# بناء APK
flutter build apk --release

# بناء App Bundle (للـ Play Store)
flutter build appbundle --release
```

### iOS

```bash
# بناء IPA
flutter build ios --release
```

---

## 📝 ملاحظات مهمة

1. ⚠️ **لا تنسى تشغيل build_runner بعد أي تعديل على:**
   - Database tables
   - Freezed classes
   - Riverpod providers
   - JSON models

2. ✅ **استخدم دائماً:**
   - `Either` من fpdart لمعالجة الأخطاء
   - `Failures` المعرفة في `core/errors/failures.dart`
   - Type-safe routing مع go_router

3. 🎨 **في التصميم:**
   - استخدم `AppColors` للألوان
   - استخدم `AppSizes` للأبعاد
   - استخدم `AppStrings` للنصوص
   - استخدم `.sp`, `.w`, `.h` للأحجام

4. 🔒 **الأمان:**
   - لا تخزن PINs بشكل مكشوف
   - استخدم `EncryptionHelper` دائماً
   - لا تضع API keys في الكود

---

## 👨‍💻 المطور

**Hamza Abu Serriya**
Senior Mobile Engineer

---

## 📞 الدعم

للمساعدة أو الاستفسارات، راجع:
- README.md
- التعليقات في الكود
- Drift Documentation: https://drift.simonbinder.eu/
- Riverpod Documentation: https://riverpod.dev/

---

<div align="center">
  <p>✨ صنع بحب باستخدام Flutter ✨</p>
</div>
