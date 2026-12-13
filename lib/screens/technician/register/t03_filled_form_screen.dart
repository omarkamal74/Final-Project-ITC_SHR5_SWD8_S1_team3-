import 'package:flutter/material.dart';
import 'package:final_project/screens/technician/shared/tech_models.dart';
import 'package:final_project/screens/technician/register/t01_register_form_screen.dart';


class TechFilledFormScreen extends StatelessWidget {
  final TechRegisterData? data;

  TechFilledFormScreen({this.data});

  @override
  Widget build(BuildContext context) {
    return TechRegisterFormScreen(initialData: data);
  }
}
