import 'dart:io';
import 'package:flutter/material.dart';
import 'package:final_project/theme/app_colors.dart';

void techSnack(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(text)),
  );
}

void comingSoon(BuildContext context) {
  techSnack(context, 'oo');
}

class TechField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final bool isPassword;
  final TextInputType keyboard;
  final int maxLines;

  TechField({
    required this.label,
    required this.hint,
    required this.controller,
    this.isPassword = false,
    this.keyboard = TextInputType.text,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: isPassword,
          keyboardType: keyboard,
          maxLines: isPassword ? 1 : maxLines,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: AppColors.inputBg,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}

enum TechButtonStyle { primary, outline, danger }

class TechButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final TechButtonStyle style;

  TechButton({
    required this.text,
    required this.onPressed,
    this.style = TechButtonStyle.primary,
  });

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    );

    if (style == TechButtonStyle.primary) {
      return SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: shape,
          ),
          child: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
        ),
      );
    }

    final Color textColor = style == TechButtonStyle.danger
        ? AppColors.danger
        : AppColors.text;

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: textColor,
          backgroundColor: Colors.white,
          side: BorderSide(color: AppColors.border),
          shape: shape,
        ),
        child: Text(
          text,
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class TechCard extends StatelessWidget {
  final Widget child;
  final Color? borderColor;
  final Color? fillColor;

  TechCard({
    required this.child,
    this.borderColor,
    this.fillColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: fillColor ?? AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: borderColor ?? Colors.transparent,
        ),
      ),
      child: child,
    );
  }
}

class TechPhotoTile extends StatelessWidget {
  final String label;
  final String subtitle;
  final String? imagePath;
  final VoidCallback onTap;
  final bool isCircle;

  TechPhotoTile({
    required this.label,
    required this.subtitle,
    required this.onTap,
    this.imagePath,
    this.isCircle = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool picked = imagePath != null;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        height: isCircle ? 96 : 110,
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(
            isCircle ? 48 : 16,
          ),
          border: Border.all(
            color: picked
                ? AppColors.success
                : AppColors.border,
            width: picked ? 1.5 : 1,
          ),
        ),
        child: picked
            ? Stack(
                fit: StackFit.expand,
                children: [
                  Image.file(
                    File(imagePath!),
                    fit: BoxFit.cover,
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: double.infinity,
                      color: Colors.black38,
                      padding: EdgeInsets.symmetric(vertical: 4),
                      child: Text(
                        'مرفوعة',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.camera_alt_outlined,
                    color: AppColors.primary,
                  ),
                  SizedBox(height: 6),
                  Text(
                    label,
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: AppColors.textSoft,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class TechStatusView extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String message;
  final Widget? extra;
  final List<Widget> buttons;

  TechStatusView({
    required this.icon,
    required this.color,
    required this.title,
    required this.message,
    required this.buttons,
    this.extra,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        children: [
          SizedBox(height: 40),
          CircleAvatar(
            radius: 40,
            backgroundColor: color.withValues(alpha: 0.12),
            child: Icon(
              icon,
              color: color,
              size: 40,
            ),
          ),
          SizedBox(height: 24),
          Text(
            title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textSoft,
              height: 1.6,
            ),
          ),
          if (extra != null) ...[
            SizedBox(height: 16),
            extra!,
          ],
          Spacer(),
          for (final button in buttons) ...[
            button,
            SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class TechBottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;

  const TechBottomNav({
    super.key,
    required this.index,
    required this.onTap,
  });

  Widget _active(IconData icon) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: Color(0xffe6eef0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Icon(icon),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          currentIndex: index,
          selectedItemColor: Color(0xff195b66),
          unselectedItemColor: Color(0xff5b6b72),
          iconSize: 28,
          selectedFontSize: 14,
          unselectedFontSize: 14,
          onTap: onTap,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.assignment_outlined),
              activeIcon: _active(Icons.assignment_outlined),
              label: 'طلباتي',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.message_outlined),
              activeIcon: _active(Icons.message_outlined),
              label: 'رسائلي',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outlined),
              activeIcon: _active(Icons.person_outlined),
              label: 'حسابي',
            ),
          ],
        ),
      ),
    );
  }
}
