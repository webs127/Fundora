import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';

class AppHeader extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(
          ImageManager.logo,
          width: 105,
          height: 32,
          fit: BoxFit.contain,
        ),
        Row(
          children: [
            IconButton(
              color: AppColors.black,
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(AppColors.greenFill),
              ),
              onPressed: () {},
              icon: Icon(Icons.notifications_outlined),
            ),
            IconButton(
              onPressed: () {},
              color: AppColors.black,
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(AppColors.greenFill),
              ),
              icon: Icon(Icons.settings_outlined),
            ),
          ],
        ),
      ],
    );
  }
}
