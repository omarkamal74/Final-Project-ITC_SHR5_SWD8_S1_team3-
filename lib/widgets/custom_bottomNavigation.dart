import 'package:final_project/screens/client/account/client_account.dart';
import 'package:final_project/screens/client/messages/client_messeges.dart';
import 'package:final_project/screens/client/requests/client_requstes.dart';
import 'package:final_project/screens/client/home/home.dart';
import 'package:flutter/material.dart';

class CustomBottomnavigation extends StatelessWidget {
  final int current_index;

  final bool alwaysNavigate;

  const CustomBottomnavigation({
    super.key,
    required this.current_index,
    this.alwaysNavigate = false,
  });

  void _go(BuildContext context, Widget page) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => page),
      (route) => false,
    );
  }

  Widget _active(IconData icon) => Container(
    padding: EdgeInsets.symmetric(horizontal: 18, vertical: 6),
    decoration: BoxDecoration(
      color: Color(0xffe6eef0),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Icon(icon),
  );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          currentIndex: current_index,
          selectedItemColor: Color(0xff195b66),
          unselectedItemColor: Color(0xff5b6b72),
          iconSize: 28,
          selectedFontSize: 14,
          unselectedFontSize: 14,
          onTap: (index) {
            if (index == current_index && !alwaysNavigate) return;
            if (index == 0) {
              _go(context, Home());
            } else if (index == 1) {
              _go(context, ClientRequstes());
            } else if (index == 2) {
              _go(context, ClientMesseges());
            } else if (index == 3) {
              _go(context, ClientAccount());
            }
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: _active(Icons.home_outlined),
              label: "الرئيسية",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.assignment_outlined),
              activeIcon: _active(Icons.assignment_outlined),
              label: 'طلباتى',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.message_outlined),
              activeIcon: _active(Icons.message_outlined),
              label: 'رسايلى',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outlined),
              activeIcon: _active(Icons.person_outlined),
              label: 'حسابى',
            ),
          ],
        ),
      ),
    );
  }
}
