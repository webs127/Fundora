import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/feature/categories/presentation/provider/category_provider.dart';
import 'package:provider/provider.dart';

class AllocationProgress extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Card.filled(
      color: AppColors.white,
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.stroke),
      ),
      child: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Column(
          spacing: 12,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Allocation Progess",
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.43,
                    color: AppColors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "${context.watch<CategoryProvider>().formatPercent(context.watch<CategoryProvider>().totalAllocated)}%",
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.43,
                    color: context.watch<CategoryProvider>().isFullyAllocated ? AppColors.primary : AppColors.yellowStroke,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            LinearProgressIndicator(
              value: context.watch<CategoryProvider>().totalAllocated / 100,
              color: context.watch<CategoryProvider>().isFullyAllocated ? AppColors.primary : AppColors.yellowStroke,
              backgroundColor: AppColors.stroke,
              borderRadius: BorderRadius.circular(50),
              minHeight: 8,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  spacing: 2,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Allocated",
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.33,
                        color: AppColors.grey,
                      ),
                    ),
                    Text(
                      "₦${context.watch<CategoryProvider>().allocatedAmount}",
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.43,
                        color: AppColors.lightGreen,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Column(
                  spacing: 2,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Unallocated",
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.33,
                        color: AppColors.grey,
                      ),
                    ),
                    Text(
                      "₦${context.watch<CategoryProvider>().unAllocatedAmount}",
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.43,
                        color: AppColors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
