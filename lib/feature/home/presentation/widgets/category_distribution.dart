import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';

class CategoryDistribution extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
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
              spacing: 12,
              children: [
                //Flow chart section
                SizedBox(
                  width: 140,
                  height: 140,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      PieChart(
                        PieChartData(
                          centerSpaceRadius: 35,
                          sections: [
                            PieChartSectionData(
                              value: 25,
                              color: AppColors.primary,
                              showTitle: false,
                            ),
                            PieChartSectionData(
                              value: 20,
                              color: Colors.teal,
                              showTitle: false,
                            ),
                            PieChartSectionData(
                              value: 20,
                              color: Colors.red,
                              showTitle: false,
                            ),
                            PieChartSectionData(
                              value: 15,
                              color: Colors.blue,
                              showTitle: false,
                            ),
                            PieChartSectionData(
                              value: 10,
                              color: Colors.black,
                              showTitle: false,
                            ),
                            PieChartSectionData(
                              value: 10,
                              color: Colors.pink,
                              showTitle: false,
                            ),
                          ],
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "₦65,450",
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
                //Flow chart data section
                Expanded(
                  flex: 2,
                  child: Column(
                    spacing: 12,
                    children: List.generate(
                      6,
                      (i) => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            spacing: 8,
                            children: [
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  color: AppColors.primary,
                                ),
                                child: SizedBox(height: 10, width: 10),
                              ),
                              Text(
                                "Transportation",
                                style: TextStyle(
                                  fontSize: 11,
                                  height: 1.63,
                                  color: AppColors.black,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            "25%",
                            style: TextStyle(
                              fontSize: 11,
                              height: 1.63,
                              color: AppColors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "₦11,550",
                            style: TextStyle(
                              fontSize: 11,
                              height: 1.63,
                              color: AppColors.grey,
                            ),
                          ),
                        ],
                      ),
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
