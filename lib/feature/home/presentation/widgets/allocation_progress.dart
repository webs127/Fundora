import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';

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
                  "85%",
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.43,
                    color: AppColors.yellowStroke,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            LinearProgressIndicator(
              value: .7,
              color: AppColors.yellowStroke,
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
                      "₦65,450",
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
                      "₦11,550",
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
