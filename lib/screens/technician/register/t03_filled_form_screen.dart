import 'package:flutter/material.dart';
import '../shared/tech_models.dart';
import 't01_register_form_screen.dart';


class TechFilledFormScreen extends StatelessWidget {
  final TechRegisterData? data;

  TechFilledFormScreen({this.data});

  @override
  Widget build(BuildContext context) {
    return TechRegisterFormScreen(initialData: data);
  }
}
