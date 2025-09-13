import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/model/meun_response_model.dart';

class FavoritesCubit extends Cubit<List<ProductModel>> {
  FavoritesCubit() : super([]) {
    _loadFavorites(); // أول ما الكيوبت يشتغل يحمل البيانات
  }

  // ✅ إضافة/حذف منتج من المفضلة
  void toggleFavorite(ProductModel product) async {
    final current = List<ProductModel>.from(state);

    if (current.any((p) => p.id == product.id)) {
      current.removeWhere((p) => p.id == product.id);
    }
    else {
      current.add(product);
    }

    emit(current);
    await _saveFavorites(current); // خزّن بعد أي تعديل
  }

  // ✅ التحقق إذا المنتج مفضل أو لا
  bool isFavorite(int productId) {
    return state.any((p) => p.id == productId);
  }

  //  التعامل مع التخزين المحلي

  Future<void> _saveFavorites(List<ProductModel> favorites) async {
    final prefs = await SharedPreferences.getInstance();

    // نحول الموديل ل JSON ونخزنه ك List<String>
    final favoritesJson = favorites.map((p) => jsonEncode(p.toJson())).toList();

    await prefs.setStringList('favorites', favoritesJson);
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson = prefs.getStringList('favorites') ?? [];

    final favorites = favoritesJson
        .map((item) => ProductModel.fromJson(jsonDecode(item)))
        .toList();

    emit(favorites);
  }
}
