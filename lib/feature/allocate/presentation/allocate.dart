import 'package:flutter/material.dart';
import 'package:fundora/app/route/route_constants.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';
import 'package:fundora/feature/allocate/presentation/widgets/categories.dart';
import 'package:fundora/feature/allocate/presentation/widgets/income_textformfield.dart';
import 'package:fundora/feature/allocate/presentation/widgets/total_allocated.dart';
import 'package:fundora/feature/categories/presentation/provider/category_provider.dart';
import 'package:fundora/feature/home/presentation/widgets/allocation_progress.dart';
import 'package:fundora/feature/home/presentation/widgets/tab_widget.dart';
import 'package:fundora/feature/home/presentation/widgets/tip.dart';
import 'package:fundora/feature/widgets/custom_button.dart';
import 'package:fundora/feature/widgets/empty/empty_state.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class AllocatePage extends StatefulWidget {
  const new({super.key});

  @override
  State<AllocatePage> createState() => _AllocatePageState();
}

class _AllocatePageState extends State<AllocatePage> {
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

  // @override
  // void dispose() {
  //   context.read<CategoryProvider>().dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white54,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 48, 20, 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Allocate Income",
                style: TextStyle(
                  fontSize: 20,
                  height: 1.4,
                  color: AppColors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 48),
              context.watch<CategoryProvider>().isLoading
                  ? CircularProgressIndicator()
                  : context.watch<CategoryProvider>().categoryIsempty
                  ? EmptyState()
                  : Column(
                      spacing: 16,
                      children: [
                        IncomeTextFormField(),
                        TabWidget(),
                        TipWidget(
                          text:
                              "${context.read<CategoryProvider>().formatPercent(context.read<CategoryProvider>().totalAllocated)}% of income is unallocated - ?${context.watch<CategoryProvider>().unAllocatedAmount} remaining",
                          icon: ImageManager.caution,
                        ),
                        AllocationProgress(),
                        Categories(),
                        TotalAllocated(),
                        CustomButton(
                          text: "Save Allocation",
                          icon: ImageManager.save,
                          onPressed: () {},
                          paddingHorizontal: 0,
                        ),
                      ],
                    ),
            ],
          ),
        ),
      ),
      floatingActionButton: context.watch<CategoryProvider>().categoryIsempty
          ? null
          : FloatingActionButton(
              onPressed: () {
                context.pushNamed(RouteConstants.addCategory);
              },
              backgroundColor: AppColors.primary,
              child: Icon(Icons.add, color: AppColors.white),
            ),
    );
  }
}
