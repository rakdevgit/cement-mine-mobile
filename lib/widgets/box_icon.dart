import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:resize/resize.dart';

class BoxIconWidget extends StatelessWidget {
  const BoxIconWidget({super.key, required this.color, this.iconPath});

  final Color color;
  final String? iconPath;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 55.w,
          height: 55.h,
          decoration: ShapeDecoration(
            color: color,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        SvgPicture.asset(iconPath!, width: 30.w, height: 36.h),
      ],
    );
  }
}
