import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/feature/categories/presentation/provider/category_provider.dart';
import 'package:provider/provider.dart';

class CategoryDistribution extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    bool value = context.watch<CategoryProvider>().amount == null;
    return Card.outlined(
      color: AppColors.white,
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.stroke),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Category Distribution",
              style: TextStyle(
                fontSize: 13,
                height: 1.43,
                color: AppColors.black,
                fontWeight: FontWeight.w700,
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                SizedBox(
                  width: 140,
                  height: 140,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      PieChart(
                        PieChartData(
                          centerSpaceRadius: 35,
                          sections: List.generate(
                            context.read<CategoryProvider>().categoriesLength,
                            (i) => PieChartSectionData(
                              value: context
                                  .read<CategoryProvider>()
                                  .categories[i]
                                  .percentage,
                              color: context
                                  .read<CategoryProvider>()
                                  .categories[i]
                                  .color,
                              showTitle: false,
                            ),
                          ),
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "₦${context.watch<CategoryProvider>().allocatedAmount}",
                            style: TextStyle(
                              fontSize: 13,
                              height: 1.43,
                              color: AppColors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Allocated",
                            style: TextStyle(
                              fontSize: 10,
                              height: 1.5,
                              color: AppColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Column(
                    //spacing: 12,
                    children: List.generate(
                      context.read<CategoryProvider>().categoriesLength,
                      (i) {
                        var amountCalculated = value
                            ? 0
                            : context
                                      .read<CategoryProvider>()
                                      .categories[i]
                                      .percentage /
                                  100 *
                                  double.parse(
                                    context.watch<CategoryProvider>().amount!,
                                  );
                        return Row(
                          spacing: 6,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                spacing: 8,
                                children: [
                                  DecoratedBox(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(24),
                                      color: context
                                          .read<CategoryProvider>()
                                          .categories[i]
                                          .color,
                                    ),
                                    child: SizedBox(height: 10, width: 10),
                                  ),
                                  Flexible(
                                    child: Text(
                                      context
                                          .read<CategoryProvider>()
                                          .categories[i]
                                          .name,
                                      style: TextStyle(
                                        fontSize: 11,
                                        height: 1.63,
                                        color: AppColors.black,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              "${context.read<CategoryProvider>().categories[i].percentage.round()}%",
                              style: TextStyle(
                                fontSize: 11,
                                height: 1.63,
                                color: AppColors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "₦${amountCalculated.round()}",
                              style: TextStyle(
                                fontSize: 11,
                                height: 1.63,
                                color: AppColors.grey,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
