import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';

class TipWidget extends StatelessWidget {
  final String? text;
  final String? icon;
  const TipWidget({super.key, this.text, this.icon});

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      color: AppColors.yellowFill,
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide(color: AppColors.yellowStroke),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(icon ?? ImageManager.tip),
            Flexible(
              child: Text(
                text ?? "Tip: Start with the 50/30/20 rule — 50% needs, 30% wants, 20% savings. You can always customize.",
                style: TextStyle(
                  fontSize: 11,
                  height: 1.63,
                  color: AppColors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
