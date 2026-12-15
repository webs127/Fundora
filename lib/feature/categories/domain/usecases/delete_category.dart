import 'package:fundora/feature/categories/domain/repositries/category_repositry.dart';

class DeleteCategory {
  final CategoryRepositry repositry;

  new({required this.repositry});

  Future<void> deleteCategory(String id) async =>
      await repositry.deleteCategory(id);
}
