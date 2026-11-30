import 'package:flutter/material.dart';
import 'package:fundora/core/managers/color_manager.dart';
class TabWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<TabWidget> createState() => _TabWidgetState();
}

class _TabWidgetState extends State<TabWidget> {
  int currentIndex = 0;
  void onTabChanged(int value) {
    setState(() {
      currentIndex = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<String> tabs = ["Weekly", "Monthly"];
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        spacing: 4,
        children: List.generate(
          2,
          (i) => TabItem(
            text: tabs[i],
            selected: i == currentIndex,
            onTap: () => onTabChanged(i),
          ),
        ),
      ),
    );
  }
}

class TabItem extends StatelessWidget {
  final VoidCallback? onTap;
  final String text;
  final bool selected;
  const TabItem({
    super.key,
    this.onTap,
    required this.text,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 8),
          decoration: selected
              ? BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(24),
                )
              : null,
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: selected ? AppColors.black : AppColors.grey,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
