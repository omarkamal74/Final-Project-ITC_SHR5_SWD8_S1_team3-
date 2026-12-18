import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/services/Authmanagement.dart';
import 'package:final_project/widgets/custom_textfield.dart';
import 'package:final_project/screens/client/register/client_register.dart';
import 'package:final_project/cubit/governorate_cubit.dart';
import 'package:final_project/cubit/governorate_state.dart';
import 'package:final_project/screens/client/home/home.dart';
import 'package:final_project/screens/auth/reset_password.dart';
import 'package:final_project/screens/technician/register/t04_pending_screen.dart';
import 'package:final_project/screens/technician/register/t05_rejected_screen.dart';
import 'package:final_project/screens/technician/register/technican_register.dart';
import 'package:final_project/screens/technician/requests/technican_requstes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Login extends StatelessWidget {
  final email_controller = TextEditingController();
  final pass_controller = TextEditingController();
  final Authmanagement authmanagement = Authmanagement();
  bool isTechnician = false;
  final formKey = GlobalKey<FormState>();
  Login({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GovernorateCubit, GovernorateState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Color(0xfff6f9f9),
          appBar: AppBar(
            backgroundColor: const Color(0xfff6f9f9),
            toolbarHeight: 50,
            scrolledUnderElevation: 0,
          ),
          body: Padding(
            padding: EdgeInsets.all(20),
            child: Form(
              key: formKey,
              child: ListView(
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
                        Icons.person_add_alt,
                        color: Colors.white,
                        size: 35,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "اهلا بيك تانى",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "سجل دخول لحسابك",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 20),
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
                          if (!isTechnician) SizedBox(height: 10),
                          Container(
                            height: 54,
                            child: ElevatedButton(
                              onPressed: () async {
                                try {
                                  final result = await authmanagement
                                      .loginwithgoogle();

                                  final user = result.user!;

                                  final isComplete = await authmanagement
                                      .isProfileComplete();

                                  if (!isComplete) {
                                    context
                                        .read<GovernorateCubit>()
                                        .setGoogleRegister(
                                          user.displayName ?? "",
                                          user.email ?? "",
                                          result
                                                  .additionalUserInfo
                                                  ?.isNewUser ??
                                              false,
                                        );

                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ClientRegister(),
                                      ),
                                    );

                                    return;
                                  }
                                  context
                                      .read<GovernorateCubit>()
                                      .getUserData();
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Home(),
                                    ),
                                    (route) => false,
                                  );
                                } catch (e) {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        content: Text(e.toString()),
                                      );
                                    },
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black,
                                elevation: 0,
                                overlayColor: Color.fromARGB(
                                  255,
                                  151,
                                  191,
                                  198,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    12,
                                  ),
                                ),
                                side: BorderSide(
                                  color: Color.fromARGB(255, 203, 219, 222),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "المتابعة بجوجل",
                                    style: TextStyle(fontSize: 18),
                                  ),
                                  SizedBox(width: 7),
                                  Image.asset(
                                    'assets/Google.png',
                                    width: 16,
                                    height: 16,
                                  ),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(
                                child: Divider(
                                  color: Color.fromARGB(255, 203, 219, 222),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12),
                                child: Text("أو"),
                              ),
                              Expanded(
                                child: Divider(
                                  color: Color.fromARGB(255, 203, 219, 222),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 20),

                          Text(
                            "البريد الالكترونى",
                            style: TextStyle(fontSize: 16),
                          ),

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

                          SizedBox(height: 15),

                          Text("كلمة السر", style: TextStyle(fontSize: 16)),

                          SizedBox(height: 5),

                          CustomTextfield(
                            controller: pass_controller,
                            color: Colors.white,
                            prefix_icon: IconButton(
                              onPressed: () {
                                context
                                    .read<GovernorateCubit>()
                                    .visible_password(!state.ispressed);
                              },
                              icon: Icon(
                                state.ispressed
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: Color(0xff607D8B),
                              ),
                            ),
                            obscureText: !state.ispressed,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "يرجى إدخال كلمة المرور";
                              }
                              return null;
                            },
                          ),

                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ResetPassword(),
                                ),
                              );
                            },
                            child: Text(
                              "نسيت كلمة المرور؟",
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xff195b66),
                              ),
                            ),
                          ),

                          SizedBox(height: 15),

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
                                authmanagement.login(
                                  email_controller.text,
                                  pass_controller.text,
                                  (isTech) async {
                                    isTechnician = isTech;
                                    if (isTechnician) {
                                      final uid = FirebaseAuth
                                          .instance
                                          .currentUser!
                                          .uid;
                                      final technicain_data =
                                          await FirebaseFirestore.instance
                                              .collection("technicians")
                                              .doc(uid)
                                              .get();
                                      final status = technicain_data
                                          .data()!['status'];
                                      if (status == 'accepted') {
                                        Navigator.pushAndRemoveUntil(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                TechnicanRequstes(),
                                          ),
                                          (route) => false,
                                        );
                                      } else if (status == 'rejected') {
                                        Navigator.pushAndRemoveUntil(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                TechRejectedScreen(),
                                          ),
                                          (route) => false,
                                        );
                                      } else {
                                        Navigator.pushAndRemoveUntil(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                TechPendingScreen(),
                                          ),
                                          (route) => false,
                                        );
                                      }
                                    } else {
                                      await context
                                          .read<GovernorateCubit>()
                                          .getUserData();
                                      await context
                                          .read<GovernorateCubit>()
                                          .getAcceptedTechnicians();
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Home(),
                                        ),
                                        (route) => false,
                                      );
                                    }
                                  },
                                  (e) {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AlertDialog(
                                          content: Text(e.toString()),
                                        );
                                      },
                                    );
                                  },
                                );
                              },
                              child: Text(
                                "تسجيل دخول",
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
                              Text(
                                "مفيش حساب؟",
                                style: TextStyle(fontSize: 16),
                              ),
                              TextButton(
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                onPressed: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ClientRegister(),
                                  ),
                                ),
                                child: Text(
                                  "حساب عميل جديد",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xff195b66),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 3),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            textDirection: TextDirection.rtl,
                            children: [
                              Text("انت فنى؟", style: TextStyle(fontSize: 16)),
                              TextButton(
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                onPressed: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => TechnicanRegister(),
                                  ),
                                ),
                                child: Text(
                                  "سجل حساب فنى",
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
      },
    );
  }
}
