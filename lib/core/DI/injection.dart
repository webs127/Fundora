import 'package:fundora/feature/auth/data/repositries/auth_repositry_impl.dart';
import 'package:fundora/feature/auth/domain/usecases/login.dart';
import 'package:fundora/feature/auth/domain/usecases/register.dart';
import 'package:fundora/feature/categories/data/datasources/category_local_datasource.dart';
import 'package:fundora/feature/categories/data/repositries/category_repositry_impl.dart';
import 'package:fundora/feature/categories/domain/usecases/create_category.dart';
import 'package:fundora/feature/categories/domain/usecases/delete_category.dart';
import 'package:fundora/feature/categories/domain/usecases/get_categories.dart';

//Category Dependency Injection
final dataSource = CategoryLocalDatasource();
final repositry = CategoryRepositryImpl(datasource: dataSource);
final createCategory = CreateCategory(repositry: repositry);
final getCategories = GetCategories(repositry: repositry);
final deleteCategory = DeleteCategory(repositry: repositry);

//Auth Dependency Injection
final authRepo = AuthRepositryImpl();
final login = Login(repositry: authRepo);
final register = Register(repositry: authRepo);