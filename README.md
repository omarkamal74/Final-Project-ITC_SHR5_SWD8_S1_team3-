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

[**Figma Design (55 Screens)**](https://www.figma.com/design/LDTEg0YAVLm9BuatcOf7ru/ESLAHAK?node-id=0-1) &nbsp;|&nbsp; [**Demo Video (Drive)**](Screen%20Record.mp4) &nbsp;|&nbsp;

</div>

---

## Chapter 1: Introduction

- **Program:** DEPI Round 5 — Cross-Platform Mobile App Development
- **Executed By:** ITC (Information Technology College)
- **Supervisor:** Eng. Salma Yehia
- **Group / Date:** `SHR5_SWD8_S1` Team 3 — December 2026

### 1.1 About This Document
توثيق مشروع تخرج **إصلاحك (Eslahak)** من الفكرة والتحليل والتصميم حتى التنفيذ والاختبار وخطة التطوير.

### 1.2 The Team

<table width="100%">
  <thead>
    <tr>
      <th width="6%" align="center">#</th>
      <th width="26%" align="left">Name</th>
      <th width="30%" align="left">Role</th>
      <th width="16%" align="center">Screens</th>
      <th width="22%" align="left">Email</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center">1</td>
      <td><strong>Omar Kamal Abdelhamid</strong></td>
      <td>Team Leader — Lists &amp; Account Screens</td>
      <td align="center"><code>C20–C29</code>, <code>T22–T23</code> (12)</td>
      <td><code>omar.kamal7420@gmail.com</code></td>
    </tr>
    <tr>
      <td align="center">2</td>
      <td><strong>Nour Elsayed Mosleh</strong></td>
      <td>Design System &amp; Final Integration</td>
      <td align="center"><code>C01–C06</code>, <code>T24–T26</code> (9)</td>
      <td><code>nourelsayedalomda@gmail.com</code></td>
    </tr>
    <tr>
      <td align="center">3</td>
      <td><strong>Ahd Elsaid Mahmoud</strong></td>
      <td>Order Details &amp; Tracking</td>
      <td align="center"><code>C07–C19</code> (13)</td>
      <td><code>ahdelsaid12@gmail.com</code></td>
    </tr>
    <tr>
      <td align="center">4</td>
      <td><strong>Mohamed Attia Mohamed</strong></td>
      <td>Technician Onboarding &amp; Requests</td>
      <td align="center"><code>T01–T12</code> (12)</td>
      <td><code>mohamedserad4@gmail.com</code></td>
    </tr>
    <tr>
      <td align="center">5</td>
      <td><strong>Ahmed Osama Sabry</strong></td>
      <td>Agreement &amp; Job Execution</td>
      <td align="center"><code>T13–T21</code> (9)</td>
      <td><code>ahmedosama20509@gmail.com</code></td>
    </tr>
  </tbody>
</table>

### 1.3 Abstract
تطبيق عربي (`RTL`) بواجهتين (**عميل** و **فني**) مبني بـ **Flutter** و **Firebase** و **Cubit**، يربط العملاء بفنيي الصيانة في مصر مع اتفاق واضح على السعر والموعد قبل الزيارة، وتتبع لحظي للطلب، وتصميم **55 شاشة** على Figma (29 للعميل، 26 للفني).

---

## Chapter 2: Project Idea

### 2.1 Problem Statement
اعتماد عشوائي على المعارف، سعر وموعد غير واضحين قبل الزيارة، غياب سجل للاتفاق أو تتبع الطلب، ومشاركة العنوان مبكراً.

### 2.2 Project Objectives

<table width="100%">
  <thead>
    <tr>
      <th width="10%" align="center">#</th>
      <th width="90%" align="left">Objective</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center">01</td>
      <td>تجربة واحدة بواجهتين مترابطتين: عميل وفني.</td>
    </tr>
    <tr>
      <td align="center">02</td>
      <td>بحث واختيار الفني حسب التخصص، المنطقة، التقييم، والسعر.</td>
    </tr>
    <tr>
      <td align="center">03</td>
      <td>تثبيت السعر والموعد عبر اتفاق يوافق عليه الطرفان.</td>
    </tr>
    <tr>
      <td align="center">04</td>
      <td>حماية المستخدمين بمراجعة حسابات الفنيين وإخفاء العنوان حتى القبول.</td>
    </tr>
  </tbody>
</table>

### 2.3 Proposed Solution
**Request** (وصف المشكلة) ➔ **Agree** (محادثة واعتماد السعر والوقت) ➔ **Follow** (تتبع الحالة) ➔ **Rate** (تأكيد ومراجعة).

---

## Chapter 3: Analysis

### 3.1 Functional Requirements

<table width="100%">
  <thead>
    <tr>
      <th width="12%" align="left">ID</th>
      <th width="88%" align="left">Requirement</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><code>FR-01</code></td>
      <td>تسجيل ودخول العميل بالبريد أو Google واستعادة كلمة المرور</td>
    </tr>
    <tr>
      <td><code>FR-02</code></td>
      <td>تسجيل الفني بالبيانات، التخصص، السعر، المدن، وصور البطاقة</td>
    </tr>
    <tr>
      <td><code>FR-03</code></td>
      <td>مراجعة حساب الفني (<code>pending</code> / <code>accepted</code> / <code>rejected</code> مع السبب)</td>
    </tr>
    <tr>
      <td><code>FR-04</code></td>
      <td>تصفح وبحث الفنيين حسب الخدمة والمنطقة والفرز بالأقل سعراً</td>
    </tr>
    <tr>
      <td><code>FR-05</code></td>
      <td>عرض ملف الفني والتقييمات ومراجعات العملاء</td>
    </tr>
    <tr>
      <td><code>FR-06</code></td>
      <td>إرسال طلب خدمة مع الوصف، العنوان، والموعد</td>
    </tr>
    <tr>
      <td><code>FR-07</code></td>
      <td>قبول أو رفض الطلب من الفني</td>
    </tr>
    <tr>
      <td><code>FR-08</code></td>
      <td>محادثة فورية داخل التطبيق بعد القبول</td>
    </tr>
    <tr>
      <td><code>FR-09</code></td>
      <td>اقتراح السعر والمدة والموعد وموافقة العميل أو رفضه</td>
    </tr>
    <tr>
      <td><code>FR-10</code></td>
      <td>تتبع حالة الطلب حتى الإتمام</td>
    </tr>
    <tr>
      <td><code>FR-11</code></td>
      <td>تأكيد الإتمام وتقييم الفني</td>
    </tr>
    <tr>
      <td><code>FR-12</code></td>
      <td>إشعارات داخلية، إلغاء، إتاحة الفني، ودعم فني</td>
    </tr>
  </tbody>
</table>

### 3.2 Non-Functional Requirements

<table width="100%">
  <thead>
    <tr>
      <th width="12%" align="left">ID</th>
      <th width="20%" align="left">Category</th>
      <th width="68%" align="left">Requirement</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><code>NFR-01</code></td>
      <td>Usability</td>
      <td>واجهة عربية <code>RTL</code> بألوان واضحة للحالات</td>
    </tr>
    <tr>
      <td><code>NFR-02</code></td>
      <td>Consistency</td>
      <td>نظام تصميم موحد (ألوان، خط Cairo، مسافات، أيقونات)</td>
    </tr>
    <tr>
      <td><code>NFR-03</code></td>
      <td>Privacy</td>
      <td>إظهار العنوان الكامل للفني بعد القبول فقط</td>
    </tr>
    <tr>
      <td><code>NFR-04</code></td>
      <td>Trust</td>
      <td>مراجعة هوية الفني قبل ظهوره للعملاء</td>
    </tr>
    <tr>
      <td><code>NFR-05</code></td>
      <td>Portability</td>
      <td>كود Flutter واحد لـ Android و iOS</td>
    </tr>
    <tr>
      <td><code>NFR-06</code></td>
      <td>Maintainability</td>
      <td>ترقيم <code>C01–C29</code> و <code>T01–T26</code> بمكونات قابلة لإعادة الاستخدام</td>
    </tr>
  </tbody>
</table>

### 3.3 & 3.4 Diagrams
- **Use Case Diagram (Page 7):** `assets/booklet/use-case.png`
- **Firestore Data Model (Page 8):** `assets/booklet/data-model.png` — Collections: `users`, `technicians`, `Requests`, `Counters` (Transaction), `chats`, `support_messages`.

---

## Chapter 4: Design

### 4.1 Architecture & Design System
- **
