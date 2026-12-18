import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:final_project/cubit/governorate_cubit.dart';
import 'package:final_project/cubit/governorate_state.dart';

class CustomSelectPhoto extends StatelessWidget {
  final String type;

  const CustomSelectPhoto({super.key, this.type = 'profile'});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GovernorateCubit, GovernorateState>(
      builder: (context, state) {
        final isProfile = type == 'profile';
        final isFront = type == 'front';

        final imagePath = isProfile
            ? state.profileImage
            : isFront
            ? state.frontIdImage
            : state.backIdImage;

        return GestureDetector(
          onTap: () async {
            final image = await ImagePicker().pickImage(
              source: ImageSource.gallery,
            );

            if (image != null) {
              final cubit = context.read<GovernorateCubit>();

              if (isProfile) {
                cubit.selectProfileImage(image.path);
              } else if (isFront) {
                cubit.selectFrontIdImage(image.path);
              } else {
                cubit.selectBackIdImage(image.path);
              }
            }
          },
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: isProfile ? 100 : 280,
                    height: isProfile ? 100 : 177,
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xff195b66)),
                      shape: isProfile ? BoxShape.circle : BoxShape.rectangle,
                      borderRadius: isProfile
                          ? null
                          : BorderRadius.circular(12),
                      color: Colors.white,
                    ),
                    child: imagePath != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(
                              isProfile ? 50 : 12,
                            ),
                            child: Image.file(
                              File(imagePath),
                              fit: BoxFit.cover,
                            ),
                          )
                        : Center(
                            child: isProfile
                                ? Icon(
                                    Icons.person_outline,
                                    size: 45,
                                    color: Color(0xff195b66),
                                  )
                                : Text(
                                    isFront
                                        ? 'الوجه الأمامي للبطاقة'
                                        : 'الوجه الخلفي للبطاقة',
                                    style: TextStyle(
                                      color: Color(0xff195b66),
                                      fontSize: 16,
                                    ),
                                  ),
                          ),
                  ),

                  Positioned(
                    bottom: -5,
                    left: -5,
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Color(0xff195b66),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                      child: Icon(
                        Icons.camera_alt_outlined,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
