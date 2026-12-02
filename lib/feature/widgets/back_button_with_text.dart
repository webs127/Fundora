import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';
import 'package:go_router/go_router.dart';

class BackButtonWithText extends StatelessWidget {
  final VoidCallback? onTap;
  final String? text;
  const BackButtonWithText({super.key, this.onTap, this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      children: [
        InkWell(
          onTap: onTap ?? () {
            context.pop();
          },
          radius: 12,
          child: Container(
            padding: EdgeInsets.all(7),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: AppColors.stroke,
            ),
            child: SvgPicture.asset(ImageManager.back),
          ),
        ),
        Text(
          text ?? "Add Category",
          style: TextStyle(
            fontSize: 20,
            height: 1.4,
            color: AppColors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
