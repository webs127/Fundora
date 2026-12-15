import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/feature/categories/presentation/provider/category_provider.dart';
import 'package:provider/provider.dart';

class IncomeTextFormField extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Income Amount",
          style: TextStyle(fontSize: 11, color: AppColors.grey),
        ),
        TextFormField(
          controller: context.read<CategoryProvider>().incomeAmount,
          onChanged: context.read<CategoryProvider>().onValueChanged,
          keyboardType: TextInputType.numberWithOptions(),
          style: TextStyle(
            fontSize: 24,
            height: 1.33,
            color: AppColors.black,
            fontWeight: FontWeight.bold,
          ),
          decoration: InputDecoration(
            prefix: Text(
              "₦",
              style: TextStyle(
                fontSize: 24,
                height: 1.33,
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primary, width: 2),
              borderRadius: BorderRadius.circular(24),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primary, width: 2),
              borderRadius: BorderRadius.circular(24),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primary, width: 2),
              borderRadius: BorderRadius.circular(24),
            ),
            suffixIcon: IconButton(
              onPressed: () {},
              icon: Icon(Icons.cancel_outlined),
            ),
          ),
          cursorColor: AppColors.primary,
        ),
      ],
    );
  }
}
