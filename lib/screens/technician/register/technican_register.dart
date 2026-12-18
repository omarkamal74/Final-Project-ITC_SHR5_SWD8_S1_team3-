import 'package:final_project/services/Authmanagement.dart';
import 'package:final_project/widgets/custom_dropdown.dart';
import 'package:final_project/widgets/custom_select_photo.dart';
import 'package:final_project/widgets/custom_textfield.dart';
import 'package:final_project/widgets/specializationItem.dart';
import 'package:final_project/cubit/governorate_cubit.dart';
import 'package:final_project/cubit/governorate_state.dart';
import 'package:final_project/screens/auth/login.dart';
import 'package:final_project/screens/technician/register/t04_pending_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicanRegister extends StatelessWidget {
  final name_controller = TextEditingController();
  final phone_controller = TextEditingController();
  final email_controller = TextEditingController();
  final pass_controller = TextEditingController();
  final confirm_pass_controller = TextEditingController();
  final otherSpecializationController = TextEditingController();
  final hourlyPriceController = TextEditingController();
  final year_experience_Controller = TextEditingController();
  final work_discription_Controller = TextEditingController();
  final Authmanagement authmanagement = Authmanagement();
  final formKey = GlobalKey<FormState>();

  TechnicanRegister({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GovernorateCubit, GovernorateState>(
      builder: (context, state) {
        paymentItem(
          BuildContext context,
          GovernorateState state,
          String title,
        ) {
          final isSelected = state.selectedPaymentType == title;

          return GestureDetector(
            onTap: () {
              context.read<GovernorateCubit>().selectPaymentType(title);
            },
            child: Container(
              height: 49,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? Colors.white : Color(0xffe6eef0),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isSelected ? Color(0xff17616B) : Color(0xffE5ECEE),
                ),
              ),
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  color: isSelected ? Color(0xff17616B) : Colors.blueGrey,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        }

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
                  "انشاء حساب فنى",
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
              child: ListView(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Color(0xffE5ECEE)),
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
                        children: [
                          CustomSelectPhoto(),
                          SizedBox(height: 20),
                          Row(
                            textDirection: TextDirection.rtl,
                            children: [
                              Icon(
                                Icons.person_outline,
                                size: 20,
                                color: Color(0xff195b66),
                              ),
                              SizedBox(width: 3),
                              Text(
                                "بياناتك",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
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
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 30),

                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Color(0xffE5ECEE)),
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
                          Row(
                            textDirection: TextDirection.rtl,
                            children: [
                              Icon(
                                Icons.email_outlined,
                                size: 18,
                                color: Color(0xff195b66),
                              ),
                              SizedBox(width: 5),
                              Text(
                                "بيانات الدخول",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 20),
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

                          CustomTextfield(
                            text: "كلمة المرور",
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

                          CustomTextfield(
                            text: "تأكيد كلمة المرور",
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
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "نوع الشغل",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 12),
                      Row(
                        children: [
                          Specializationitem(
                            name: "نجارة",
                            icon: Icons.handyman_outlined,
                          ),
                          SizedBox(width: 10),
                          Specializationitem(name: "كهرباء", icon: Icons.bolt),
                          SizedBox(width: 10),
                          Specializationitem(
                            name: "سباكة",
                            icon: Icons.water_drop_outlined,
                          ),
                          SizedBox(width: 10),
                          Specializationitem(
                            name: "تكييف وتبريد",
                            icon: Icons.ac_unit_outlined,
                          ),
                        ],
                      ),

                      SizedBox(height: 10),
                      Row(
                        children: [
                          Specializationitem(
                            name: "خدمات اخرى",
                            icon: Icons.build_outlined,
                          ),
                          SizedBox(width: 10),
                          Specializationitem(
                            name: "تنظيف",
                            icon: Icons.auto_awesome_outlined,
                          ),
                          SizedBox(width: 10),
                          Specializationitem(
                            name: "أجهزة منزلية",
                            icon: Icons.kitchen_outlined,
                          ),
                          SizedBox(width: 10),
                          Specializationitem(
                            name: "نقاشة ودهانات",
                            icon: Icons.format_paint_outlined,
                          ),
                        ],
                      ),

                      SizedBox(height: 15),
                    ],
                  ),

                  if (state.selectedSpecialization == "خدمات اخرى")
                    CustomTextfield(
                      text: "اكتب نوع الشغل",
                      controller: otherSpecializationController,
                      color: Colors.white,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "يرجى إدخال نوع الشغل";
                        }
                        return null;
                      },
                    ),

                  SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Color(0xffE5ECEE)),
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
                          Text(
                            'السعر',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 15),
                          Container(
                            height: 60,
                            decoration: BoxDecoration(
                              color: Color(0xffe6eef0),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(5),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: paymentItem(
                                      context,
                                      state,
                                      'بالاتفاق',
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: paymentItem(
                                      context,
                                      state,
                                      'بالساعة',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (state.selectedPaymentType == 'بالساعة') ...[
                            SizedBox(height: 14),
                            CustomTextfield(
                              text: "سعر الساعة بالجنيه",
                              controller: hourlyPriceController,
                              color: Colors.white,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "يرجى إدخال السعر ";
                                }
                                return null;
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Color(0xffE5ECEE)),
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
                        children: [
                          Row(
                            textDirection: TextDirection.rtl,
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 18,
                                color: Color(0xff195b66),
                              ),
                              SizedBox(width: 5),
                              Text(
                                "خبرتك ومناطقك",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          CustomTextfield(
                            text: "سنين الخبرة",
                            controller: year_experience_Controller,
                            color: Color(0xffF6F9F9),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "يرجى إدخال عدد سنين الخبرة";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 15),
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
                          Column(
                            children: state.cities.map((city) {
                              return CheckboxListTile(
                                activeColor: Color(0xff195b66),
                                side: BorderSide(
                                  color: Color(0xff195b66),
                                  width: 1.5,
                                ),
                                title: Text(city),
                                value: state.selectedCities.contains(city),
                                onChanged: (value) {
                                  context
                                      .read<GovernorateCubit>()
                                      .toggleTechnicianCity(city);
                                },
                              );
                            }).toList(),
                          ),
                          SizedBox(height: 15),
                          CustomTextfield(
                            text: "اكتب نبذة قصيرة عن شغلك",
                            controller: work_discription_Controller,
                            color: Color(0xffF6F9F9),
                            maxlines: 4,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "يرجى كتابة نبذة عنك";
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Column(
                    children: [
                      CustomSelectPhoto(type: 'front'),

                      SizedBox(height: 20),

                      CustomSelectPhoto(type: 'back'),
                    ],
                  ),

                  SizedBox(height: 10),

                  Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      Checkbox(
                        value: state.isTermsAccepted,
                        activeColor: Color(0xff195b66),
                        side: BorderSide(color: Color(0xff195b66), width: 1.5),
                        onChanged: (value) {
                          context.read<GovernorateCubit>().toggleTermsAccepted(
                            value!,
                          );
                        },
                        visualDensity: VisualDensity(
                          horizontal: -4,
                          vertical: -4,
                        ),
                      ),
                      Text("موافق على"),
                      SizedBox(width: 3),
                      Text(
                        "الشروط والأحكام",
                        style: TextStyle(color: Color(0xff195b66)),
                      ),
                    ],
                  ),

                  if (state.showTermsError && !state.isTermsAccepted)
                    Padding(
                      padding: EdgeInsets.only(right: 12),
                      child: Text(
                        'يجب الموافقة على الشروط والأحكام',
                        style: TextStyle(color: Colors.red, fontSize: 12),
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

                        if (state.frontIdImage == null ||
                            state.backIdImage == null) {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                content: Text(
                                  "يرجى اختيار صورتي البطاقة الأمامية والخلفية",
                                ),
                              );
                            },
                          );
                          return;
                        }

                        try {
                          await authmanagement.creat_technician_account(
                            name_controller.text,
                            phone_controller.text,
                            email_controller.text,
                            pass_controller.text,
                            state.profileImage,
                            state.frontIdImage!,
                            state.backIdImage!,
                            state.selectedSpecialization,
                            otherSpecializationController.text,
                            state.selectedPaymentType,
                            hourlyPriceController.text.isEmpty
                                ? null
                                : double.parse(hourlyPriceController.text),
                            int.parse(year_experience_Controller.text),
                            state.governorate,
                            state.selectedCities,
                            work_discription_Controller.text,
                          );

                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TechPendingScreen(),
                            ),
                            (route) => false,
                          );
                        } catch (e) {
                          return showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(content: Text(e.toString()));
                            },
                          );
                        }
                      },
                      child: Text(
                        "إنشاء الحساب",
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
                      Text("عندك حساب بالفعل؟", style: TextStyle(fontSize: 16)),
                      TextButton(
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Login()),
                          );
                        },
                        child: Text(
                          "سجل دخول فنى",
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
        );
      },
    );
  }
}
