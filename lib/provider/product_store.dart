import 'package:flutter/material.dart';

class ProductStore extends ChangeNotifier {
  final List<Map<String, dynamic>> _products = [];

  List<Map<String, dynamic>> get products => _products;

  Map<String, dynamic>? getById(String id) {
    try {
      return _products.firstWhere((e) => e['id'] == id);
    } catch (e) {
      return null;
    }
  }

  void add(Map<String, dynamic> p) {
    _products.add(p);
    notifyListeners();
  }

  void update(String id, Map<String, dynamic> updated) {
    final index = _products.indexWhere((e) => e['id'] == id);
    if (index != -1) {
      _products[index] = {..._products[index], ...updated};
      notifyListeners();
    }
  }

  void delete(String id){
    _products.removeWhere((e) => e['id'] == id);
    notifyListeners();
  }
}


