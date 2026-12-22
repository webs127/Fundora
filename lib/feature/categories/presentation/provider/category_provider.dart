import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:fundora/core/managers/color_manager.dart';
import 'package:fundora/core/managers/image_manager.dart';
import 'package:fundora/feature/categories/domain/entities/category.dart';
import 'package:fundora/feature/categories/domain/usecases/create_category.dart';
import 'package:fundora/feature/categories/domain/usecases/delete_category.dart';
import 'package:fundora/feature/categories/domain/usecases/get_categories.dart';
import 'package:uuid/uuid.dart';

class CategoryProvider with ChangeNotifier {
  final GlobalKey<FormState> key = GlobalKey<FormState>();
  final TextEditingController name = TextEditingController(
    text: "Transportation",
  );
  final TextEditingController percentage = TextEditingController();
  final TextEditingController incomeAmount = TextEditingController();
  int currentIcon = 0;
  int currentColor = 0;
  List<Category> categories = [];
  final CreateCategory createCategory;
  final GetCategories getCategories;
  final DeleteCategory deleteCategory;
  String get icon => ImageManager.icons[currentIcon];
  Color get color => AppColors.colors[currentColor];
  String get text => name.text;
  bool get categoryIsempty => categories.isEmpty;
  int get categoriesLength => categories.length;
  bool isLoading = false;
  String? errorMessage;
  double totalAllocated = 0;
  Timer? _debounce;
  String? amount;
  bool get isFullyAllocated => totalAllocated == 100;

  String formatAmount(num value) => value.round().toString();
  String formatPercent(num value) => value.round().toString();

  CategoryProvider({
    required this.createCategory,
    required this.getCategories,
    required this.deleteCategory,
  });

  Future<void> saveCategory() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      final category = Category(
        id: Uuid().v1(),
        name: name.text,
        percentage: double.parse(percentage.text),
        icon: icon,
        color: color,
      );
      await createCategory(category);
      categories = await getCategories.getCategories();
      calculateTotalAllocated();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void onIconChanged(int value) {
    currentIcon = value;
    notifyListeners();
  }

  void onColorChanged(int value) {
    currentColor = value;
    notifyListeners();
  }

  Future<void> getAll() async {
    isLoading = true;
    errorMessage = null;

    notifyListeners();
    try {
      categories = await getCategories.getCategories();
      calculateTotalAllocated();
      notifyListeners();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

    Future<void> delete(String id) async {
    isLoading = true;
    errorMessage = null;

    notifyListeners();
    try {
      await deleteCategory.deleteCategory(id);
      categories = await getCategories.getCategories();
      calculateTotalAllocated();
      notifyListeners();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void calculateTotalAllocated() {
    totalAllocated = 0;
    if (categoryIsempty) {
      totalAllocated = 0;
    } else {
      for (var i = 0; i < categories.length; i++) {
        totalAllocated += categories[i].percentage;
      }
    }
  }

  double unAllocated() {
    return 100 - totalAllocated;
  }

  String get allocatedAmount {
    double value;
    if (amount == null || amount!.isEmpty) {
      value = 0;
    } else {
      value = double.parse(amount!);
    }
    return formatAmount(totalAllocated / 100 * value);
  }

  String get unAllocatedAmount {
    double allocated = 0;
    double unAllocated = 0;
    if (amount == null || amount!.isEmpty) {
      return formatAmount(0);
    }
    allocated = double.tryParse(allocatedAmount) ?? 0;
    unAllocated = double.tryParse(incomeAmount.text) ?? 0;
    return formatAmount(unAllocated - allocated);
  }

  void onValueChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(Duration(milliseconds: 500), () {
      amount = value;
      notifyListeners();
    });
  }

  @override
  void dispose() {
    name.dispose();
    percentage.dispose();
    _debounce?.cancel();
    super.dispose();
  }
}
