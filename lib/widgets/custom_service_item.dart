import 'package:final_project/cubit/governorate_cubit.dart';
import 'package:final_project/cubit/governorate_state.dart';
import 'package:final_project/screens/client/technicians/technicains.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomServiceItem extends StatelessWidget {
  final String service;
  final IconData icon;
  CustomServiceItem({super.key, required this.service, required this.icon});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GovernorateCubit, GovernorateState>(
      builder: (context, state) {
        final searchText = state.homeSearchQuery;
        final showService =
            searchText.isEmpty ||
            service.replaceAll('\n', ' ').toLowerCase().contains(searchText);
        return showService
            ? GestureDetector(
                onTap: () {
                  context.read<GovernorateCubit>().selectSpecialization(
                    service.replaceAll('\n', ' '),
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Technicains(
                        specialization: service.replaceAll('\n', ' '),
                      ),
                    ),
                  );
                },
                child: Stack(
                  alignment: AlignmentGeometry.center,
                  children: [
                    Container(
                      width: (MediaQuery.of(context).size.width - 70) / 4,
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xffe6eef0)),
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.white,
                      ),
                      height: 110,
                    ),
                    Positioned(
                      top: 60,
                      child: Text(service, textAlign: TextAlign.center),
                    ),
                    Positioned(
                      top: 10,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Color(0xffe6eef0),
                        ),
                        width: 46,
                        height: 46,
                      ),
                    ),
                    Positioned(
                      top: 23,
                      child: Icon(icon, size: 20, color: Color(0xff195b66)),
                    ),
                  ],
                ),
              )
            : SizedBox.shrink();
      },
    );
  }
}
