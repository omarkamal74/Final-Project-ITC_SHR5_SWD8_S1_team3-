<div align="center">

<img src="https://img.shields.io/badge/ESLAHAK-إصلاحك-195B66?style=for-the-badge&logo=flutter&logoColor=white" alt="Eslahak" />

# Eslahak | إصلاحك
**تطبيق حجز خدمات الصيانة المنزلية وربط العملاء بالفنيين في مصر**

تطبيق موبايل بواجهتين مترابطتين (**عميل** و **فني**) مبني بـ **Flutter** و **Firebase** باللغة العربية (`RTL`). بيحل مشكلة عشوائية اختيار الفنيين وعدم وضوح الأسعار والمواعيد، من خلال اتفاق رسمي داخل التطبيق قبل الزيارة، ومتابعة لحظية لحالة الطلب لحد التسليم والتقييم.

<br />

[![Flutter](https://img.shields.io/badge/Flutter-Dart-195B66?style=flat-square&logo=flutter&logoColor=white)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Auth%20%7C%20Firestore-236E7A?style=flat-square&logo=firebase&logoColor=white)](https://firebase.google.com)
[![Cubit](https://img.shields.io/badge/State-flutter__bloc%20(Cubit)-2E8290?style=flat-square&logo=dart&logoColor=white)](https://pub.dev/packages/flutter_bloc)
[![Figma](https://img.shields.io/badge/Figma-55%20Screens-3B96A5?style=flat-square&logo=figma&logoColor=white)](https://www.figma.com/design/LDTEg0YAVLm9BuatcOf7ru/ESLAHAK?node-id=0-1)
[![DEPI](https://img.shields.io/badge/DEPI-Round%205%20%7C%20ITC-16262D?style=flat-square)](https://depi.gov.eg)

<br />

[**تصميم Figma (55 شاشة)**](https://www.figma.com/design/LDTEg0YAVLm9BuatcOf7ru/ESLAHAK?node-id=0-1) &nbsp;|&nbsp; [**فيديو العرض التجريبي (Demo)**](https://drive.google.com/drive/folders/1sqIpnnuZLJTqIs5xCubtdLazZexWjyM?usp=sharing) &nbsp;|&nbsp; [**المستودع البرمجي (Repo)**](https://github.com/omarkamal74/Final-Project-ITC-SHR5-SWD8-S1-team3-)

</div>

---

## فريق العمل (Team 3 — DEPI Round 5)

**البرنامج:** مبادرة رواد مصر الرقمية (DEPI - Round 5) • **التنفيذ:** كلية تكنولوجيا المعلومات (ITC) • **الإشراف:** م. سلمى يحيى (`Eng. Salma Yehia`) • **المجموعة:** `SHR5_SWD8_S1`

| # | الاسم | الدور والمسؤولية | الشاشات المنفذة | التواصل |
| :---: | :--- | :--- | :---: | :--- |
| **1** | **عمر كمال عبد الحميد** | **Team Leader** — Lists & Account Screens | `C20–C29`, `T22–T23` (12) | [Email](mailto:omar.kamal7420@gmail.com) |
| **2** | **نور السيد مصلح** | Design System & Final Integration | `C01–C06`, `T24–T26` (9) | [Email](mailto:nourelsayedalomda@gmail.com) |
| **3** | **عهد السيد محمود** | Order Details & Tracking | `C07–C19` (13) | [Email](mailto:ahdelsaid12@gmail.com) |
| **4** | **محمد عطية محمد** | Technician Onboarding & Requests | `T01–T12` (12) | [Email](mailto:mohamedserad4@gmail.com) |
| **5** | **أحمد أسامة صبري** | Agreement & Job Execution | `T13–T21` (9) | [Email](mailto:ahmedosama20509@gmail.com) |

---

## فكرة التطبيق بإيجاز (What Eslahak Does)

| العنصر | التفاصيل |
| :--- | :--- |
| **المشكلة** | الاعتماد على المعارف في إيجاد فني، غياب التسعير المسبق، عدم وجود تتبع للطلب، ومشاركة عنوان العميل مبكراً. |
| **الحل** | منصة واحدة تجمع **8 تخصصات صيانة** across **27 محافظة**؛ العميل يختار الفني الأنسب، يتفق معه على السعر والموعد رسمياً داخل التطبيق، ويتابع التنفيذ خطوة بخطوة. |
| **الأمان والثقة** | مراجعة بيانات وبطاقة الفني قبل تفعيل حسابه، وإخفاء العنوان التفصيلي للعميل تماماً حتى يوافق الفني على الطلب. |
| **حجم المشروع** | **55 شاشة** مصممة على Figma (29 للعميل و 26 للفني) + كود موحد لـ Android و iOS + اجتياز **15/15** سيناريو اختبار. |

---

## المميزات الأساسية (Core Features)

| الطرف | أبرز المميزات المنفذة |
| :--- | :--- |
| **العميل (Customer)** | • تسجيل الدخول بالبريد الإلكتروني أو **Google Sign-In**.<br>• تصفح الفنيين في 8 أقسام (تكييف، سباكة، كهرباء، نجارة، نقاشة، أجهزة منزلية، تنظيف، خدمات أخرى).<br>• فلترة حسب المحافظة/المدينة والترتيب حسب أقل سعر.<br>• إرسال طلب مع وصف المشكلة وصور اختيارية وتحديد الموعد.<br>• محادثة فورية مع الفني، اعتماد عرض السعر والوقت، وتقييم الخدمة بعد الانتهاء. |
| **الفني (Technician)** | • تسجيل حساب جديد مع رفع بيانات التخصص وصورة البطاقة الشخصية (وجه وظهر).<br>• شاشة حالة الحساب (`قيد المراجعة` / `مرفوض مع السبب وإمكانية التعديل` / `مقبول`).<br>• استقبال الطلبات وقبولها أو رفضها مع ذكر السبب.<br>• إرسال مقترح اتفاق (السعر النهائي + مدة العمل + الموعد) وتحديث مراحل التنفيذ.<br>• لوحة تحكم لحالة التواجد (`متاح / غير متاح`)، الأرباح، وعدد الطلبات المكتملة. |
| **المراجعة والدعم** | • مراجعة حسابات الفنيين الجدد قبل ظهورهم للعملاء.<br>• نظام إشعارات لحظي لكل تحديث في الطلب + نموذج للإبلاغ عن المشكلات والدعم الفني. |

---

## دورة حياة الطلب (Order Lifecycle)

| الحالة (`Status`) | ماذا يحدث في النظام؟ | الخطوة التالية |
| :--- | :--- | :--- |
| **`pending`** | أرسل العميل الطلب وفي انتظار رد الفني (العنوان التفصيلي مخفي). | قبول أو رفض الفني |
| **`accepted`** | وافق الفني، فُتحت المحادثة الفورية، وظهر له العنوان الكامل. | إرسال الفني عرض السعر والموعد |
| **`proposed`** | أرسل الفني مقترح السعر والمدة وموعد الزيارة. | موافقة أو رفض العميل |
| **`on_the_way`** | تم تثبيت الاتفاق والفني في طريقه لموقع العميل. | إنهاء الفني للعمل |
| **`tech_done`** | أبلغ الفني عبر التطبيق بانتهاء الخدمة. | تأكيد العميل للاستلام |
| **`completed / rated`** | أكد العميل الإتمام وأضاف تقييمه (يتحدث متوسط تقييم الفني تلقائياً). | إغلاق الطلب |
| **`declined / cancelled`** | رفض الفني الطلب أو ألغاه العميل قبل البدء. | إغلاق الطلب |

---

## التقنيات والمعمارية (Tech Stack & Architecture)

### الأدوات والمكتبات
| التصنيف | التقنيات المستخدمة |
| :--- | :--- |
| **Framework & Language** | `Flutter` • `Dart` |
| **State Management** | `flutter_bloc` (`Cubit` — `GovernorateCubit`, `StreamListCubit`) |
| **Backend & Database** | `Firebase Authentication` • `Google Sign-In` • `Cloud Firestore` (Real-time Streams & Transactions) |
| **Packages** | `image_picker` • `google_fonts` (Cairo) • `firebase_messaging` • `fluttertoast` |
| **UI/UX Design System** | `Figma` • خط **Cairo** • أيقونات **Tabler Icons** • دعم كامل لـ **RTL** |
| **Color Palette** | Primary `#195B66` • Background `#F6F9F9` • Text `#16262D` |

### الطبقات البرمجية وقاعدة البيانات
* **Layered Architecture:** `Presentation (Screens/Widgets)` ➔ `State (Cubits)` ➔ `Repository & Services (DataRepository, RequestsService)` ➔ `Firebase (Auth & Firestore)`.
* **Firestore Collections:**
  * `users` *(بيانات العملاء + `notifications`)*
  * `technicians` *(بيانات الفنيين، التخصص، حالة التوثيق، التقييمات + `reviews` & `notifications`)*
  * `Requests` *(تفاصيل الطلب، الحالة، الاتفاق، ورقم تسلسلي عبر `Firestore Transaction`)*
  * `chats` *(المحادثات المرتبطة برقم الطلب + `messages`)*
  * `Counters` & `support_messages` *(ترقيم الطلبات وبلاغات الدعم)*

---

## التشغيل المحلي وخطة التطوير (Setup & Roadmap)

### خطوات التشغيل
```bash
git clone [https://github.com/omarkamal74/Final-Project-ITC-SHR5-SWD8-S1-team3-.git](https://github.com/omarkamal74/Final-Project-ITC-SHR5-SWD8-S1-team3-.git)
cd Final-Project-ITC-SHR5-SWD8-S1-team3-
flutter pub get
flutter run
