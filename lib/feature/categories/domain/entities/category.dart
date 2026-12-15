import 'package:flutter/material.dart';

class Category {
  final String id;
  final String name;
  final double percentage;
  final String icon;
  final Color color;

  new({
    required this.id,
    required this.name,
    required this.percentage,
    required this.icon,
    required this.color,
  });
}
