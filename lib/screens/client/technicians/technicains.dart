import 'package:final_project/widgets/custom_textfield.dart';
import 'package:final_project/widgets/tab_item.dart';
import 'package:final_project/cubit/governorate_cubit.dart';
import 'package:final_project/cubit/governorate_state.dart';
import 'package:final_project/screens/client/requests/request_service.dart';
import 'package:final_project/screens/client/technicians/technicain_profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Technicains extends StatelessWidget{
  final String specialization;
  final search_controller = TextEditingController();
  Technicains({super.key,this.specialization = "كل الخدمات"});
  final List<String> specializations = [
  "خدمات اخرى",
  "تنظيف",
  "أجهزة منزلية",
  "نقاشة ودهانات",
  "نجارة",
  "كهرباء",
  "سباكة",
  "تكييف وتبريد",
  "كل الخدمات",
];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GovernorateCubit,GovernorateState>(builder: (context, state) {
      final technicians = context.read<GovernorateCubit>().getFilteredTechnicians();
      return  Scaffold(
      backgroundColor: Color(0xfff6f9f9),
      appBar: AppBar( 
        backgroundColor: Color(0xfff6f9f9), 
        toolbarHeight: 55,
        scrolledUnderElevation: 0, 
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
              Text(state.selectedSpecialization.isNotEmpty ? 
              state.selectedSpecialization : specialization,
              style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
              Text("اختار الفني اللي يناسبك وابعت طلبك",
                style: TextStyle(fontSize: 14,
                  color: Colors.grey,
                ),),
                ]),
          )
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Container(
            height: 1,
            color: Color(0xffd5dfe1),
          ),
        ),
        ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: ListView(
          children: [
            CustomTextfield(text: "ابحث عن فنى بالأسم",controller: search_controller, 
            color: Color(0xfff6f9f9),onChanged: (value) {
              context.read<GovernorateCubit>().searchTechnicians(value);
            },),
            SizedBox(height: 10,),
            DefaultTabController(length: 9,initialIndex: specializations.indexOf(
              state.selectedSpecialization.isNotEmpty
              ? state.selectedSpecialization : specialization,),
            child: TabBar(
              onTap: (value) {
                context.read<GovernorateCubit>().selectSpecialization(specializations[value]);
              },
              isScrollable: true,
              labelPadding: EdgeInsets.symmetric(horizontal: 5),
              indicatorColor: Colors.transparent,
              dividerColor: Colors.transparent,
              labelColor: Color(0xff195b66),
              tabs: [
                TabItem(text: "خدمات اخرى",index: 0),
                TabItem(text: "تنظيف",index: 1),
                TabItem(text: "أجهزة منزلية",index: 2),
                TabItem(text: "نقاشة ودهانات",index: 3),
                TabItem(text: "نجارة",index: 4),
                TabItem(text: "كهرباء",index: 5),
                TabItem(text: "سباكة",index: 6),
                TabItem(text: "تكييف وتبريد",index: 7),
                TabItem(text: "كل الخدمات",index: 8),
       
              ],
            ),
            ),
            SizedBox(height: 15,),
            Container(
              width:double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 30,vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Color(0xffe6eef0),
              ),
              child: Row(
                textDirection: TextDirection.rtl,
                children: [
                  GestureDetector(
                    onTap: () {
                      context.read<GovernorateCubit>().changeLocationFilter(true);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 30,vertical: 10),
                      decoration: BoxDecoration(
                        color: state.isNearby? Colors.white : Color(0xffe6eef0),
                        borderRadius: BorderRadius.circular(12)
                      ),
                      child: Text("فى منطقتى",style: TextStyle(fontWeight: state.isNearby? FontWeight.w600 : FontWeight.normal,
                        color: state.isNearby? Color(0xff195b66) : Colors.black),))),
                  Expanded(child: SizedBox()),
                  GestureDetector(
                    onTap: () {
                      context.read<GovernorateCubit>().changeLocationFilter(false);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 40,vertical: 10),
                      decoration: BoxDecoration(
                        color: !state.isNearby? Colors.white : Color(0xffe6eef0),
                        borderRadius: BorderRadius.circular(12)
                      ),                    
                      child: Text("كل الفنيين",style: TextStyle(fontWeight: !state.isNearby? FontWeight.w600 : FontWeight.normal,
                        color: !state.isNearby? Color(0xff195b66) : Colors.black),))),
                ],
              ),
            ),
            SizedBox(height: 10,),
            DefaultTabController(length: 3, initialIndex: 
            state.selectedSortType == 'lowestPrice' ? 0
            : state.selectedSortType == 'highestRated' ? 1 : 2,
            child: TabBar(
              onTap: (value) {
                final sortType = value == 0 ? 'lowestPrice' : value == 1
                ? 'highestRated' : 'all';
                context.read<GovernorateCubit>().changeSortType(sortType);
              },
              labelPadding: EdgeInsets.symmetric(horizontal: 5),
              indicatorColor: Colors.transparent,
              dividerColor: Colors.transparent,
              labelColor: Color(0xff195b66),
              tabs: [
                TabItem(text: "الأقل سعرا",index: 0),
                TabItem(text: "الأعلى تقييما",index: 1),
                TabItem(text: "الكل",index: 2),
            
              ]
            ),
            ),
            SizedBox(height: 15,),
            ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
              final technician = technicians[index];
              return GestureDetector(
                onTap: () => Navigator.push(context, 
                MaterialPageRoute(builder: (context) => TechnicainProfile(technician: technician),)),
                child: Container(
                  padding: EdgeInsets.all(20),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: BoxBorder.all(color: Color(0xffd5e0e3)),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      Row(
                        textDirection: TextDirection.rtl,
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundColor: Color(0xffe6eef0),
                            child: Text(technician.name.trim()[0].toUpperCase(),style: 
                            TextStyle(fontSize: 26,color: Color(0xff607d8b),),)
                          ),
                          SizedBox(width: 15,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(technician.name,style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),),
                              SizedBox(height: 5,),
                              Text(technician.specialization == 'خدمات اخرى' 
                              ? (technician.otherSpecialization ?? 'خدمات اخرى') 
                              : technician.specialization,style: TextStyle(fontSize: 14,color: Color(0xff798382)),),
                              SizedBox(height: 7,),
                              Directionality(
                                textDirection: TextDirection.rtl,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.star,
                                      size: 16,
                                      color: Color(0xffd9822b),
                                    ),
                                    Text(
                                      technician.ratingCount != null && technician.ratingCount! > 0
                                          ? '${technician.averageRating.toStringAsFixed(1)} (${technician.ratingCount!.toInt()})'
                                          : 'جديد',
                                      style: TextStyle(color: Color(0xffd9822b)),
                                    ),
                                    Text(technician.hourlyPrice == null ? " . بالأتفاق" 
                                    : ' . ${technician.hourlyPrice?.toStringAsFixed(0)} ج/ساعة',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(fontSize: 12),),
                        
                                  ],
                                )),
                                
                            ],
                          )
                        ],
                      ),
                      SizedBox(height: 15,),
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
                            Navigator.push(context, 
                            MaterialPageRoute(builder: (context) => 
                            RequestService(technician: technician,),));
                          }, 
                          child: Text("أطلب الأن",style: TextStyle(fontSize: 18,
                            fontWeight: FontWeight.bold,color: Colors.white,
                            ),
                          ),
                        )
                      ),
                      
                    ],
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) => SizedBox(height: 15,), 
            itemCount: technicians.length)
        
            
          ],
        ),
      ),

    );
  




  });
      }
  }
  

