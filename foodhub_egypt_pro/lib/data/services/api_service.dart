import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';
import '../models/meal_model.dart';

class ApiService {

  /// 🍔 Get All Meals
  Future<List<MealModel>> getMeals() async {

    final url = Uri.parse(
      "${ApiConstants.baseUrl}/search.php?s=",
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Failed to load meals");
    }

    final data = jsonDecode(response.body);

    if (data["meals"] == null) {
      return [];
    }

    return (data["meals"] as List)
        .map((e) => MealModel.fromJson(e))
        .toList();
  }

  /////////////////////////////////////////////////////

  /// 🔍 Search Meals
  Future<List<MealModel>> searchMeals(
    String query,
  ) async {

    final url = Uri.parse(
      "${ApiConstants.baseUrl}/search.php?s=$query",
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Search failed");
    }

    final data = jsonDecode(response.body);

    if (data["meals"] == null) {
      return [];
    }

    return (data["meals"] as List)
        .map((e) => MealModel.fromJson(e))
        .toList();
  }

  /////////////////////////////////////////////////////

  /// 🍽 Meal Details
  Future<MealModel> getMealById(
    String id,
  ) async {

    final url = Uri.parse(
      "${ApiConstants.baseUrl}/lookup.php?i=$id",
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Failed to load details");
    }

    final data = jsonDecode(response.body);

    return MealModel.fromJson(
      data["meals"][0],
    );
  }

  /////////////////////////////////////////////////////

  /// 🍕 Meals By Category
  Future<List<MealModel>> getMealsByCategory(
    String category,
  ) async {

    final url = Uri.parse(
      "${ApiConstants.baseUrl}/filter.php?c=$category",
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Category failed");
    }

    final data = jsonDecode(response.body);

    if (data["meals"] == null) {
      return [];
    }

    return (data["meals"] as List)
        .map((e) => MealModel.fromJson(e))
        .toList();
  }

  /////////////////////////////////////////////////////

  /// 📂 Categories
  Future<List<String>> getCategories() async {

    final url = Uri.parse(
      "${ApiConstants.baseUrl}/categories.php",
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Failed to load categories");
    }

    final data = jsonDecode(response.body);

    return (data["categories"] as List)
        .map((e) => e["strCategory"].toString())
        .toList();
  }
}