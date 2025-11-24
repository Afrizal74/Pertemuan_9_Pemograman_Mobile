import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/shopping_item.dart';

class ShoppingService {
  static const String _storageKey = 'shopping_items';

  // Load items dari SharedPreferences
  Future<List<ShoppingItem>> loadItems() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? itemsJson = prefs.getString(_storageKey);

      if (itemsJson != null) {
        final List<dynamic> decoded = json.decode(itemsJson);
        return decoded.map((item) => ShoppingItem.fromMap(item)).toList();
      }
      return [];
    } catch (e) {
      print('Error loading items: $e');
      return [];
    }
  }

  // Save items ke SharedPreferences
  Future<bool> saveItems(List<ShoppingItem> items) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String encoded = json.encode(
        items.map((item) => item.toMap()).toList(),
      );
      return await prefs.setString(_storageKey, encoded);
    } catch (e) {
      print('Error saving items: $e');
      return false;
    }
  }

  // Clear all items
  Future<bool> clearAllItems() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.remove(_storageKey);
    } catch (e) {
      print('Error clearing items: $e');
      return false;
    }
  }
}
