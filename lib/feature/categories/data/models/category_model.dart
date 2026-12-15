import 'package:fundora/feature/categories/domain/entities/category.dart';

class CategoryModel extends Category {
  new({
    required super.id,
    required super.name,
    required super.percentage,
    required super.icon,
    required super.color,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      percentage: json['percentage'],
      icon: json['icon'],
      color: json['color'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id, 
    'name': name, 
    'percentage': percentage, 
    'icon': icon, 
    'color': color, 
  };
}
