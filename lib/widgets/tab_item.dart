import 'package:flutter/material.dart';

class TabItem extends StatelessWidget {
  final String text;
  final int index;

  const TabItem({
    super.key,
    required this.text,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final controller = DefaultTabController.of(context);

    return AnimatedBuilder(
      animation: controller.animation!,
      builder: (context, child) {
        final isSelected = controller.index == index;

        return Tab(
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8
            ),
            decoration: BoxDecoration(
              color: isSelected ? Color(0xffe6eef0)
                  : Colors.white,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: Color(0xffd5e0e3),
              ),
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
      },
    );
  }
}
