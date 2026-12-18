import 'package:final_project/services/Authmanagement.dart';
import 'package:final_project/widgets/custom_select_photo.dart';
import 'package:final_project/widgets/custom_textfield.dart';
import 'package:final_project/widgets/custom_dropdown.dart';
import 'package:final_project/cubit/governorate_cubit.dart';
import 'package:final_project/cubit/governorate_state.dart';
import 'package:final_project/screens/client/home/home.dart';
import 'package:final_project/screens/auth/login.dart';
import 'package:final_project/screens/technician/register/technican_register.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:final_project/screens/client/requests/order_details_flow.dart';

class ClientRegister extends StatelessWidget {
  final name_controller = TextEditingController();
  final phone_controller = TextEditingController();
  final email_controller = TextEditingController();
  final pass_controller = TextEditingController();
  final confirm_pass_controller = TextEditingController();
  final Authmanagement authmanagement = Authmanagement();
  final formKey = GlobalKey<FormState>();
  bool showTermsError = false;
  ClientRegister({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GovernorateCubit, GovernorateState>(
      builder: (context, state) {
        if (state.isGoogleRegister) {
          name_controller.text = state.googleName;
          email_controller.text = state.googleEmail;
        }
        return Scaffold(
          backgroundColor: Color(0xfff6f9f9),
          appBar: AppBar(
            backgroundColor: Color(0xfff6f9f9),
            toolbarHeight: 55,
            scrolledUnderElevation: 0,
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(1),
              child: Container(height: 1, color: Color(0xffd5dfe1)),
            ),
            actions: [
              Padding(
                padding: EdgeInsets.only(right: 20),
                child: Text(
                  "انشاء حساب عميل",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          body: Padding(
            padding: EdgeInsets.all(20),
            child: Form(
              key: formKey,
              child: ListView(
                children: [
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
                          if (!state.isGoogleRegister) ...[
                            SizedBox(height: 10),
                            Container(
                              height: 54,
                              child: ElevatedButton(
                                onPressed: () async {
                                  final result = await authmanagement
                                      .loginwithgoogle();
                                  final user = result.user;

                                  if (user != null) {
                                    final isComplete = await authmanagement
                                        .isProfileComplete();

                                    if (isComplete) {
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Home(),
                                        ),
                                        (route) => false,
                                      );
                                      return;
                                    }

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

                                    name_controller.text =
                                        user.displayName ?? "";
                                    email_controller.text = user.email ?? "";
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
                          ],
                          SizedBox(height: 10),

                          Center(child: CustomSelectPhoto()),
                          SizedBox(height: 20),
                          CustomTextfield(
                            controller: name_controller,
                            text: "الاسم بالكامل",
                            suffix_icon: Icons.person_outline,
                            color: Color(0xffF6F9F9),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return "من فضلك أدخل الاسم بالكامل";
                              }

                              String name = value.trim();

                              if (name.length > 50) {
                                return "يجب ألا يزيد الاسم عن 50 حرفًا";
                              }

                              if (!RegExp(r"^[a-zA-Z\u0621-\u064A ]+$")
                                  .hasMatch(name)) {
                                return "يرجى استخدام الحروف فقط";
                              }

                              List<String> names = name.split(RegExp(r'\s+'));

                              if (names.length != 2) {
                                return "يرجى إدخال الاسم الأول واسم العائلة";
                              }

                              if (names.any((part) => part.length < 2)) {
                                return "يجب ألا يقل كل جزء من الاسم عن حرفين";
                              }

                              return null;
                            },
                          ),

                          SizedBox(height: 15),

                          CustomTextfield(
                            controller: phone_controller,
                            text: "رقم الموبايل",
                            suffix_icon: Icons.phone_outlined,
                            color: Color(0xffF6F9F9),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return "من فضلك أدخل رقم الموبايل";
                              }

                              String phone = value.trim();

                              if (!RegExp(r'^01[0125][0-9]{8}$')
                                  .hasMatch(phone)) {
                                return "أدخل رقم موبايل مصري صحيح مكوّن من 11 رقم";
                              }

                              return null;
                            },
                          ),

                          SizedBox(height: 20),

                          Text("المحافظة", style: TextStyle(fontSize: 16)),

                          SizedBox(height: 5),

                          CustomDropdown(
                            hint: "اختر المحافظة",
                            items: state.governorates,
                            selectedValue: state.governorate == "اختر المحافظة"
                                ? null
                                : state.governorate,
                            onChanged: (value) {
                              if (value != null) {
                                context
                                    .read<GovernorateCubit>()
                                    .selectGovernorate(value);
                              }
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "يرجى اختيار المحافظة";
                              }

                              return null;
                            },
                          ),

                          SizedBox(height: 15),

                          Text("المدينة", style: TextStyle(fontSize: 16)),

                          SizedBox(height: 5),

                          CustomDropdown(
                            hint: "اختر المدينة",
                            items: state.cities,
                            selectedValue: state.city == "اختر المدينة"
                                ? null
                                : state.city,
                            enabled: state.cities.isNotEmpty,
                            onChanged: (value) {
                              if (value != null) {
                                context.read<GovernorateCubit>().selectCity(
                                  value,
                                );
                              }
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "يرجى اختيار المدينة";
                              }

                              return null;
                            },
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
                            readOnly: state.isGoogleRegister,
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

                          if (!state.isGoogleRegister) ...[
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

                                if (value.length < 8) {
                                  return "يجب ألا تقل كلمة المرور عن 8 أحرف";
                                }

                                if (!RegExp(r'^(?=.*[A-Za-z])(?=.*\d)')
                                    .hasMatch(value)) {
                                  return "يجب أن تحتوي كلمة المرور على حروف وأرقام";
                                }

                                return null;
                              },
                            ),

                            SizedBox(height: 15),

                            Text(
                              "تأكيد كلمة المرور",
                              style: TextStyle(fontSize: 16),
                            ),

                            SizedBox(height: 5),

                            CustomTextfield(
                              controller: confirm_pass_controller,
                              color: Colors.white,
                              prefix_icon: IconButton(
                                onPressed: () {
                                  context
                                      .read<GovernorateCubit>()
                                      .visible_password1(!state.ispressed1);
                                },
                                icon: Icon(
                                  state.ispressed1
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  color: Color(0xff607D8B),
                                ),
                              ),
                              obscureText: !state.ispressed1,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "يرجى تأكيد كلمة المرور";
                                }

                                if (value != pass_controller.text) {
                                  return "كلمتا المرور غير متطابقتين";
                                }

                                return null;
                              },
                            ),
                          ],
                          SizedBox(height: 10),
                          Row(
                            textDirection: TextDirection.rtl,
                            children: [
                              Checkbox(
                                value: state.isTermsAccepted,
                                activeColor: Color(0xff195b66),
                                side: BorderSide(
                                  color: Color(0xff195b66),
                                  width: 1.5,
                                ),
                                onChanged: (value) {
                                  context
                                      .read<GovernorateCubit>()
                                      .toggleTermsAccepted(value!);
                                },
                                visualDensity: VisualDensity(
                                  horizontal: -4,
                                  vertical: -4,
                                ),
                              ),
                              Text("موافق على"),
                              SizedBox(width: 3),
                              Text(
                                "الشروط والاحكام",
                                style: TextStyle(color: Color(0xff195b66)),
                              ),
                            ],
                          ),
                          if (state.showTermsError && !state.isTermsAccepted)
                            Padding(
                              padding: EdgeInsets.only(right: 12),
                              child: Text(
                                'يجب الموافقة على الشروط والأحكام',
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          SizedBox(height: 10),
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
                              onPressed: () async {
                                if (!formKey.currentState!.validate()) {
                                  return;
                                }
                                if (state.isGoogleRegister &&
                                    !state.isNewGoogleUser) {
                                  Fluttertoast.showToast(
                                    msg:
                                        "عندك حساب بالفعل، من فضلك سجّل الدخول",
                                  );
                                  return;
                                }

                                try {
                                  if (!state.isTermsAccepted) {
                                    context
                                        .read<GovernorateCubit>()
                                        .validateTerms();
                                    return;
                                  }
                                  if (!state.isGoogleRegister) {
                                    await authmanagement.creat_account(
                                      name_controller.text,
                                      phone_controller.text,
                                      state.governorate,
                                      state.city,
                                      state.profileImage,
                                      email_controller.text,
                                      pass_controller.text,
                                    );
                                  } else {
                                    await authmanagement.completeGoogleRegister(
                                      name_controller.text,
                                      phone_controller.text,
                                      state.governorate,
                                      state.city,
                                      state.profileImage,
                                      email_controller.text,
                                    );
                                  }
                                  context
                                      .read<GovernorateCubit>()
                                      .getUserData();
                                  context
                                      .read<GovernorateCubit>()
                                      .getAcceptedTechnicians();
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Home(),
                                    ),
                                    (route) => false,
                                  );
                                } catch (e) {
                                  Fluttertoast.showToast(
                                    msg: "حصل خطأ أثناء إنشاء الحساب",
                                  );
                                }
                              },
                              child: Text(
                                "انشاء الحساب",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),

                          if (!state.isGoogleRegister) ...[
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              textDirection: TextDirection.rtl,
                              children: [
                                Text(
                                  "عندك حساب بالفعل؟",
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
                                      builder: (context) => Login(),
                                    ),
                                  ),
                                  child: Text(
                                    "سجل دخول عميل",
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
                                Text(
                                  "انت فنى؟",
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
