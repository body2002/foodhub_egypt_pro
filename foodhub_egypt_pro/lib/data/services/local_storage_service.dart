import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {

  static const String favoritesBox = 'favorites';

  static Future<void> init() async {
    await Hive.initFlutter();

    await Hive.openBox(favoritesBox);
  }

  static Box getFavoritesBox() {
    return Hive.box(favoritesBox);
  }
}