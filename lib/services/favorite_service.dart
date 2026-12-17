
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/hadits_model.dart';

class FavoriteService {
  static const String _key = 'favorite_hadits';

  // Mengambil seluruh data hadits favorit
  Future<List<Hadits>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final String? data = prefs.getString(_key);

    if (data == null) {
      return [];
    }

    final List<dynamic> decodedData = jsonDecode(data);

    return decodedData.map((item) {
      return Hadits.fromJson(item as Map<String, dynamic>);
    }).toList();
  }

  // Menambahkan hadits ke daftar favorit
  Future<void> addFavorite(Hadits hadits) async {
    final favorites = await getFavorites();

    final alreadyExists = favorites.any(
          (item) => item.number == hadits.number,
    );

    if (alreadyExists) {
      return;
    }

    favorites.add(hadits);

    await _saveFavorites(favorites);
  }

  // Menghapus hadits dari daftar favorit
  Future<void> removeFavorite(int number) async {
    final favorites = await getFavorites();

    favorites.removeWhere(
          (item) => item.number == number,
    );

    await _saveFavorites(favorites);
  }

  // Memeriksa apakah hadits sudah menjadi favorit
  Future<bool> isFavorite(int number) async {
    final favorites = await getFavorites();

    return favorites.any(
          (item) => item.number == number,
    );
  }

  // Menyimpan daftar favorit ke penyimpanan lokal
  Future<void> _saveFavorites(List<Hadits> favorites) async {
    final prefs = await SharedPreferences.getInstance();

    final String encodedData = jsonEncode(
      favorites.map((item) => item.toJson()).toList(),
    );

    await prefs.setString(_key, encodedData);
  }
}
