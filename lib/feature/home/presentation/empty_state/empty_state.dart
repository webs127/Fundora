import 'package:flutter/material.dart';
import 'package:fundora/feature/home/presentation/widgets/empty_state_card.dart';
import 'package:fundora/feature/home/presentation/widgets/how_its_works.dart';
import 'package:fundora/feature/home/presentation/widgets/tip.dart';

class EmptyState extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EmptyStateCard(),
        HowItWorksWidget(),
        TipWidget(),
      ],
    );
  }
}