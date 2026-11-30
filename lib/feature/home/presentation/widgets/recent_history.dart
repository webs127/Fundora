import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/feature/widgets/custom_tile.dart';

class RecentHistory extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Recent History",
              style: TextStyle(
                fontSize: 13,
                height: 1.43,
                color: AppColors.black,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              "See All",
              style: TextStyle(
                fontSize: 13,
                height: 1.43,
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        Column(children: List.generate(1, (i) => CustomTileWidget(
          ontap: () {
            
          },
          amount: "₦77,000",
          amountColor: AppColors.black,
        ))),
      ],
    );
  }
}
