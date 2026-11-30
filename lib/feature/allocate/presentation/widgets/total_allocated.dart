import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';

class TotalAllocated extends StatelessWidget {
  const new({
    super.key,
  });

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
                "85%",
                style: TextStyle(
                  fontSize: 13,
                  height: 1.43,
                  color: AppColors.yellowStroke,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "₦65,450",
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
