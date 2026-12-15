import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fundora/core/managers/color_manager.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final String? icon;
  final VoidCallback? onPressed;
  final Color? fillColor;
  final Color? color;
  final Color? borderColor;
  final double? paddingHorizontal;

  const CustomButton({
    super.key,
    required this.text,
    this.icon,
    this.onPressed,
    this.fillColor,
    this.color, this.paddingHorizontal, this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: paddingHorizontal ?? 24),
      child: MaterialButton(
        elevation: 0,
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: borderColor == null ? BorderSide.none : BorderSide(color: borderColor!),
        ),
        padding: EdgeInsets.symmetric(vertical: 16),
        color: fillColor ?? AppColors.primary,
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            icon == null ? SizedBox() : SvgPicture.asset(icon!, color: color ?? AppColors.white),
            Text(
              text,
              style: TextStyle(
                color: color ?? AppColors.white,
                fontWeight: FontWeight.w500,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
