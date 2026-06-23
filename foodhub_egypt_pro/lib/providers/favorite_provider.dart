import 'package:flutter/material.dart';
import '../data/models/meal_model.dart';
import '../data/services/local_storage_service.dart';
import '../data/services/api_service.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<MealModel> _favorites = [];
  final ApiService _apiService = ApiService();

  List<MealModel> get favorites => _favorites;

  FavoriteProvider() {
    loadFavorites();
  }

  /// 📌 تحميل المفضلة من التخزين
  Future<void> loadFavorites() async {
    final box = LocalStorageService.getFavoritesBox();

    final List storedIds =
        box.get('mealIds', defaultValue: []);

    _favorites.clear();

    for (String id in storedIds) {
      try {
        final meal = await _apiService.getMealById(id);
        _favorites.add(meal);
      } catch (e) {
        debugPrint("Error loading favorite meal: $e");
      }
    }

    notifyListeners();
  }

  /// ❤️ إضافة/إزالة من المفضلة
  void toggleFavorite(MealModel meal) {
    if (isFavorite(meal.id)) {
      _favorites.removeWhere((item) => item.id == meal.id);
    } else {
      _favorites.add(meal);
    }

    saveFavorites();
    notifyListeners();
  }

  /// 🔍 هل هو مفضل؟
  bool isFavorite(String mealId) {
    return _favorites.any((meal) => meal.id == mealId);
  }

  /// 💾 حفظ في الجهاز
  void saveFavorites() {
    final box = LocalStorageService.getFavoritesBox();

    final ids = _favorites.map((e) => e.id).toList();

    box.put('mealIds', ids);
  }

  /// 🧹 مسح الكل
  void clearFavorites() {
    _favorites.clear();
    saveFavorites();
    notifyListeners();
  }
}