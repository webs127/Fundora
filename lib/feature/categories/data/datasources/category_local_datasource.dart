import 'package:fundora/feature/categories/data/models/category_model.dart';

class CategoryLocalDatasource {
  final List<Map<String, dynamic>> storage = [];

  Future<void> save(CategoryModel model) async {
    storage.add(model.toJson());
  }

  Future<List<CategoryModel>> getAll() async =>
      storage.map(((e) => CategoryModel.fromJson(e))).toList();

  Future<void> delete(String id) async {
    storage.removeWhere((element) => element['id'] == id);
  }
}
