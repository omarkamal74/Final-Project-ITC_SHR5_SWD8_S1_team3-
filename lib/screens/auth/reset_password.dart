import 'package:final_project/services/Authmanagement.dart';
import 'package:final_project/widgets/custom_textfield.dart';
import 'package:final_project/screens/auth/login.dart';
import 'package:flutter/material.dart';

class ResetPassword extends StatelessWidget {
  final email_controller = TextEditingController();
  final Authmanagement authmanagement = Authmanagement();
  final formKey = GlobalKey<FormState>();

  ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff6f9f9),
      appBar: AppBar(
        backgroundColor: Color(0xfff6f9f9),
        toolbarHeight: 55,
        scrolledUnderElevation: 0,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Text(
              "اعادة تعيين كلمة المرور",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Container(height: 1, color: Color(0xffd5dfe1)),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              Center(
                child: Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Color(0xff195b66),
                  ),
                  child: Icon(
                    Icons.email_outlined,
                    color: Colors.white,
                    size: 35,
                  ),
                ),
              ),
              SizedBox(height: 15),
              Text(
                "هنبعتلك رسالة لأعادة تعينها",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 40),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      spreadRadius: 1,
                      offset: Offset(0, 3),
                    ),
                  ],
                  color: Colors.white,
                ),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SizedBox(height: 10),
                      Text("البريد الالكترونى", style: TextStyle(fontSize: 16)),

                      SizedBox(height: 5),

                      CustomTextfield(
                        text: "you@example.com",
                        controller: email_controller,
                        color: Colors.white,
                        prefix_icon: Icon(
                          Icons.email,
                          color: Color(0xff607D8B),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "يرجى إدخال البريد الإلكتروني";
                          }

                          if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                              .hasMatch(value.trim())) {
                            return "يرجى إدخال بريد إلكتروني صحيح";
                          }

                          return null;
                        },
                      ),

                      SizedBox(height: 20),

                      Container(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xff195b66),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            if (!formKey.currentState!.validate()) {
                              return;
                            }
                            authmanagement.Reset_Password(
                              email_controller.text,
                            );
                          },
                          child: Text(
                            "ابعت لينك اعادة التعيين",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        textDirection: TextDirection.rtl,
                        children: [
                          Icon(
                            Icons.arrow_back,
                            size: 20,
                            color: Color(0xff195b66),
                          ),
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
                              "الرجوع لتسجيل الدخول",
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xff195b66),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
