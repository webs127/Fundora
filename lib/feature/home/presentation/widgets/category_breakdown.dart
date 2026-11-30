import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/feature/widgets/custom_tile.dart';

class CategoryBreakdown extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Text(
          "Category Breakdown",
          style: TextStyle(
            fontSize: 13,
            height: 1.43,
            color: AppColors.black,
            fontWeight: FontWeight.w700,
          ),
        ),
        Column(children: List.generate(1, (i) => CustomTileWidget())),
      ],
    );
  }
}
