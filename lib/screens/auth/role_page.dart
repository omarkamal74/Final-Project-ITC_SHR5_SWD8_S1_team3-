import 'package:final_project/screens/client/register/client_register.dart';
import 'package:final_project/screens/auth/login.dart';
import 'package:final_project/screens/technician/register/technican_register.dart';
import 'package:flutter/material.dart';

class RolePage extends StatelessWidget {
  const RolePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff6f9f9),
      appBar: AppBar(backgroundColor: Color(0xfff6f9f9)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'هتستخدم إصلاحك إزاي؟',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 5),
              Text(
                'اختار نوع حسابك عشان نجهزلك التجربة المناسبة',
                style: TextStyle(fontSize: 16, color: Color(0xFF6B7280)),
              ),

              const SizedBox(height: 32),
              _buildRoleCard(
                'أنا عميل',
                'اطلب خدمات لصيانة بيتك وتابع الطلب',
                Icons.home_rounded,
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ClientRegister()),
                  );
                },
              ),
              const SizedBox(height: 16),
              _buildRoleCard(
                'أنا فني',
                'قدّم شغلك واستقبل طلبات في منطقتك',
                Icons.work_outline_rounded,
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => TechnicanRegister()),
                  );
                },
              ),
              const SizedBox(height: 80),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                textDirection: TextDirection.rtl,
                children: [
                  Text("عندك حساب بالفعل؟", style: TextStyle(fontSize: 16)),
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    ),
                    child: Text(
                      "سجل دخول",
                      style: TextStyle(fontSize: 16, color: Color(0xff195b66)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard(
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xfff6f9f9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: const Color(0xFF0A5C66), size: 28),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
