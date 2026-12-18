import 'package:flutter/material.dart';
import 'package:final_project/theme/app_colors.dart';
import 'package:final_project/screens/technician/shared/tech_widgets.dart';

class TechTermsScreen extends StatelessWidget {
  Widget termCard(String title, String body) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: TechCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
            SizedBox(height: 8),
            Text(
              body,
              style: TextStyle(color: AppColors.textSoft, height: 1.6),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('الشروط والأحكام'),
        backgroundColor: AppColors.bg,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  termCard(
                    '1. مقدمة',
                    'إصلاحك تطبيق بيربط بين العملاء وفنيين الصيانة المنزلية، وباستخدامك له بتوافق على الشروط دي.',
                  ),
                  termCard(
                    '2. الحساب والبيانات',
                    'لازم تكون البيانات اللي بتسجلها صحيحة، وإنت مسؤول عن الحفاظ على سرية بيانات دخولك.',
                  ),
                  termCard(
                    '3. مسؤوليات الفني',
                    'الالتزام بالمواعيد والأسعار المعلنة، وتقديم الخدمة بجودة مناسبة، وعدم مشاركة بيانات العملاء، وعدم التواصل خارج التطبيق.',
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            TechButton(
              text: 'موافق',
              onPressed: () {
                Navigator.pop(context, true);
              },
            ),
          ],
        ),
      ),
    );
  }
}
