import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/feature/categories/presentation/provider/category_provider.dart';
import 'package:provider/provider.dart';

class TotalIncome extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final raw = context.watch<CategoryProvider>().amount ?? "0";
    final parsed = double.tryParse(raw);
    final value = parsed == null ? raw : parsed.round().toString();
    return Card.filled(
      color: AppColors.primary,
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Total Income - July 2025",
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.33,
                    color: AppColors.grey,
                  ),
                ),
                Text(
                  "₦$value",
                  style: TextStyle(
                    fontSize: 28,
                    height: 1.2,
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
