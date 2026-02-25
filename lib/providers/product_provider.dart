import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _items = [];
  List<String> _history = []; 
  bool _isLoading = false;

  List<Product> get items => _items;
  List<String> get history => _history;
  bool get isLoading => _isLoading;

  Future<void> loadProducts() async {
    _isLoading = true;
    notifyListeners();
    try {
      _items = await ApiService().getProducts();
      final prefs = await SharedPreferences.getInstance();
      
      // Load Likes
      List<String>? savedLikes = prefs.getStringList('liked_items');
      if (savedLikes != null) {
        for (var item in _items) {
          if (savedLikes.contains(item.id.toString())) {
            item.isLiked = true;
          }
        }
      }
      
      // Load History
      _history = prefs.getStringList('browser_history') ?? [];
    } catch (e) {
      debugPrint("Error: $e");
    }
    _isLoading = false;
    notifyListeners();
  }

  void toggleLike(int id) async {
    final index = _items.indexWhere((p) => p.id == id);
    if (index != -1) {
      _items[index].isLiked = !_items[index].isLiked;
      notifyListeners();
      final prefs = await SharedPreferences.getInstance();
      List<String> likedIds = _items.where((p) => p.isLiked).map((p) => p.id.toString()).toList();
      await prefs.setStringList('liked_items', likedIds);
    }
  }

  void addToHistory(String title) async {
    if (!_history.contains(title)) {
      _history.insert(0, title);
      notifyListeners();
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('browser_history', _history);
    }
  }
}