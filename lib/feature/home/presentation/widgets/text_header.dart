import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/feature/auth/presentation/provider/auth_provider.dart';
import 'package:provider/provider.dart';

class TextHeader extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final name = context.watch<AuthProvider>().user?.name;
    return Column(
      spacing: 2,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Welcome,", style: TextStyle(color: AppColors.grey, fontSize: 13)),
        Text(
          "$name 👋",
          style: TextStyle(
            color: AppColors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          "Monday, July 21, 2026",
          style: TextStyle(color: AppColors.grey, fontSize: 11),
        ),
      ],
    );
  }
}