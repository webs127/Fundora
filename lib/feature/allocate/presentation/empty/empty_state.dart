import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fundora/app/route/route_constants.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';
import 'package:fundora/feature/widgets/custom_button.dart';
import 'package:go_router/go_router.dart';

class EmptyState extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.greenFill,
            radius: 44,
            child: SvgPicture.asset(ImageManager.income),
          ),
          SizedBox(height: 16),
          Text(
            "No categories configured",
            style: TextStyle(
              fontSize: 15,
              height: 1.4,
              color: AppColors.black,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 4),
          Text(
            "You need to create categories first. Go to My Categories to set up where your income will go.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, height: 1.43, color: AppColors.grey),
          ),
          SizedBox(height: 28),
          CustomButton(
            text: "Go to Categories",
            onPressed: () {
              context.go(RouteConstants.categories);
            },
          ),
        ],
      ),
    );
  }
}
