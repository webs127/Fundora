import 'package:fundora/feature/categories/domain/entities/category.dart';
import 'package:fundora/feature/categories/domain/repositries/category_repositry.dart';

class CreateCategory {
  final CategoryRepositry repositry;

  new({required this.repositry});

  Future<void> call(Category category) async {
    if (category.percentage <= 0) {
      throw Exception('Percentage must be greater than zero');
    }
    if (category.percentage < 0 || category.percentage > 100) {
      throw Exception('Invalid percentage');
    }
    await repositry.saveCategory(category);
  }
}