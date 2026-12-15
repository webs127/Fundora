import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';

class CategoryNameTextFormField extends StatelessWidget {
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  const CategoryNameTextFormField({super.key, this.controller, this.validator});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text(
          "Category Name",
          style: TextStyle(color: AppColors.grey, fontSize: 11),
        ),
        TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: TextInputType.text,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          decoration: InputDecoration(
            fillColor: AppColors.white,
            filled: true,
            border: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.stroke),
              borderRadius: BorderRadius.circular(24),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.stroke),
              borderRadius: BorderRadius.circular(24),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.stroke),
              borderRadius: BorderRadius.circular(24),
            ),
          ),
          cursorColor: AppColors.black,
        ),
      ],
    );
  }
}
