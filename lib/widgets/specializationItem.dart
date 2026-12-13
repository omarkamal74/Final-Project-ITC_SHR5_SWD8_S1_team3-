import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:final_project/cubit/governorate_cubit.dart';
import 'package:final_project/cubit/governorate_state.dart';

class Specializationitem extends StatelessWidget {
  final String name;
  final IconData? icon;

  const Specializationitem({
    super.key,
    required this.name,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GovernorateCubit, GovernorateState>(
      builder: (context, state) {
        final isSelected =
            state.selectedSpecialization.contains(name);

        return Expanded(
          child: GestureDetector(
            onTap: () {
              context.read<GovernorateCubit>()
                  .selectSpecialization(name);
            },
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: isSelected ? Color(0xffe5eced) : Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: isSelected ? Color(0xff17616B) : Color(0xffE5ECEE),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    color: isSelected? Color(0xff17616B) : Color(0xff66818A),
                    size: 24,
                  ),
                  SizedBox(height: 5),
                  Text(
                    name,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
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