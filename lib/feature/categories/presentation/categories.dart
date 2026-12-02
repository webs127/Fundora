import 'package:flutter/material.dart';
import 'package:fundora/app/route/route_constants.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';
import 'package:fundora/feature/widgets/empty/empty_state.dart';
import 'package:go_router/go_router.dart';

class CategoriesPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 48, 20, 10),
        child: SingleChildScrollView(
          child: Column(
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
              SizedBox(height: 48),
              EmptyState(
                icon: ImageManager.categories,
                subtitle: "Create your first category to get started. Categories help organize where your income goes.",
                buttonText: "Add Your First Category",
                onPressed: () {
                  context.pushNamed(RouteConstants.addCategory);
                },
              )
              // Column(
              //   spacing: 16,
              //   children: [
              //     IncomeTextFormField(),
              //     TabWidget(),
              //     TipWidget(
              //       text: "15% of income is unallocated — ₦11,550 remaining",
              //       icon: ImageManager.caution,
              //     ),
              //     AllocationProgress(),
              //     Categories(),
              //     TotalAllocated(),
              //     CustomButton(
              //       text: "Save Allocation",
              //       icon: ImageManager.save,
              //       onPressed: () {},
              //       paddingHorizontal: 0,
              //     ),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}