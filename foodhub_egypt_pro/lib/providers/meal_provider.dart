import 'package:flutter/material.dart';

import '../data/models/meal_model.dart';
import '../data/services/api_service.dart';

class MealProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  /// كل الوجبات القادمة من الـ API
  List<MealModel> _allMeals = [];

  /// الوجبات المعروضة حالياً
  List<MealModel> meals = [];

  bool isLoading = false;

  String? error;

  /// التصنيف المختار حالياً
  String selectedCategory = "All";

  /// تحميل الوجبات
  Future<void> fetchMeals() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      _allMeals = await _apiService.getMeals();

      meals = List.from(_allMeals);
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  /// البحث
  Future<void> searchMeals(String query) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      meals = await _apiService.searchMeals(query);
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  /// فلترة الوجبات حسب التصنيف
  void filterMeals(String category) {
    selectedCategory = category;

    if (category == "All") {
      meals = List.from(_allMeals);
    } else {
      meals = _allMeals.where((meal) {
        return meal.category == category;
      }).toList();
    }

    notifyListeners();
  }

  /// إعادة تحميل جميع الوجبات
  void resetMeals() {
    meals = List.from(_allMeals);

    selectedCategory = "All";

    notifyListeners();
  }
}