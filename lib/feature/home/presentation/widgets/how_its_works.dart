import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';

class HowItWorksWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16,
      children: [
        Text(
          "How Fundora works",
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColors.black,
          ),
        ),
        Column(
          spacing: 12,
          children: List.generate(3, (i) {
            final List<_HowItWorksObj> data = [
              _HowItWorksObj(
                icon: ImageManager.categories,
                title: "Create Categories",
                description: "Define where your money goes — savings, food, transport and more.",
              ),
              _HowItWorksObj(
                icon: ImageManager.allocate,
                title: "Allocate Income",
                description: "Enter your income and assign a percentage to each category.",
              ),
              _HowItWorksObj(
                icon: ImageManager.history,
                title: "Track It",
                description: "See your distribution clearly and stay on budget every month.",
              ),
            ];
            return HowItWorksItem(howItWorksObj: data[i], index: i + 1);
          }),
        ),
      ],
    );
  }
}

class HowItWorksItem extends StatelessWidget {
  final _HowItWorksObj _howItWorksObj;
  final int index;
  const HowItWorksItem({
    super.key,
    required this._howItWorksObj,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide(color: AppColors.stroke),
      ),
      color: AppColors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              spacing: 4,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.greenFill,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: EdgeInsets.all(9),
                  child: SvgPicture.asset(
                    _howItWorksObj.icon,
                    width: 18,
                    height: 18,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Center(
                    child: Text(
                      index.toString(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Flexible(
              child: Column(
                spacing: 4,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _howItWorksObj.title,

                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                  Text(
                    _howItWorksObj.description,
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.63,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HowItWorksObj {
  final String icon;
  final String title;
  final String description;

  new({required this.icon, required this.title, required this.description});
}
