import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';
import 'package:fundora/feature/categories/presentation/provider/category_provider.dart';
import 'package:fundora/feature/categories/presentation/widgets/active_card.dart';
import 'package:fundora/feature/categories/presentation/widgets/category_header.dart';
import 'package:fundora/feature/categories/presentation/widgets/category_name_textformfield.dart';
import 'package:fundora/feature/categories/presentation/widgets/color_selector.dart';
import 'package:fundora/feature/categories/presentation/widgets/icon_selector.dart';
import 'package:fundora/feature/categories/presentation/widgets/percentage_textformfield.dart';
import 'package:fundora/feature/widgets/back_button_with_text.dart';
import 'package:fundora/feature/widgets/custom_button.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class AddCategoryPage extends StatefulWidget {
  const new({super.key});

  @override
  State<AddCategoryPage> createState() => _AddCategoryPageState();
}

class _AddCategoryPageState extends State<AddCategoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 48, 20, 10),
        child: SingleChildScrollView(
          child: Consumer<CategoryProvider>(
            builder: (context, state, _) {
              return Form(
                key: state.key,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 20,
                  children: [
                    BackButtonWithText(),
                    CategoryHeader(),
                    CategoryNameTextFormField(controller: state.name),
                    PercentageTextFormField(controller: state.percentage),
                    IconSelector(),
                    ColorSelector(),
                    ActiveCard(),
                    CustomButton(
                      text: "Save Category",
                      onPressed: state.isFullyAllocated
                          ? () {
                              final snackBar = SnackBar(
                                backgroundColor: AppColors.primary,
                                content: Text(
                                  "You've exhausted your allocation. Max is 100",
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              );
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(snackBar);
                            }
                          : () async {
                              await state.saveCategory();
                              if (!context.mounted) return;
                              if (state.errorMessage != null) {
                                final snackBar = SnackBar(
                                  backgroundColor: AppColors.primary,
                                  content: Text(
                                    state.errorMessage!,
                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                );
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(snackBar);
                              } else {
                                final snackBar = SnackBar(
                                  backgroundColor: AppColors.primary,
                                  content: Text(
                                    "${state.text} has been added succesfully.",
                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                );
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(snackBar);
                              }
                            },
                      paddingHorizontal: 0,
                      icon: ImageManager.save,
                    ),
                    CustomButton(
                      text: "Cancel",
                      onPressed: () {
                        context.pop();
                      },
                      paddingHorizontal: 0,
                      fillColor: AppColors.greenFill,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
