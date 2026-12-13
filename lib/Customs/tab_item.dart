import 'package:flutter/material.dart';

class TabItem extends StatelessWidget {
  final String text;

  const TabItem({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Tab(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: Colors.white,
          border: BoxBorder.all(
            color: Color(0xffd5e0e3)
          )
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}