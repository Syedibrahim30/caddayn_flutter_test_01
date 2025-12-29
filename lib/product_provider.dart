import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ProductProvider extends ChangeNotifier {
  List<Map<String, dynamic>> products = [];
  Map<String, dynamic>? selectedProduct;
  bool isLoading = false;
  bool isLoading1 = false;

  Future<void> fetchProducts() async {
    isLoading = true;
    notifyListeners();

    final res = await http.get(Uri.parse('https://fakestoreapi.com/products'));
    products = List<Map<String, dynamic>>.from(json.decode(res.body));

    isLoading = false;
    notifyListeners();
  }

  Future<void> fetchProductDetails(int id) async {
    isLoading1 = true;
    notifyListeners();

    final res = await http.get(
      Uri.parse('https://fakestoreapi.com/products/$id'),
    );
    selectedProduct = json.decode(res.body);

    isLoading1 = false;
    notifyListeners();
  }
}
