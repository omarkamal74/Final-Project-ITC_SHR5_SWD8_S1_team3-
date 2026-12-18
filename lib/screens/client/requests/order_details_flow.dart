import 'package:flutter/material.dart';

void openTeamPage(BuildContext context) {}

BoxDecoration cardBox([Color? border]) => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(18),
  border: border != null ? Border.all(color: border) : null,
  boxShadow: [
    BoxShadow(
      color: Colors.black.withOpacity(0.03),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ],
);

class AppBottomNav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _navItem(
            Icons.home_outlined,
            'الرئيسية',
            false,
            () => openTeamPage(context),
          ),
          _navItem(
            Icons.assignment_outlined,
            'طلباتي',
            true,
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => EmptyOrdersScreen()),
            ),
          ),
          _navItem(
            Icons.chat_bubble_outline,
            'رسايلي',
            false,
            () => openTeamPage(context),
          ),
          _navItem(
            Icons.person_outline,
            'حسابي',
            false,
            () => openTeamPage(context),
          ),
        ],
      ),
    );
  }

  Widget _navItem(
    IconData icon,
    String label,
    bool active,
    VoidCallback onTap,
  ) {
    Color c = active ? Color(0xFF134E55) : Color(0xFF64748B);
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          decoration: BoxDecoration(
            color: active ? Color(0xFFE6F0F1) : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: c, size: 22),
              SizedBox(height: 4),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: active ? FontWeight.bold : FontWeight.normal,
                    color: c,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OrderHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onBack;

  OrderHeader({
    this.title = 'تفاصيل الطلب',
    required this.subtitle,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Row(
        children: [
          InkWell(
            onTap: onBack ?? () => Navigator.maybePop(context),
            borderRadius: BorderRadius.circular(22),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: Color(0xFFE2E8F0)),
              ),
              child: Icon(Icons.arrow_back, color: Color(0xFF0F172A), size: 20),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A),
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TechCard extends StatelessWidget {
  final bool darkChatButton;
  TechCard({this.darkChatButton = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14),
      decoration: cardBox(),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: Color(0xFFE6F0F1),
            child: Text(
              'ع',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF134E55),
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'الفني: علي محمود',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A),
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        'كهرباء • ',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ),
                    Icon(Icons.star, color: Color(0xFFF59E0B), size: 15),
                    SizedBox(width: 2),
                    Text(
                      '4.7',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFD97706),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 8),
          InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ChatScreen()),
            ),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: darkChatButton ? Color(0xFF134E55) : Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.chat_bubble_outline,
                    size: 16,
                    color: darkChatButton ? Colors.white : Color(0xFF64748B),
                  ),
                  SizedBox(width: 6),
                  Text(
                    'شات',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: darkChatButton ? Colors.white : Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OrderTimelineCard extends StatelessWidget {
  final int activeStep;
  OrderTimelineCard({required this.activeStep});

  @override
  Widget build(BuildContext context) {
    List<String> steps = [
      'تم إرسال الطلب',
      'قبول الفني',
      'الفني في الطريق',
      'تمت الخدمة',
    ];
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: cardBox(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'حالة الطلب',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
          SizedBox(height: 14),
          ...List.generate(steps.length, (i) {
            bool done = i < activeStep, curr = i == activeStep;
            Color c = done
                ? Color(0xFF15803D)
                : (curr ? Color(0xFFD97706) : Color(0xFFCBD5E1));
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: (done || curr) ? c : Colors.white,
                        border: Border.all(color: c, width: 2),
                      ),
                      child: done
                          ? Icon(Icons.check, size: 14, color: Colors.white)
                          : null,
                    ),
                    if (i < steps.length - 1)
                      Container(
                        width: 2,
                        height: 24,
                        color: done ? Color(0xFF15803D) : Color(0xFFE2E8F0),
                      ),
                  ],
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Text(
                      steps[i],
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: curr ? FontWeight.bold : FontWeight.w500,
                        color: curr
                            ? Color(0xFF0F172A)
                            : (done ? Color(0xFF334155) : Color(0xFF94A3B8)),
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class OrderDetailsBox extends StatelessWidget {
  final String problem;
  OrderDetailsBox({
    this.problem = 'فيشة في الصالة مش بتشتغل، ومحتاج كابل جديد.',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: cardBox(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _row('المشكلة', problem),
          Divider(height: 24, color: Color(0xFFF1F5F9)),
          _row('العنوان', 'الشرقية، الزقازيق، شارع الجمهورية، عمارة 12'),
          Divider(height: 24, color: Color(0xFFF1F5F9)),
          _row('الموعد', 'الاثنين، ٢٣ نوفمبر • 3:00 م'),
          Divider(height: 24, color: Color(0xFFF1F5F9)),
          _row('السعر', '120 ج/ساعة (بدون مواد)'),
        ],
      ),
    );
  }

  Widget _row(String label, String value) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8))),
      SizedBox(height: 4),
      Text(value, style: TextStyle(fontSize: 14, color: Color(0xFF0F172A))),
    ],
  );
}

class StatusBanner extends StatelessWidget {
  final String title, subtitle;
  final Color bg, borderColor, titleColor, subColor;
  final VoidCallback? onTap;

  StatusBanner({
    required this.title,
    required this.subtitle,
    required this.bg,
    required this.borderColor,
    required this.titleColor,
    required this.subColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: titleColor,
              ),
            ),
            SizedBox(height: 4),
            Text(subtitle, style: TextStyle(fontSize: 13, color: subColor)),
          ],
        ),
      ),
    );
  }
}

class OrderPageScaffold extends StatelessWidget {
  final String orderId;
  final VoidCallback? onBack;
  final List<Widget> children;

  OrderPageScaffold({
    this.orderId = '101',
    this.onBack,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 20),
          child: Column(
            children: [
              OrderHeader(subtitle: 'طلب #$orderId', onBack: onBack),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Column(children: children),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(),
    );
  }
}

Widget primaryBtn(String text, VoidCallback? onPressed) => SizedBox(
  width: double.infinity,
  height: 50,
  child: ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFF134E55),
      disabledBackgroundColor: Color(0xFFE2E8F0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    child: FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: onPressed == null ? Color(0xFF94A3B8) : Colors.white,
        ),
      ),
    ),
  ),
);

Widget linkBtn(String text, Color color, VoidCallback onPressed) => SizedBox(
  width: double.infinity,
  child: TextButton(
    onPressed: onPressed,
    child: Text(
      text,
      style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w600),
    ),
  ),
);

class OrderAcceptedScreen extends StatelessWidget {
  final String? docId;
  final Map<String, dynamic>? orderData;
  OrderAcceptedScreen({this.docId, this.orderData});

  @override
  Widget build(BuildContext context) {
    return OrderPageScaffold(
      onBack: () => openTeamPage(context),
      children: [
        StatusBanner(
          title: 'الفني قبل طلبك',
          subtitle: 'تقدر تتواصل مع الفني في الشات وتتابع حالة الطلب',
          bg: Color(0xFFEAF4F6),
          borderColor: Color(0xFFBAE0E6),
          titleColor: Color(0xFF134E55),
          subColor: Color(0xFF1E5B63),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => TechOnTheWayScreen()),
          ),
        ),
        SizedBox(height: 12),
        TechCard(),
        SizedBox(height: 12),
        OrderTimelineCard(activeStep: 2),
        SizedBox(height: 12),
        OrderDetailsBox(),
        SizedBox(height: 12),
        linkBtn(
          'إلغاء الطلب',
          Color(0xFFDC2626),
          () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => TechDeclinedScreen()),
          ),
        ),
      ],
    );
  }
}

class TechOnTheWayScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return OrderPageScaffold(
      children: [
        StatusBanner(
          title: 'الفني في الطريق ليك',
          subtitle: 'جهّز المكان واستنى رسالة أو وصوله',
          bg: Color(0xFFEAF4F6),
          borderColor: Color(0xFFBAE0E6),
          titleColor: Color(0xFF134E55),
          subColor: Color(0xFF1E5B63),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ConfirmCompletionScreen()),
          ),
        ),
        SizedBox(height: 12),
        TechCard(),
        SizedBox(height: 12),
        OrderTimelineCard(activeStep: 3),
        SizedBox(height: 12),
        OrderDetailsBox(),
        SizedBox(height: 12),
        linkBtn(
          'مشكلة في الطلب؟ تواصل مع الدعم',
          Color(0xFF134E55),
          () => showSupportSheet(context),
        ),
      ],
    );
  }
}

class ConfirmCompletionScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return OrderPageScaffold(
      children: [
        StatusBanner(
          title: 'الفني بيقول إنه خلّص',
          subtitle: 'أكّد إنك استلمت الخدمة، أو بلّغ عن مشكلة',
          bg: Color(0xFFFEF9E7),
          borderColor: Color(0xFFFDE68A),
          titleColor: Color(0xFF92400E),
          subColor: Color(0xFFB45309),
        ),
        SizedBox(height: 12),
        TechCard(),
        SizedBox(height: 12),
        OrderTimelineCard(activeStep: 3),
        SizedBox(height: 12),
        OrderDetailsBox(),
        SizedBox(height: 16),
        primaryBtn(
          'تأكيد إتمام الخدمة',
          () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => RateTechScreen()),
          ),
        ),
        SizedBox(height: 8),
        linkBtn('في مشكلة', Color(0xFFDC2626), () => showSupportSheet(context)),
        linkBtn(
          'مشكلة في الطلب؟ تواصل مع الدعم',
          Color(0xFF134E55),
          () => showSupportSheet(context),
        ),
      ],
    );
  }
}

class RateTechScreen extends StatelessWidget {
  void _openRatingModal(BuildContext context) {
    int stars = 0;
    TextEditingController ctrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            24,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'قيّم علي محمود',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
              SizedBox(height: 16),
              Row(
                children: List.generate(
                  5,
                  (i) => Expanded(
                    child: IconButton(
                      onPressed: () => setModalState(() => stars = i + 1),
                      icon: Icon(
                        Icons.star,
                        size: 36,
                        color: i < stars
                            ? Color(0xFFF59E0B)
                            : Color(0xFFCBD5E1),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 14),
              TextField(
                controller: ctrl,
                decoration: InputDecoration(
                  hintText: 'اكتب رأيك (اختياري)',
                  hintStyle: TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
                  filled: true,
                  fillColor: Color(0xFFF8FAFC),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                ),
              ),
              SizedBox(height: 16),
              primaryBtn(
                'إرسال التقييم',
                stars == 0
                    ? null
                    : () {
                        Navigator.pop(ctx);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => RatedCompletedScreen(
                              stars: stars,
                              review: ctrl.text.isEmpty
                                  ? 'شغل ممتاز وفي الميعاد.'
                                  : ctrl.text,
                            ),
                          ),
                        );
                      },
              ),
              SizedBox(height: 8),
              linkBtn('مش دلوقتي', Color(0xFF64748B), () => Navigator.pop(ctx)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return OrderPageScaffold(
      children: [
        StatusBanner(
          title: 'قيّم الفني',
          subtitle: 'رأيك بيساعد عملاء تانيين (اضغط للتقييم)',
          bg: Color(0xFFFEF9E7),
          borderColor: Color(0xFFFDE68A),
          titleColor: Color(0xFF92400E),
          subColor: Color(0xFFB45309),
          onTap: () => _openRatingModal(context),
        ),
        SizedBox(height: 12),
        TechCard(),
        SizedBox(height: 12),
        OrderTimelineCard(activeStep: 4),
        SizedBox(height: 12),
        OrderDetailsBox(),
        SizedBox(height: 16),
        primaryBtn('اطلب تاني', () => openTeamPage(context)),
      ],
    );
  }
}

class RatedCompletedScreen extends StatelessWidget {
  final int stars;
  final String review;
  RatedCompletedScreen({
    this.stars = 5,
    this.review = 'شغل ممتاز وفي الميعاد.',
  });

  @override
  Widget build(BuildContext context) {
    return OrderPageScaffold(
      children: [
        StatusBanner(
          title: 'الخدمة انتهت • تم التقييم',
          subtitle: 'شكراً لتقييمك، رأيك بيساعد عملاء تانيين',
          bg: Color(0xFFE8F7EE),
          borderColor: Color(0xFFBBF7D0),
          titleColor: Color(0xFF15803D),
          subColor: Color(0xFF166534),
        ),
        SizedBox(height: 12),
        TechCard(),
        SizedBox(height: 12),
        OrderTimelineCard(activeStep: 4),
        SizedBox(height: 12),
        OrderDetailsBox(),
        SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16),
          decoration: cardBox(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'تقييمك',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
              SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    '$stars',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD97706),
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.star, color: Color(0xFFF59E0B), size: 16),
                ],
              ),
              SizedBox(height: 4),
              Text(
                review,
                style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
              ),
            ],
          ),
        ),
        SizedBox(height: 16),
        primaryBtn('اطلب تاني', () => openTeamPage(context)),
      ],
    );
  }
}

class TechDeclinedScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return OrderPageScaffold(
      orderId: '102',
      children: [
        StatusBanner(
          title: 'الفني اعتذر عن الطلب',
          subtitle: 'مش متاح في الميعاد ده',
          bg: Color(0xFFF1F5F9),
          borderColor: Color(0xFFCBD5E1),
          titleColor: Color(0xFF0F172A),
          subColor: Color(0xFF64748B),
        ),
        SizedBox(height: 12),
        TechCard(darkChatButton: false),
        SizedBox(height: 12),
        OrderDetailsBox(problem: 'لمبة الحمام محتاجة تغيير.'),
        SizedBox(height: 16),
        primaryBtn('اختار فني تاني', () => openTeamPage(context)),
      ],
    );
  }
}

class ChatScreen extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  TextEditingController msgCtrl = TextEditingController();
  List msgs = [
    {
      'text': 'السلام عليكم، الفيشة في الصالة مش بتشتغل. تقدر تيجي النهارده؟',
      'isMe': true,
    },
    {
      'text': 'وعليكم السلام، تمام. هعدي عليك بعد العصر وأعاين الأول.',
      'isMe': false,
    },
    {'text': 'تمام، والعنوان زي ما في الطلب.', 'isMe': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F9F9),
      body: SafeArea(
        child: Column(
          children: [
            OrderHeader(
              title: 'علي محمود',
              subtitle: 'طلب #101',
              onBack: () => Navigator.pop(context),
            ),
            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 16),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Color(0xFFEBF1F2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                'اتفقوا هنا على كل التفاصيل والميعاد. أرقام التليفون بتتحجب.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemCount: msgs.length,
                itemBuilder: (_, i) {
                  bool isMe = msgs[i]['isMe'] as bool;
                  return Align(
                    alignment: isMe
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: EdgeInsets.only(bottom: 12),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.78,
                      ),
                      decoration: BoxDecoration(
                        color: isMe ? Color(0xFF134E55) : Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(
                        msgs[i]['text'] as String,
                        style: TextStyle(
                          fontSize: 14,
                          color: isMe ? Colors.white : Color(0xFF0F172A),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(16, 10, 16, 16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: msgCtrl,
                      decoration: InputDecoration(
                        hintText: 'اكتب رسالة',
                        hintStyle: TextStyle(
                          color: Color(0xFF94A3B8),
                          fontSize: 14,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: Color(0xFFCBD5E1)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: Color(0xFFCBD5E1)),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        if (msgCtrl.text.trim().isEmpty) return;
                        setState(() {
                          msgs.add({'text': msgCtrl.text.trim(), 'isMe': true});
                          msgCtrl.clear();
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF134E55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        'إرسال',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void showSupportSheet(BuildContext context) {
  TextEditingController ctrl = TextEditingController();
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (ctx) => Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.of(ctx).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Color(0xFFE6F0F1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  Icons.support_agent,
                  color: Color(0xFF134E55),
                  size: 26,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(ctx),
                icon: Icon(Icons.close, color: Color(0xFF0F172A)),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            'تواصل مع الدعم',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
          SizedBox(height: 6),
          Text(
            'اشرحي المشكلة اللي حصلت في الطلب وهنتواصل مع الطرفين.',
            style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
          ),
          SizedBox(height: 14),
          TextField(
            controller: ctrl,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'اكتب رسالتك هنا',
              hintStyle: TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: Color(0xFF99C2C7)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: Color(0xFF99C2C7)),
              ),
            ),
          ),
          SizedBox(height: 16),
          primaryBtn('إرسال الرسالة', () => Navigator.pop(ctx)),
        ],
      ),
    ),
  );
}

class EmptyOrdersScreen extends StatefulWidget {
  @override
  _EmptyOrdersScreenState createState() => _EmptyOrdersScreenState();
}

class _EmptyOrdersScreenState extends State<EmptyOrdersScreen> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    List<String> tabs = ['جارية 0', 'منتهية 0', 'ملغية 0'];
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(16, 48, 16, 20),
            decoration: BoxDecoration(
              color: Color(0xFF134E55),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'طلباتي',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '0 طلب إجمالاً',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFFBAE0E6),
                            ),
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () => openTeamPage(context),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '+ طلب جديد',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 18),
                Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Color(0xFF0E3B40),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: List.generate(tabs.length, (i) {
                      bool active = selectedTab == i;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => selectedTab = i),
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: active ? Colors.white : Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            alignment: Alignment.center,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                tabs[i],
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: active
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color: active
                                      ? Color(0xFF134E55)
                                      : Color(0xFFCBD5E1),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Color(0xFFE6F0F1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.assignment_outlined,
                      size: 32,
                      color: Color(0xFF134E55),
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'مفيش طلبات هنا',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'لما تبعتي طلب هيظهر هنا.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
                  ),
                  SizedBox(height: 18),
                  SizedBox(
                    width: 180,
                    height: 46,
                    child: ElevatedButton(
                      onPressed: () => openTeamPage(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF134E55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        'اطلب خدمة',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: AppBottomNav(),
    );
  }
}
