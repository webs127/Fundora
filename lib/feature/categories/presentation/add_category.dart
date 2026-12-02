import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';
import 'package:fundora/feature/categories/presentation/widgets/active_card.dart';
import 'package:fundora/feature/categories/presentation/widgets/category_header.dart';
import 'package:fundora/feature/categories/presentation/widgets/category_name_textformfield.dart';
import 'package:fundora/feature/categories/presentation/widgets/color_selector.dart';
import 'package:fundora/feature/categories/presentation/widgets/icon_selector.dart';
import 'package:fundora/feature/categories/presentation/widgets/percentage_textformfield.dart';
import 'package:fundora/feature/widgets/back_button_with_text.dart';
import 'package:fundora/feature/widgets/custom_button.dart';

class AddCategoryPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 48, 20, 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20,
            children: [
              BackButtonWithText(),
              CategoryHeader(),
              CategoryNameTextFormField(),
              PercentageTextFormField(),
              IconSelector(),
              ColorSelector(),
              ActiveCard(),
              CustomButton(
                text: "Save Category",
                onPressed: () {},
                paddingHorizontal: 0,
                icon: ImageManager.save,
              ),
              CustomButton(
                text: "Cancel",
                onPressed: () {},
                paddingHorizontal: 0,
                fillColor: AppColors.greenFill,
                color: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

