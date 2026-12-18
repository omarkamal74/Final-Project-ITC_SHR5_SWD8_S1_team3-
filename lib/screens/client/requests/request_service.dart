import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/widgets/custom_dropdown.dart';
import 'package:final_project/widgets/custom_textfield.dart';
import 'package:final_project/cubit/governorate_cubit.dart';
import 'package:final_project/cubit/governorate_state.dart';
import 'package:final_project/services/firebasemanagement.dart';
import 'package:final_project/models/servicerequest_model.dart';
import 'package:final_project/models/technician_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:final_project/screens/client/requests/client_order_details.dart';

class RequestService extends StatelessWidget {
  final TechnicianModel technician;
  final problem_discription_controller = TextEditingController();
  final address_controller = TextEditingController();
  final formKey = GlobalKey<FormState>();
  DateTime visitDate = DateTime.now();
  TimeOfDay visitTime = TimeOfDay.now();
  RequestService({super.key, required this.technician});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GovernorateCubit, GovernorateState>(
      builder: (context, state) {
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
                  "طلب خدمة",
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
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: ListView(
                  children: [
                    Container(
                      padding: EdgeInsets.all(20),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: BoxBorder.all(color: Color(0xffd5e0e3)),
                        color: Colors.white,
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundColor: Color(0xffe6eef0),
                            child: Text(
                              technician.name.trim()[0].toUpperCase(),
                              style: TextStyle(
                                fontSize: 26,
                                color: Color(0xff607d8b),
                              ),
                            ),
                          ),
                          SizedBox(width: 15),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                technician.name,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                technician.specialization == 'خدمات اخرى'
                                    ? (technician.otherSpecialization ??
                                          'خدمات اخرى')
                                    : technician.specialization,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xff798382),
                                ),
                              ),
                            ],
                          ),
                          Expanded(child: SizedBox()),
                          Icon(Icons.star, size: 16, color: Color(0xffd9822b)),
                          Text(
                            "4.9",
                            style: TextStyle(color: Color(0xffd9822b)),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "ايه المشكلة؟",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 5),
                    CustomTextfield(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "يرجى وصف المشكلة";
                        }
                        return null;
                      },
                      controller: problem_discription_controller,
                      color: Colors.white,
                      maxlines: 4,
                      text: "اوصف المشكلة",
                    ),
                    SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: BoxBorder.all(color: Color(0xffd5e0e3)),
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "العنوان",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              "المحافظة",
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xff798586),
                              ),
                            ),
                            SizedBox(height: 5),
                            CustomDropdown(
                              hint: technician.governorate,
                              items: [technician.governorate],
                              selectedValue: technician.governorate,
                              enabled: false,
                              onChanged: (value) {},
                            ),
                            SizedBox(height: 15),
                            Text(
                              "المدينة",
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xff798586),
                              ),
                            ),
                            SizedBox(height: 5),
                            CustomDropdown(
                              hint: "اختر المدينة",
                              items: technician.cities,
                              selectedValue: state.city == "اختر المدينة"
                                  ? null
                                  : state.city,
                              enabled: technician.cities.isNotEmpty,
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
                            SizedBox(height: 15),
                            CustomTextfield(
                              controller: address_controller,
                              color: Color(0xfff2f6f7),
                              text: "الشارع ورقم العمارة",
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "يرجى كتابة العنوان ";
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "الموعد",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "يوم الزيارة",
                      style: TextStyle(fontSize: 16, color: Color(0xff798586)),
                    ),
                    SizedBox(height: 5),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Color(0xfff2f6f7),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Color(0xffD9E3E6)),
                      ),
                      child: Row(
                        textDirection: TextDirection.rtl,
                        children: [
                          IconButton(
                            onPressed: () async {
                              final Date = await showDatePicker(
                                context: context,
                                firstDate: visitDate,
                                lastDate: DateTime(9999, 12, 31),
                              );
                              if (Date != null) {
                                visitDate = Date;
                                context.read<GovernorateCubit>().selectDate(
                                  visitDate,
                                );
                              }
                            },
                            icon: Icon(
                              Icons.date_range,
                              color: Color(0xff427982),
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            state.visitDate != null
                                ? "${state.visitDate!.year}/${state.visitDate!.month}/${state.visitDate!.day}"
                                : "Day",
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "ساعة الزيارة",
                      style: TextStyle(fontSize: 16, color: Color(0xff798586)),
                    ),
                    SizedBox(height: 5),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Color(0xfff2f6f7),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Color(0xffD9E3E6)),
                      ),
                      child: Row(
                        textDirection: TextDirection.rtl,
                        children: [
                          IconButton(
                            onPressed: () async {
                              final Time = await showTimePicker(
                                context: context,
                                initialTime: visitTime,
                              );
                              if (Time != null) {
                                final error = context
                                    .read<GovernorateCubit>()
                                    .selectTime(Time);

                                if (error != null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        error,
                                        textAlign: TextAlign.center,
                                      ),
                                      backgroundColor: Colors.red,
                                      duration: Duration(seconds: 3),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                } else {
                                  visitTime = Time;
                                }
                              }
                            },
                            icon: Icon(
                              Icons.timelapse,
                              color: Color(0xff427982),
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            state.visitTime != null
                                ? "${state.visitTime!.hour}:${state.visitTime!.minute.toString().padLeft(2, '0')}"
                                : "Time",
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: Text(
                        "مواعيد الزيارة من 9 صباحًا إلى 10 مساءً، "
                        "ويجب الحجز قبل الموعد بساعتين على الأقل.",
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xff798586),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    Center(
                      child: Text(
                        technician.hourlyPrice != null
                            ? "السعر ${technician.hourlyPrice} ج/ساعة بدون مواد"
                            : "السعر بالاتفاق مع الفني",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xff798586),
                        ),
                      ),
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
                        onPressed: () async {
                          if (!formKey.currentState!.validate()) {
                            return;
                          }
                          if (state.visitDate == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "من فضلك اختار يوم الزيارة",
                                  textAlign: TextAlign.center,
                                ),
                                backgroundColor: Colors.red,
                                duration: Duration(seconds: 3),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                            return;
                          }

                          if (state.visitTime == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "من فضلك اختار ساعة الزيارة",
                                  textAlign: TextAlign.center,
                                ),
                                backgroundColor: Colors.red,
                                duration: Duration(seconds: 3),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                            return;
                          }
                          ServiceRequestModel servicerequestmodel =
                              new ServiceRequestModel(
                                id: '',
                                technician_id: technician.id,
                                problemDescription:
                                    problem_discription_controller.text,
                                governorate: state.governorate,
                                city: state.city,
                                address: address_controller.text,
                                visitDate: state.visitDate!,
                                visitTime: state.visitTime!,
                                status: 'pending',
                                createdAt: Timestamp.now(),
                                requestNumber: 0,
                              );

                          final firebasemanagement = Firebasemanagement();
                          final requestId = await firebasemanagement
                              .add_service_request(servicerequestmodel);

                          if (!context.mounted) return;
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ClientOrderDetails(requestId: requestId),
                            ),
                            (route) => route.isFirst,
                          );
                        },
                        child: Text(
                          "أرسال الطلب",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
