import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/feature/allocate/presentation/empty/empty_state.dart';

class AllocatePage extends StatelessWidget {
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
                "Allocate Income",
                style: TextStyle(
                  fontSize: 20,
                  height: 1.4,
                  color: AppColors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 48),
              EmptyState()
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