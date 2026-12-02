import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';

class PercentageTextFormField extends StatelessWidget {
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  const PercentageTextFormField({super.key, this.controller, this.validator});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text(
          "Percentage",
          style: TextStyle(color: AppColors.grey, fontSize: 11),
        ),
        TextFormField(
          controller: controller,
          validator: validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            height: 1.33,
            color: AppColors.primary,
          ),
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            fillColor: AppColors.white,
            filled: true,
            suffix: Text(
              "%",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
                color: AppColors.grey,
              ),
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primary, width: 2),
              borderRadius: BorderRadius.circular(24),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primary, width: 2),
              borderRadius: BorderRadius.circular(24),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primary, width: 2),
              borderRadius: BorderRadius.circular(24),
            ),
          ),
          cursorColor: AppColors.primary,
        ),
      ],
    );
  }
}
