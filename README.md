<div align="center">

<img src="https://img.shields.io/badge/ESLAHAK-إصلاحك-195B66?style=for-the-badge&logo=flutter&logoColor=white" alt="Eslahak" />

# Eslahak | إصلاحك
### تطبيق حجز خدمات الصيانة المنزلية وربط العملاء بالفنيين في مصر

**إصلاحك (Eslahak)** هو تطبيق موبايل عربي يربط العملاء بفنيي الصيانة المنزلية المعتمدين في مختلف محافظات مصر في مكان واحد. يتيح التطبيق للعميل اختيار الفني المناسب حسب التخصص والتقييم والسعر، والتواصل معه عبر محادثة فورية لاعتماد السعر وموعد الزيارة مسبقاً قبل حضوره للمنزل. كما يوفّر تتبعاً لحظياً لحالة الطلب خطوة بخطوة مع حماية خصوصية عنوان العميل حتى قبول الطلب، وتقييم الخدمة بعد الانتهاء.

<br />

[![Flutter](https://img.shields.io/badge/Flutter-Dart-195B66?style=flat-square&logo=flutter&logoColor=white)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Auth%20%7C%20Firestore-236E7A?style=flat-square&logo=firebase&logoColor=white)](https://firebase.google.com)
[![Cubit](https://img.shields.io/badge/State-flutter__bloc%20(Cubit)-2E8290?style=flat-square&logo=dart&logoColor=white)](https://pub.dev/packages/flutter_bloc)
[![Figma](https://img.shields.io/badge/Figma-55%20Screens-3B96A5?style=flat-square&logo=figma&logoColor=white)](https://www.figma.com/design/LDTEg0YAVLm9BuatcOf7ru/ESLAHAK?node-id=0-1)
[![DEPI](https://img.shields.io/badge/DEPI-Round%205%20%7C%20ITC-16262D?style=flat-square)](https://depi.gov.eg)

<br />

[**Figma Design (55 Screens)**](https://www.figma.com/design/LDTEg0YAVLm9BuatcOf7ru/ESLAHAK?node-id=0-1) &nbsp;|&nbsp; [**Demo Video (Drive)**](https://drive.google.com/file/d/1JZ5CF4Rmxub5MnrRbP4AbCD_6YGpLwTz/view?usp=sharing) &nbsp;|&nbsp; [**GitHub Repository**](https://github.com/omarkamal74/Final-Project-ITC-SHR5-SWD8-S1-team3-)

</div>

---

## Chapter 1: Introduction

* **Program:** DEPI Round 5 — Cross-Platform Mobile App Development
* **Executed By:** ITC (Information Technology College)
* **Supervisor:** Eng. Salma Yehia
* **Group / Date:** `SHR5_SWD8_S1` Team 3 — December 2026

### 1.1 About This Document
توثيق مشروع تخرج **إصلاحك (Eslahak)** من الفكرة والتحليل والتصميم حتى التنفيذ والاختبار وخطة التطوير.

### 1.2 The Team

| # | Name | Role | Screens | Email |
| :---: | :--- | :--- | :---: | :--- |
| 1 | **Omar Kamal Abdelhamid** | Team Leader — Lists & Account Screens | `C20–C29`, `T22–T23` (12) | `omar.kamal7420@gmail.com` |
| 2 | **Nour Elsayed Mosleh** | Design System & Final Integration | `C01–C06`, `T24–T26` (9) | `nourelsayedalomda@gmail.com` |
| 3 | **Ahd Elsaid Mahmoud** | Order Details & Tracking | `C07–C19` (13) | `ahdelsaid12@gmail.com` |
| 4 | **Mohamed Attia Mohamed** | Technician Onboarding & Requests | `T01–T12` (12) | `mohamedserad4@gmail.com` |
| 5 | **Ahmed Osama Sabry** | Agreement & Job Execution | `T13–T21` (9) | `ahmedosama20509@gmail.com` |

### 1.3 Abstract
تطبيق عربي (`RTL`) بواجهتين (**عميل** و **فني**) مبني بـ **Flutter** و **Firebase** و **Cubit**، يربط العملاء بفنيي الصيانة في مصر مع اتفاق واضح على السعر والموعد قبل الزيارة، وتتبع لحظي للطلب، وتصميم **55 شاشة** على Figma (29 للعميل، 26 للفني).

---

## Chapter 2: Project Idea

### 2.1 Problem Statement
اعتماد عشوائي على المعارف، سعر وموعد غير واضحين قبل الزيارة، غياب سجل للاتفاق أو تتبع الطلب، ومشاركة العنوان مبكراً.

### 2.2 Project Objectives

| # | Objective |
| :---: | :--- |
| 01 | تجربة واحدة بواجهتين مترابطتين: عميل وفني. |
| 02 | بحث واختيار الفني حسب التخصص، المنطقة، التقييم، والسعر. |
| 03 | تثبيت السعر والموعد عبر اتفاق يوافق عليه الطرفان. |
| 04 | حماية المستخدمين بمراجعة حسابات الفنيين وإخفاء العنوان حتى القبول. |

### 2.3 Proposed Solution
**Request** (وصف المشكلة) ➔ **Agree** (محادثة واعتماد السعر والوقت) ➔ **Follow** (تتبع الحالة) ➔ **Rate** (تأكيد ومراجعة).

---

## Chapter 3: Analysis

### 3.1 Functional Requirements

| ID | Requirement |
| :--- | :--- |
| `FR-01` | تسجيل ودخول العميل بالبريد أو Google واستعادة كلمة المرور |
| `FR-02` | تسجيل الفني بالبيانات، التخصص، السعر، المدن، وصور البطاقة |
| `FR-03` | مراجعة حساب الفني (`pending` / `accepted` / `rejected` مع السبب) |
| `FR-04` | تصفح وبحث الفنيين حسب الخدمة والمنطقة والفرز بالأقل سعراً |
| `FR-05` | عرض ملف الفني والتقييمات ومراجعات العملاء |
| `FR-06` | إرسال طلب خدمة مع الوصف، العنوان، والموعد |
| `FR-07` | قبول أو رفض الطلب من الفني |
| `FR-08` | محادثة فورية داخل التطبيق بعد القبول |
| `FR-09` | اقتراح السعر والمدة والموعد وموافقة العميل أو رفضه |
| `FR-10` | تتبع حالة الطلب حتى الإتمام |
| `FR-11` | تأكيد الإتمام وتقييم الفني |
| `FR-12` | إشعارات داخلية، إلغاء، إتاحة الفني، ودعم فني |

### 3.2 Non-Functional Requirements

| ID | Category | Requirement |
| :--- | :--- | :--- |
| `NFR-01` | Usability | واجهة عربية `RTL` بألوان واضحة للحالات |
| `NFR-02` | Consistency | نظام تصميم موحد (ألوان، خط Cairo، مسافات، أيقونات) |
| `NFR-03` | Privacy | إظهار العنوان الكامل للفني بعد القبول فقط |
| `NFR-04` | Trust | مراجعة هوية الفني قبل ظهوره للعملاء |
| `NFR-05` | Portability | كود Flutter واحد لـ Android و iOS |
| `NFR-06` | Maintainability | ترقيم `C01–C29` و `T01–T26` بمكونات قابلة لإعادة الاستخدام |

### 3.3 & 3.4 Diagrams
* **Use Case Diagram (Page 7):** `assets/booklet/use-case.png`
* **Firestore Data Model (Page 8):** `assets/booklet/data-model.png` — Collections: `users`, `technicians`, `Requests`, `Counters` (Transaction), `chats`, `support_messages`.

---

## Chapter 4: Design

### 4.1 Architecture & Design System
* **Colors:** Primary `#195B66` • Background `#F6F9F9` • Text `#16262D`
* **Typography & Icons:** خط **Cairo** • أيقونات **Tabler Icons** • تخطيط **RTL**
* **Layers:** `Presentation` (Screens/Widgets) ➔ `State` (`GovernorateCubit`, `StreamListCubit`) ➔ `Services & Repository` (`Authmanagement`, `Firebasemanagement`, `RequestsService`, `DataRepository`) ➔ `Firebase` (Auth, Google Sign-In, Cloud Firestore).

### 4.2 Order Status Model

| Status | Meaning | Next Step |
| :--- | :--- | :--- |
| `pending` | Request sent | Accept or decline |
| `accepted` | Technician accepted; chat open | Technician sends a proposal |
| `proposed` | Price and time proposed | Customer approves or rejects |
| `on_the_way` | Approved; technician coming | Technician finishes |
| `tech_done` | Technician reports completion | Customer confirms |
| `completed / rated` | Service done | Rating |
| `declined / cancelled` | Order closed | New request |

---

## Chapter 5: Implementation

### 5.1 Tools Used

| Category | Tools |
| :--- | :--- |
| Framework | Flutter (Dart) |
| State Management | `flutter_bloc` (Cubit) |
| Backend | Firebase Authentication, Google Sign-In, Cloud Firestore |
| Device Features | `image_picker`, `firebase_messaging` |
| UI | `google_fonts` (Cairo), `fluttertoast` |
| Design | Figma, HTML prototype |

### 5.2 Main Parts & 5.3 Screens
8 أقسام صيانة عبر 27 محافظة، ترقيم تسلسلي للطلبات عبر Firestore Transaction، شات لحظي، تتبع وتقييم، وإدارة الحساب والدعم (صور الشاشات من الكتيب: `assets/booklet/screens-overview.png` و `assets/booklet/order-flow.png`).

---

## Chapter 6: Testing & Results

### 6.1 Testing Strategy

| Test Level | Tool | What Was Tested | Result |
| :--- | :--- | :--- | :---: |
| Prototype flow checks | Playwright script | Main flows and exceptions | 15 / 15 passing |
| Visual check | Screen captures | RTL layout and states | Captured |
| App manual testing | Device / emulator | Flutter app flows | To be added |
| App automated tests | `flutter_test` | Not yet written | Next phase |

### 6.3 Results & Achievements
* **55** شاشة في Figma (29 عميل، 26 فني).
* **2** واجهة في Flutter بمصدر بيانات Firebase واحد.
* **8** أقسام صيانة و **15/15** اختبار تدفق ناجح.

---

## Chapter 7: Conclusion

### 7.2 Future Work

| Horizon | Planned Work |
| :--- | :--- |
| Short term | Upload photos and ID images to cloud storage; sort by rating; automated tests |
| Product | Push notifications and admin screen for reviewing technicians |
| Scale | More service categories and usability testing with real users |
| Business | In-app payment and commission per completed job |

### 7.4 Links
* **Figma Design:** https://www.figma.com/design/LDTEg0YAVLm9BuatcOf7ru/ESLAHAK?node-id=0-1
* **Team Repository:** https://github.com/omarkamal74/Final-Project-ITC-SHR5-SWD8-S1-team3-
* **Demo Video:** https://drive.google.com/file/d/1JZ5CF4Rmxub5MnrRbP4AbCD_6YGpLwTz/view?usp=sharing55** شاشة في Figma (29 عميل، 26 فني)
