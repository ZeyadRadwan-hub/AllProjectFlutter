import 'package:beginner_v1dot1/E-commerce/Models/ProductModel.dart';
import 'package:beginner_v1dot1/E-commerce/Services/ProductServices%20(1).dart';
import 'package:flutter/material.dart';

class Productsprovider extends ChangeNotifier {
  Productmodel? productmodel;
  List<dynamic> searchProducts = [];

  Future fetchProducts() async {
    productmodel = await Productservices.getProducts();
    notifyListeners();
  }

  void Search(String value) {
    searchProducts = productmodel!.data
        .where(
          (product) =>
              product['name'].toLowerCase().contains(value.toLowerCase()),
        )
        .toList();
    notifyListeners();
  }
}
