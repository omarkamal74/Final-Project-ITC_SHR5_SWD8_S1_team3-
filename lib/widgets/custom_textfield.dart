import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  final String? text;
  final IconData? suffix_icon;
  final Color color;
  final Widget? prefix_icon;
  final bool obscureText;
  final TextEditingController controller;
  final bool readOnly;
  final int maxlines;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;

  const CustomTextfield({
    super.key,
    required this.controller,
    this.text,
    this.suffix_icon,
    required this.color,
    this.prefix_icon,
    this.obscureText = false,
    this.readOnly = false,
    this.maxlines = 1,
    this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: TextFormField(
        validator: validator,
        controller: controller,
        onChanged: onChanged,
        readOnly: readOnly,
        maxLines: maxlines,
        obscureText: obscureText,
        textAlign: TextAlign.right,
        textDirection: TextDirection.rtl,
        decoration: InputDecoration(
          errorStyle: TextStyle(fontSize: 14),
          prefixIcon: prefix_icon,
          suffixIcon: suffix_icon != null
              ? Icon(suffix_icon, color: Color(0xff607D8B))
              : null,
          hintText: text,
          hintStyle: TextStyle(fontSize: 16, color: Color(0xff8A9298)),
          filled: true,
          fillColor: color,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Color(0xffD9E3E6), width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: Color.fromARGB(255, 128, 165, 171),
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}
