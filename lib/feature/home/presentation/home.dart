import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';
import 'package:fundora/feature/categories/presentation/provider/category_provider.dart';
import 'package:fundora/feature/home/presentation/empty_state/empty_state.dart';
import 'package:fundora/feature/home/presentation/widgets/allocation_progress.dart';
import 'package:fundora/feature/home/presentation/widgets/app_header.dart';
import 'package:fundora/feature/home/presentation/widgets/category_breakdown.dart';
import 'package:fundora/feature/home/presentation/widgets/category_distribution.dart';
import 'package:fundora/feature/home/presentation/widgets/recent_history.dart';
import 'package:fundora/feature/home/presentation/widgets/tab_widget.dart';
import 'package:fundora/feature/home/presentation/widgets/text_header.dart';
import 'package:fundora/feature/home/presentation/widgets/total_income.dart';
import 'package:fundora/feature/widgets/custom_button.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background1,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 48, 20, 10),
        child: SingleChildScrollView(
          child: Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppHeader(),
              TextHeader(),
              context.watch<CategoryProvider>().categoryIsempty ? EmptyState() : Column(
                spacing: 16,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TabWidget(),
                  TotalIncome(),
                  AllocationProgress(),
                  CategoryDistribution(),
                  CategoryBreakdown(),
                  RecentHistory(),
                  CustomButton(
                    text: "Allocate Income",
                    icon: ImageManager.allocate,
                    paddingHorizontal: 0,
                    onPressed: () {},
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
