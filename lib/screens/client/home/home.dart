import 'package:final_project/widgets/custom_bottomNavigation.dart';
import 'package:final_project/widgets/custom_service_item.dart';
import 'package:final_project/cubit/governorate_cubit.dart';
import 'package:final_project/cubit/governorate_state.dart';
import 'package:final_project/screens/client/technicians/technicain_profile.dart';
import 'package:final_project/screens/client/technicians/technicains.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:final_project/screens/common/notification_screen.dart';

class Home extends StatelessWidget {
  Home({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GovernorateCubit, GovernorateState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Color(0xfff6f9f9),
          appBar: AppBar(
            backgroundColor: Color(0xff195b66),
            toolbarHeight: 90,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(45)),
            ),
            leadingWidth: 280,
            leading: Padding(
              padding: EdgeInsets.only(left: 15, top: 7),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: Color(0xff427982),
                    child: IconButton(
                      onPressed: () async {
                        NotificationSettings settings = await FirebaseMessaging
                            .instance
                            .requestPermission();
                        if (settings.authorizationStatus ==
                            AuthorizationStatus.authorized) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => NotificationScreen(),
                            ),
                          );
                        } else if (settings.authorizationStatus ==
                            AuthorizationStatus.denied) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'فعّل الإشعارات من إعدادات التطبيق لتصلك التنبيهات',
                                textAlign: TextAlign.right,
                              ),
                              backgroundColor: Color(0xff195b66),
                              duration: Duration(seconds: 3),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        }
                      },
                      icon: Icon(Icons.notifications, color: Colors.white),
                    ),
                  ),
                  SizedBox(width: 10),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Color(0xff427982),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 16,
                            color: Colors.white,
                          ),
                          SizedBox(width: 3),
                          Text(
                            "${state.userGovernorate}, ${state.userCity}",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              Padding(
                padding: EdgeInsets.only(right: 15),
                child: Column(
                  textDirection: TextDirection.rtl,
                  children: [
                    Text(
                      "اهلا بيك من تانى",
                      style: TextStyle(color: Color(0xffc8d8da), fontSize: 20),
                    ),
                    Text(
                      state.userName,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(55),
              child: Padding(
                padding: EdgeInsets.only(right: 20, left: 20, bottom: 20),
                child: TextField(
                  onChanged: (value) {
                    context.read<GovernorateCubit>().searchHome(value);
                  },
                  textDirection: TextDirection.rtl,
                  decoration: InputDecoration(
                    hintText: 'ابحث عن خدمة او فنى',
                    hintTextDirection: TextDirection.rtl,
                    prefixIcon: Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 15,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),
          ),

          body: Padding(
            padding: EdgeInsets.only(left: 20, right: 20),
            child: ListView(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    SizedBox(height: 15),
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      children: [
                        CustomServiceItem(
                          icon: Icons.hardware_outlined,
                          service: "نجارة",
                        ),
                        CustomServiceItem(
                          icon: Icons.electric_bolt_outlined,
                          service: "كهرباء",
                        ),
                        CustomServiceItem(
                          icon: Icons.water_drop_outlined,
                          service: "سباكة",
                        ),
                        CustomServiceItem(
                          icon: Icons.ac_unit_outlined,
                          service: "تكييف\nوتبريد",
                        ),
                        CustomServiceItem(
                          icon: Icons.build_outlined,
                          service: "خدمات\nاخرى",
                        ),
                        CustomServiceItem(
                          icon: Icons.cleaning_services_outlined,
                          service: "تنظيف",
                        ),
                        CustomServiceItem(
                          icon: Icons.local_laundry_service_outlined,
                          service: "أجهزة\nمنزلية",
                        ),
                        CustomServiceItem(
                          icon: Icons.format_paint_outlined,
                          service: "نقاشة\nودهانات",
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Row(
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
                            MaterialPageRoute(
                              builder: (context) => Technicains(),
                            ),
                          ),
                          child: Text(
                            "كل الفنيين",
                            style: TextStyle(color: Color(0xff195b66)),
                          ),
                        ),
                        Expanded(child: SizedBox()),
                        Text("الأعلى تقييما", style: TextStyle(fontSize: 16)),
                      ],
                    ),
                    SizedBox(height: 10),
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: SizedBox(
                        height: 190,
                        child: state.filteredTechnicians.isEmpty
                            ? Center(
                                child: Column(
                                  children: [
                                    SizedBox(height: 55),
                                    CircleAvatar(
                                      radius: 35,
                                      backgroundColor: Color(0xffe6eef0),
                                      child: Icon(
                                        Icons.sentiment_neutral_outlined,
                                        size: 35,
                                        color: Color(0xff427982),
                                      ),
                                    ),
                                    Text(
                                      "لا يوجد فنيين",
                                      style: TextStyle(fontSize: 18),
                                    ),
                                  ],
                                ),
                              )
                            : ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  final technician =
                                      state.filteredTechnicians[index];
                                  return GestureDetector(
                                    onTap: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => TechnicainProfile(
                                          technician: technician,
                                        ),
                                      ),
                                    ),
                                    child: Container(
                                      width: 150,
                                      padding: EdgeInsets.only(
                                        top: 20,
                                        right: 10,
                                        left: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: Colors.white,
                                      ),
                                      child: Column(
                                        children: [
                                          CircleAvatar(
                                            radius: 25,
                                            backgroundColor: Color(0xffe6eef0),
                                            child: Text(
                                              technician.name
                                                  .trim()[0]
                                                  .toUpperCase(),
                                              style: TextStyle(
                                                fontSize: 26,
                                                color: Color(0xff607d8b),
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 10),
                                          Text(
                                            technician.name,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          SizedBox(height: 3),
                                          Text(
                                            technician.specialization ==
                                                    'خدمات اخرى'
                                                ? (technician
                                                          .otherSpecialization ??
                                                      'خدمات اخرى')
                                                : technician.specialization,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              color: Color(0xff798382),
                                            ),
                                          ),
                                          SizedBox(height: 7),
                                          Directionality(
                                            textDirection: TextDirection.rtl,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.star,
                                                  size: 16,
                                                  color: Color(0xffd9822b),
                                                ),
                                                Text(
                                                  (technician.ratingCount ?? 0) > 0
                                                      ? technician.averageRating.toStringAsFixed(1)
                                                      : "جديد",
                                                  style: TextStyle(
                                                    color: Color(0xffd9822b),
                                                  ),
                                                ),
                                                Text(
                                                  technician.hourlyPrice == null
                                                      ? " . بالأتفاق"
                                                      : ' . ${technician.hourlyPrice?.toStringAsFixed(0)} ج',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                                separatorBuilder: (context, index) =>
                                    SizedBox(width: 15),
                                itemCount: state.filteredTechnicians.length,
                              ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          bottomNavigationBar: CustomBottomnavigation(current_index: 0),
        );
      },
    );
  }
}
