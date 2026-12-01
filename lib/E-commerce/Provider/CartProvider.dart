import 'package:beginner_v1dot1/E-commerce/Models/CartModel%20(1).dart';
import 'package:beginner_v1dot1/E-commerce/Services/CartServices.dart';
import 'package:flutter/material.dart';

class Cartprovider extends ChangeNotifier {
  Cartmodel? cartmodelget;
  Cartmodel? cartmodeladd;
  Cartmodel? cartmodeldelete;
  Cartmodel? cartmodelput;

  Future fetchProducts() async {
    cartmodelget = await Cartservices.getData();
    notifyListeners();
  }

  Future Add({required int ProductId}) async {
    cartmodeladd = await Cartservices.AddProduct(
      ProductId: ProductId,
      Quantity: 1,
    );

    if (cartmodeladd!.status == true) {
      await fetchProducts();
    }
    notifyListeners();
  }

  Future Edit({required int ProductId, required int Quantity}) async {
    cartmodelput = await Cartservices.UpdateProduct(
      ProductId: ProductId,
      Quantity: Quantity,
    );
    if (cartmodelput!.status == true) {
      await fetchProducts();
    }
    notifyListeners();
  }

  Future Delete({required int ProductId}) async {
    cartmodeldelete = await Cartservices.DeleteProduct(ProductId: ProductId);
    if (cartmodeldelete!.status == true) {
      await fetchProducts();
    }
    notifyListeners();
  }
}
