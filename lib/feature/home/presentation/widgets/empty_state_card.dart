import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fundora/app/route/route_constants.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';
import 'package:fundora/feature/widgets/custom_button.dart';
import 'package:go_router/go_router.dart';

class EmptyStateCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      color: AppColors.white,
      shape: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.stroke),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          spacing: 16,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: AppColors.greenFill,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    spacing: 11,
                    children: [
                      Container(
                        padding: EdgeInsets.all(21),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: SvgPicture.asset(ImageManager.wallet),
                      ),
                      Text(
                        "Give every Naira\na purpose.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "You haven't made any allocations yet. Start by setting up your categories and allocating your first income.",
                textAlign: TextAlign.center,

                style: TextStyle(color: AppColors.grey, fontSize: 13),
              ),
            ),
            Column(
              spacing: 12,
              children: [
                CustomButton(
                  text: "Allocate My Income",
                  icon: ImageManager.allocate,
                  onPressed: () {
                    context.go(RouteConstants.allocate);
                  },
                ),
                CustomButton(
                  text: "Set Up Categories First",
                  icon: ImageManager.categories,
                  fillColor: AppColors.greenFill,
                  color: AppColors.primary,
                  onPressed: () {
                    context.go(RouteConstants.categories);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
