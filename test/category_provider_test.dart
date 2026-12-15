import 'package:flutter_test/flutter_test.dart';
import 'package:fundora/feature/categories/data/datasources/category_local_datasource.dart';
import 'package:fundora/feature/categories/data/repositries/category_repositry_impl.dart';
import 'package:fundora/feature/categories/domain/usecases/create_category.dart';
import 'package:fundora/feature/categories/domain/usecases/delete_category.dart';
import 'package:fundora/feature/categories/domain/usecases/get_categories.dart';
import 'package:fundora/feature/categories/presentation/provider/category_provider.dart';

void main() {
  test(
    'saving a category persists its values and refreshes provider state',
    () async {
      final repository = CategoryRepositryImpl(
        datasource: CategoryLocalDatasource(),
      );
      final provider = CategoryProvider(
        createCategory: CreateCategory(repositry: repository),
        getCategories: GetCategories(repositry: repository),
        deleteCategory: DeleteCategory(repositry: repository)
      );
      provider.name.text = 'Rent';
      provider.percentage.text = '30';

      await provider.saveCategory();

      expect(provider.errorMessage, isNull);
      expect(provider.categories, hasLength(1));
      expect(provider.categories.single.name, 'Rent');
      expect(provider.categories.single.percentage, 30);
    },
  );
}
