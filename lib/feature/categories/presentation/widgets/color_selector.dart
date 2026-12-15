import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';
import 'package:provider/provider.dart';

import '../provider/category_provider.dart';

class ColorSelector extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text(
          "Choose Color",
          style: TextStyle(color: AppColors.grey, fontSize: 11),
        ),
        Wrap(
          spacing: 7,
          runSpacing: 8,
          children: List.generate(
            8,
            (i) => ColorTile(
              index: i,
              onTap: () {
                context.read<CategoryProvider>().onColorChanged(i);
              },
            ),
          ),
        ),
      ],
    );
  }
}

class ColorTile extends StatelessWidget {
  final int index;
  final VoidCallback? onTap;

  const ColorTile({super.key, required this.index, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.colors[index],
          borderRadius: BorderRadius.circular(24),
        ),
        child: context.read<CategoryProvider>().currentColor == index
            ? SvgPicture.asset(ImageManager.check)
            : null,
      ),
    );
  }
}
