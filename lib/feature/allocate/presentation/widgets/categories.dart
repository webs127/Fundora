import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';

class Categories extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Categories",
              style: TextStyle(
                fontSize: 13,
                height: 1.43,
                color: AppColors.black,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              "Tap % to edit",
              style: TextStyle(
                fontSize: 11,
                height: 1.33,
                color: AppColors.grey,
              ),
            ),
          ],
        ),
        Column(
          children: List.generate(
            5,
            (i) => CategoriesTile(),
          ),
        ),
      ],
    );
  }
}

class CategoriesTile extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      color: AppColors.white,
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.stroke),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              spacing: 12,
              children: [
                Container(
                  padding: EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: AppColors.greenFill,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SvgPicture.asset(ImageManager.circle),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Transportation",
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.43,
                        color: AppColors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "₦19,550",
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.33,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                color: AppColors.grey1,
                borderRadius: BorderRadius.circular(16),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              child: RichText(
                text: TextSpan(
                  text: "20",
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.43,
                    color: AppColors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  children: [
                    TextSpan(
                      text: " %",
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.33,
                        color: AppColors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
