import 'package:flutter/material.dart';
import 'package:fundora/app/route/route_constants.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';
import 'package:fundora/feature/categories/presentation/provider/category_provider.dart';
import 'package:fundora/feature/categories/presentation/widgets/category_option.dart';
import 'package:fundora/feature/categories/presentation/widgets/total_allocation.dart';
import 'package:fundora/feature/home/presentation/widgets/tip.dart';
import 'package:fundora/feature/widgets/custom_button.dart';
import 'package:fundora/feature/widgets/empty/empty_state.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class CategoriesPage extends StatefulWidget {
  const new({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CategoryProvider>().getAll();
      if (!mounted) {
        return;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background1,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 48, 20, 10),
        child: SingleChildScrollView(
          child: Column(
            spacing: context.watch<CategoryProvider>().categoryIsempty
                ? 48
                : 16,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "My Categories",
                style: TextStyle(
                  fontSize: 20,
                  height: 1.4,
                  color: AppColors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              context.watch<CategoryProvider>().categoryIsempty
                  ? EmptyState(
                      icon: ImageManager.categories,
                      subtitle: "Create your first category to get started. Categories help organize where your income goes.",
                      buttonText: "Add Your First Category",
                      onPressed: () {
                        context.pushNamed(RouteConstants.addCategory);
                      },
                    )
                  : Column(
                    spacing: 16,
                    children: [
                      TotalAllocationWidget(),
                      Consumer<CategoryProvider>(
                        builder: (context, state, _) {
                          return Column(
                            children: List.generate(
                              state.categoriesLength,
                              (i) => CategoryOptionWidget(
                                text: state.categories[i].name,
                                percentage: state.categories[i].percentage,
                                icon: state.categories[i].icon,
                                amount: "",
                                onDelete: () async => await state.delete(
                                  state.categories[i].id,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      CustomButton(
                        text: "Add Category",
                        paddingHorizontal: 0,
                        fillColor: AppColors.greenFill,
                        color: AppColors.primary,
                        borderColor: AppColors.primary,
                        icon: ImageManager.save,
                        onPressed: () {
                          context.pushNamed(RouteConstants.addCategory);
                        },
                      ),
                      TipWidget(
                        text: "Total allocation must equal 100% when saving an allocation. You can disable categories temporarily.",
                      ),
                    ],
                  ),
            ],
          ),
        ),
      ),
    );
  }
}


