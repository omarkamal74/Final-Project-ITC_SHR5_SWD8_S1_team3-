import 'package:flutter/material.dart';

class CustomDropdown extends StatelessWidget {
  final String hint;
  final List<String> items;
  final String? selectedValue;
  final ValueChanged<String?> onChanged;
  final bool enabled;
  final String? Function(String?)? validator;

  const CustomDropdown({
    super.key,
    required this.hint,
    required this.items,
    required this.selectedValue,
    required this.onChanged,
    this.enabled = true,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: DropdownButtonFormField<String>(
        validator: validator,
        initialValue: selectedValue,
        isExpanded: true,
        alignment: AlignmentDirectional.centerEnd,
        dropdownColor: Color(0xffF6F9F9),
        decoration: InputDecoration(
          errorStyle: TextStyle(fontSize: 14,),
          filled: true,
          fillColor: Color(0xffF6F9F9),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: Color(0xffD9E3E6),
              width: 1.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: Color(0xff80A5AB),
              width: 1.5,
            ),
          ),
        ),
        hint: Align(
          alignment: Alignment.centerRight,
          child: Text(
            hint,
            style: TextStyle(
              fontSize: 16,
              color: Color(0xff8A9298),
            ),
          ),
        ),
        items: items.map((item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(item),
            ),
          );
        }).toList(),
        onChanged: enabled ? onChanged : null,
      ),
    );
  }
}
