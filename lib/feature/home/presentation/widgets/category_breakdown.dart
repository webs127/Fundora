import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/feature/categories/presentation/provider/category_provider.dart';
import 'package:fundora/feature/widgets/custom_tile.dart';
import 'package:provider/provider.dart';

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
        Consumer<CategoryProvider>(
          builder: (context, state, _) {
            final total = double.tryParse(state.amount ?? '') ?? 0;
            return Column(
              children: List.generate(
                state.categoriesLength,
                (i) {
                  final equivalent = (state.categories[i].percentage / 100) * total;
                  return CustomTileWidget(
                    title: state.categories[i].name,
                    icon: state.categories[i].icon,
                    subTitle: "₦${state.formatAmount(equivalent)}",
                    amount: "${state.categories[i].percentage.round()}%",
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}
