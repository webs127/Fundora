import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';

class CustomTileWidget extends StatelessWidget {
  final String? icon;
  final String? title;
  final String? subTitle;
  final String? amount;
  final Color? amountColor;
  final VoidCallback? ontap;
  const CustomTileWidget({
    super.key,
    this.icon,
    this.title,
    this.subTitle,
    this.amount,
    this.ontap,
    this.amountColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      color: AppColors.white,
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.stroke),
      ),
      child: InkWell(
        onTap: ontap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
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
                    child: SvgPicture.asset(icon ?? ImageManager.home),
                  ),
                  Column(
                    spacing: 4,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title ?? "Transportation",
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.43,
                          color: AppColors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        subTitle ?? "₦11,550",
                        style: TextStyle(fontSize: 11, color: AppColors.grey),
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                spacing: ontap == null ? 0 : 12,
                children: [
                  Text(
                    amount ?? "25%",
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.43,
                      color: amountColor ?? AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ontap == null
                      ? SizedBox()
                      : SvgPicture.asset(ImageManager.arrow),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
