import 'package:fundora/feature/categories/domain/entities/category.dart';
import 'package:fundora/feature/categories/domain/repositries/category_repositry.dart';

class GetCategories {
  final CategoryRepositry repositry;

  new({required this.repositry});

  Future<List<Category>> getCategories() async =>
      await repositry.getCategories();
}
