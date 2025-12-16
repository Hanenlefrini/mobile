# بنية المشروع الكاملة

## 📁 هيكل الملفات

```
environmental_awareness/
│
├── 📄 README.md                              # الوثائق الرئيسية
├── 📄 PROJECT_SUMMARY.md                     # ملخص شامل للمشروع
├── 📄 PROJECT_STRUCTURE.md                   # هذا الملف (بنية المشروع)
├── 📄 QUICK_START.md                         # دليل البدء السريع
├── 📄 GAMES_GUIDE.md                         # شرح الألعاب بالتفصيل
│
├── 📄 pubspec.yaml                           # المكتبات والمعتمديات
├── 📄 analysis_options.yaml                  # إعدادات التحليل
├── 📄 .env                                   # متغيرات البيئة (Supabase)
├── 📄 .gitignore                             # ملفات Git المستثناة
│
├── 📂 lib/                                   # الكود المصدري الرئيسي
│   ├── 📄 main.dart                          # نقطة البداية + الإعدادات
│   │
│   ├── 📂 screens/                           # جميع الشاشات
│   │   ├── 📄 login_screen.dart              # شاشة تسجيل الدخول
│   │   ├── 📄 register_screen.dart           # شاشة إنشاء حساب
│   │   ├── 📄 home_screen.dart               # الصفحة الرئيسية
│   │   ├── 📄 game_selection_screen.dart     # اختيار اللعبة
│   │   ├── 📄 game_hero_level_select.dart    # اختيار مستوى البطل
│   │   │
│   │   └── 📂 games/                         # ملفات الألعاب
│   │       ├── 📄 dirty_beach_game.dart      # المستوى 1: الشاطئ
│   │       ├── 📄 forest_game.dart           # المستوى 2: الغابة
│   │       ├── 📄 eco_city_game.dart         # المستوى 3: المدينة
│   │       └── 📄 clean_ocean_game.dart      # المستوى 4: المحيط
│   │
│   └── 📂 services/                          # الخدمات والأدوات
│       └── 📄 game_service.dart              # خدمة إدارة الألعاب
│
├── 📂 supabase/                              # إعدادات قاعدة البيانات
│   └── 📂 migrations/                        # تطبيقات قاعدة البيانات
│       ├── 📄 20251215222338_create_user_profiles.sql
│       └── 📄 20251215224155_create_game_progress_table.sql
│
└── 📂 assets/                                # الموارد (الصور والخطوط)
    └── 📂 images/                            # الصور (مستقبلاً)
```

---

## 📊 ملخص الملفات

### ملفات الإعدادات الرئيسية

| الملف | الغرض | السطور |
|------|-------|--------|
| `pubspec.yaml` | المكتبات والإعدادات | ~40 |
| `.env` | بيانات Supabase | ~3 |
| `analysis_options.yaml` | قواعد التحليل | ~15 |
| `main.dart` | نقطة البداية | ~55 |

### ملفات الشاشات

| الملف | الغرض | السطور | الحالة |
|------|-------|--------|--------|
| `login_screen.dart` | تسجيل الدخول | 165 | ✅ مكتمل |
| `register_screen.dart` | إنشاء حساب | 215 | ✅ مكتمل |
| `home_screen.dart` | الصفحة الرئيسية | 520 | ✅ مكتمل |
| `game_selection_screen.dart` | اختيار اللعبة | 160 | ✅ مكتمل |
| `game_hero_level_select.dart` | اختيار المستوى | 270 | ✅ مكتمل |

### ملفات الألعاب

| الملف | المستوى | الهدف | السطور | الحالة |
|------|---------|--------|--------|--------|
| `dirty_beach_game.dart` | 1 | تنظيف الشاطئ | 350 | ✅ مكتمل |
| `forest_game.dart` | 2 | زراعة الأشجار | 310 | ✅ مكتمل |
| `eco_city_game.dart` | 3 | بناء المدينة | 380 | ✅ مكتمل |
| `clean_ocean_game.dart` | 4 | إنقاذ الحياة البحرية | 410 | ✅ مكتمل |

### ملفات الخدمات

| الملف | الغرض | السطور |
|------|-------|--------|
| `game_service.dart` | إدارة تقدم الألعاب | 90 |

### ملفات قاعدة البيانات

| الملف | الجدول | الحقول |
|------|--------|--------|
| `create_user_profiles.sql` | user_profiles | 7 |
| `create_game_progress_table.sql` | game_progress | 8 |

### ملفات الوثائق

| الملف | الهدف |
|------|-------|
| `README.md` | الوثائق الرئيسية الكاملة |
| `QUICK_START.md` | دليل البدء السريع |
| `PROJECT_SUMMARY.md` | ملخص شامل |
| `GAMES_GUIDE.md` | شرح تفصيلي للألعاب |
| `PROJECT_STRUCTURE.md` | بنية المشروع (هذا الملف) |

---

## 🔗 روابط الملفات بين بعضها

### تدفق المستخدم

```
main.dart (نقطة البداية)
    ↓
login_screen.dart (تسجيل دخول) OR register_screen.dart (إنشاء حساب)
    ↓
home_screen.dart (الصفحة الرئيسية)
    ↓
game_selection_screen.dart (اختيار لعبة)
    ↓
game_hero_level_select.dart (اختيار مستوى)
    ↓
dirty_beach_game.dart (المستوى 1) → forest_game.dart → eco_city_game.dart → clean_ocean_game.dart
```

### الاتصالات مع الخدمات

```
جميع ملفات الألعاب
    ↓
game_service.dart (حفظ التقدم والنقاط)
    ↓
Supabase (قاعدة البيانات)
```

---

## 📈 إحصائيات المشروع

### الأكواد الرئيسية

```
عدد الملفات: 20
عدد ملفات Dart: 11
عدد ملفات SQL: 2
عدد ملفات الوثائق: 5
عدد ملفات الإعدادات: 3

إجمالي أسطر الكود: 3500+
متوسط سطور الملف: 320
أكبر ملف: clean_ocean_game.dart (410 سطر)
أصغر ملف: .env (3 سطور)
```

### توزيع الكود

```
الشاشات والواجهات:  50% (1750 سطر)
الألعاب:           40% (1400 سطر)
الخدمات:           5%  (175 سطر)
الإعدادات:         5%  (175 سطر)
```

---

## 🎮 هيكل الألعاب

### اللعبة الأولى: بطل البيئة

```
GameSelectionScreen
    ↓
GameHeroLevelSelect (اختيار المستوى)
    ├─→ Level 1: DirtyBeachGame
    │       └─ 15 نفاية × 10 نقاط
    │       └ الوقت: 60 ثانية
    │
    ├─→ Level 2: ForestGame (بعد إكمال المستوى 1)
    │       └─ 20 شجرة × 15 نقطة
    │       └ الوقت: 90 ثانية
    │
    ├─→ Level 3: EcoCityGame (بعد إكمال المستوى 2)
    │       └─ 12 إجراء × 20 نقطة
    │       └ الوقت: 120 ثانية
    │
    └─→ Level 4: CleanOceanGame (بعد إكمال المستوى 3)
            └─ 10 كائنات + 5 شعاب
            └ الوقت: 90 ثانية
```

---

## 🗄️ هيكل قاعدة البيانات

### جدول user_profiles

```sql
┌─────────────────────────────────┐
│       user_profiles             │
├─────────────────────────────────┤
│ id (UUID, PK)                   │
│ full_name (TEXT)                │
│ age (INTEGER, CHECK 5-18)       │
│ created_at (TIMESTAMPTZ)        │
│ updated_at (TIMESTAMPTZ)        │
│ total_points (INTEGER)          │
│ games_completed (INTEGER)       │
└─────────────────────────────────┘
```

### جدول game_progress

```sql
┌──────────────────────────────────────┐
│        game_progress                 │
├──────────────────────────────────────┤
│ id (UUID, PK)                        │
│ user_id (UUID, FK → user_profiles)  │
│ game_id (TEXT)                       │
│ level (INTEGER)                      │
│ score (INTEGER)                      │
│ completed (BOOLEAN)                  │
│ created_at (TIMESTAMPTZ)             │
│ updated_at (TIMESTAMPTZ)             │
└──────────────────────────────────────┘
```

---

## 🔐 نظام الأمان (RLS)

### في user_profiles

```
SELECT: المستخدم يرى ملفه الخاص فقط
INSERT: المستخدم ينشئ ملفه الخاص
UPDATE: المستخدم يحدّث ملفه الخاص
DELETE: غير مسموح
```

### في game_progress

```
SELECT: المستخدم يرى تقدمه الخاص فقط
INSERT: المستخدم ينشئ تقدم جديد
UPDATE: المستخدم يحدّث تقدمه الخاص
DELETE: غير مسموح
```

---

## 📦 المكتبات المستخدمة

```yaml
dependencies:
  flutter: SDK
  supabase_flutter: ^2.0.0        # قاعدة البيانات والمصادقة
  flutter_dotenv: ^5.1.0          # متغيرات البيئة
  shared_preferences: ^2.2.2      # التخزين المحلي
  cupertino_icons: ^1.0.2         # الأيقونات

dev_dependencies:
  flutter_test: SDK
  flutter_launcher_icons: ^0.13.1 # أيقونة التطبيق
  flutter_native_splash: ^2.3.5   # شاشة البداية
```

---

## 🚀 خريطة الميزات

### المكتمل ✅

- [x] نظام المصادقة (تسجيل/دخول)
- [x] الملف الشخصي للمستخدم
- [x] الصفحة الرئيسية
- [x] لعبة واحدة كاملة (بطل البيئة)
- [x] 4 مستويات للعبة الأولى
- [x] نظام النقاط والتقدم
- [x] قاعدة البيانات الكاملة
- [x] واجهة عربية

### المخطط 🔜

- [ ] لعبة ثانية: تحدي تغير المناخ
- [ ] لعبة ثالثة: تحدي المدينة المستدامة
- [ ] نظام التصنيفات والعلامات
- [ ] الإنجازات والشارات
- [ ] الوضع متعدد اللاعبين
- [ ] الدعم الإنجليزي

---

## 📝 ملاحظات التطوير

### الاتفاقيات المستخدمة

- **الأسماء**: camelCase للمتغيرات والدوال
- **الثوابت**: CONSTANT_CASE
- **الفئات**: PascalCase
- **الملفات**: snake_case
- **الاتجاه**: RTL (Right-to-Left) للعربية

### معايير الكود

- All Flutter widgets are const when possible
- Using proper error handling with try-catch
- Proper null safety throughout
- Clear variable and function naming
- Comments for complex logic

### أفضل الممارسات

- ✅ Separation of concerns
- ✅ Reusable widgets
- ✅ Proper state management
- ✅ Safe database queries
- ✅ User feedback with snackbars
- ✅ Loading states for async operations

---

## 🔄 سير العمل (Workflow)

### للتطوير

```bash
git clone <repo>
cd environmental_awareness
flutter pub get
flutter run
```

### للاختبار

```bash
flutter test                    # الاختبارات الوحدية
flutter run --debug            # التصحيح
flutter run --release          # الإصدار النهائي
```

### للنشر

```bash
flutter build apk              # Android
flutter build appbundle        # Google Play
flutter build ios              # iOS
flutter build web              # Web
```

---

## 📞 معلومات التواصل والدعم

**المشروع:** تطبيق الوعي البيئي للأطفال
**الإصدار:** 1.0.0
**التاريخ:** ديسمبر 2025

للمزيد من المعلومات، راجع:
- 📘 README.md
- 🎮 GAMES_GUIDE.md
- 📊 PROJECT_SUMMARY.md
- 🚀 QUICK_START.md

---

**شكراً لاستخدام هذا التطبيق!** 🌍♻️🌱
