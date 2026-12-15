import 'package:fundora/feature/categories/data/datasources/category_local_datasource.dart';
import 'package:fundora/feature/categories/data/models/category_model.dart';
import 'package:fundora/feature/categories/domain/entities/category.dart';
import 'package:fundora/feature/categories/domain/repositries/category_repositry.dart';

class CategoryRepositryImpl extends CategoryRepositry {
  final CategoryLocalDatasource datasource;

  new({required this.datasource});
  
  @override
  Future<List<Category>> getCategories() async {
    return datasource.getAll();
  }

  @override
  Future<void> saveCategory(Category category) async {
    final model = CategoryModel(
      id: category.id,
      name: category.name,
      percentage: category.percentage,
      icon: category.icon,
      color: category.color,
    );
    await datasource.save(model);
  }

  @override
  Future<void> deleteCategory(String id) async{
    await datasource.delete(id);
  }

  @override
  Future<void> editCategory(Category category) {
    // TODO: implement editCategory
    throw UnimplementedError();
  }
}
