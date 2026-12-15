import 'package:fundora/feature/categories/domain/entities/category.dart';

abstract class CategoryRepositry {
  Future<void> saveCategory(Category category);
  Future<List<Category>> getCategories();
  Future<void> deleteCategory(String id);
  Future<void> editCategory(Category category);

}