# 🛠️ دليل تثبيت Flutter (Windows)

هذا الدليل سيساعدك في تثبيت Flutter وتشغيل مشروع **Hyper Pro** لأول مرة.

---

## 1️⃣ تحميل Flutter SDK

1.  قم بتحميل Flutter من الرابط الرسمي:
    -   [اضغط هنا لتحميل Flutter لـ Windows](https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.19.0-stable.zip) (أو أحدث نسخة).
2.  فك الضغط عن الملف (`zip`) في مكان مناسب، مثلاً: `C:\src\flutter`.
    -   ⚠️ **تحذير:** لا تضعه في `C:\Program Files` بسبب مشاكل الصلاحيات.

---

## 2️⃣ إعداد Environment Variables (المسار)

لكي يعمل أمر `flutter` في التيرمينال، يجب إضافته إلى الـ Path:

1.  ابحث في الويندوز عن **"Edit the system environment variables"**.
2.  اضغط على زر **Environment Variables**.
3.  في قسم **User variables**، اختر **Path** واضغط **Edit**.
4.  اضغط **New** وأضف مسار مجلد `bin` الموجود داخل Flutter، مثلاً:
    ```
    C:\src\flutter\bin
    ```
5.  اضغط **OK** في كل النوافذ.

---

## 3️⃣ التحقق من التثبيت

افتح CMD أو PowerShell جديد (أغلق القديم) واكتب:

```bash
flutter doctor
```

سيقوم هذا الأمر بفحص النظام وإخبارك بما ينقصك (مثل Android Studio أو Visual Studio).

---

## 4️⃣ إعداد VS Code

1.  افتح VS Code.
2.  اذهب إلى قائمة **Extensions** (المكعبات على اليسار).
3.  ابحث عن **Flutter** وقم بتثبيتها.
4.  ابحث عن **Dart** وقم بتثبيتها (تأتي عادة مع Flutter).

---

## 5️⃣ تشغيل المشروع

بعد الانتهاء، عد إلى مجلد المشروع ونفذ:

```bash
# 1. تحميل المكتبات
flutter pub get

# 2. توليد الكود (مهم جداً لهذا المشروع)
flutter pub run build_runner build --delete-conflicting-outputs

# 3. التشغيل
flutter run
```

---

## 🆘 هل واجهت مشكلة؟

إذا ظهرت لك أخطاء في `flutter doctor`، غالباً ستحتاج لتثبيت:
-   **Android Studio** (مع SDK Command-line Tools).
-   **Visual Studio C++** (إذا كنت تريد تشغيل نسخة الويندوز).
