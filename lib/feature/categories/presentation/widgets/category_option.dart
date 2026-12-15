import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fundora/core/managers/color_manager.dart';

class CategoryOptionWidget extends StatelessWidget {
  final String icon;
  final String text;
  final String amount;
  final double percentage;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  const CategoryOptionWidget({
    super.key,
    required this.icon,
    required this.text,
    required this.amount,
    required this.percentage,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      color: AppColors.white,
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide(color: AppColors.stroke),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              spacing: 12,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.greenFill,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  child: SvgPicture.asset(icon, width: 20),
                ),
                Column(
                  spacing: 3,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      text,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.43,
                        color: AppColors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "₦$amount",
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.43,
                        color: AppColors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              spacing: 3,
              children: [
                Text(
                  "${percentage.round()}%",
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.43,
                    color: AppColors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                IconButton(
                  onPressed: onEdit,
                  icon: Icon(Icons.edit, color: AppColors.grey),
                ),
                IconButton(
                  onPressed: onDelete,
                  icon: Icon(Icons.delete_outline, color: AppColors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
