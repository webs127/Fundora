import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool showLogo;

  const new({
    super.key,
    required this.title,
    required this.subtitle,
    this.showLogo = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showLogo) ...[
          Container(
            width: 100,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Image.asset(ImageManager.logo),
          ),
          const SizedBox(height: 20),
        ],
        Text(
          title,
          style: TextStyle(
            fontSize: 28,
            height: 1.2,
            color: AppColors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 14,
            height: 1.5,
            color: AppColors.grey,
          ),
        ),
      ],
    );
  }
}
