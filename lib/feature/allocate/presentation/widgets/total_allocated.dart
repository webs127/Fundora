import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/feature/categories/presentation/provider/category_provider.dart';
import 'package:provider/provider.dart';

class TotalAllocated extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.greenFill,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Total Allocated",
            style: TextStyle(
              fontSize: 13,
              height: 1.43,
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            spacing: 8,
            children: [
              Text(
                "${context.watch<CategoryProvider>().formatPercent(context.watch<CategoryProvider>().totalAllocated)}%",
                style: TextStyle(
                  fontSize: 13,
                  height: 1.43,
                  color: AppColors.yellowStroke,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "₦${context.watch<CategoryProvider>().allocatedAmount}",
                style: TextStyle(
                  fontSize: 13,
                  height: 1.43,
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
