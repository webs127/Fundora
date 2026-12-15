import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';
import 'package:fundora/feature/categories/presentation/provider/category_provider.dart';
import 'package:provider/provider.dart';

class IconSelector extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text(
          "Choose Icon",
          style: TextStyle(color: AppColors.grey, fontSize: 11),
        ),
        Wrap(
          spacing: 7,
          runSpacing: 8,
          children: List.generate(
            16,
            (i) => IconTile(
              index: i,
              onTap: () {
                context.read<CategoryProvider>().onIconChanged(i);
              },
            ),
          ),
        ),
      ],
    );
  }
}

class IconTile extends StatelessWidget {
  final int index;
  final VoidCallback? onTap;

  const IconTile({super.key, required this.index, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: context.read<CategoryProvider>().currentIcon == index
              ? AppColors.primary
              : AppColors.stroke,
          borderRadius: BorderRadius.circular(24),
        ),
        child: SvgPicture.asset(ImageManager.icons[index]),
      ),
    );
  }
}
