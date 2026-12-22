import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';
import 'package:fundora/feature/categories/presentation/provider/category_provider.dart';
import 'package:provider/provider.dart';

class TotalAllocationWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    bool isFullyAllocated =
        context.watch<CategoryProvider>().totalAllocated == 100.0;
    return Card.outlined(
      color: isFullyAllocated ? AppColors.greenFill : AppColors.yellowFill,
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide(color: AppColors.stroke),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Total allocation",
                  style: TextStyle(
                    fontSize: 12,
                    color:AppColors.grey,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                Text(
                  "${context.watch<CategoryProvider>().formatPercent(context.watch<CategoryProvider>().totalAllocated)}%",
                  style: TextStyle(
                    fontSize: 20,
                    color: isFullyAllocated
                        ? AppColors.primary
                        : AppColors.yellowStroke,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                color: isFullyAllocated
                    ? AppColors.primary
                    : AppColors.yellowStroke,
                borderRadius: BorderRadius.circular(24),
              ),
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                spacing: 6,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(ImageManager.check),
                  Text(
                    isFullyAllocated
                        ? "Fully Allocated"
                        : "Not Fully Allocated",
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.43,
                      color: AppColors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
