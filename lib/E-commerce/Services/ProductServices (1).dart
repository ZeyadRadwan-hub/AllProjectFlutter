import 'package:beginner_v1dot1/E-commerce/Models/ProductModel.dart';
import 'package:dio/dio.dart';

class Productservices {
  static Dio dio = Dio();

  static Future<Productmodel> getProducts() async {
    Response response = await dio.get(
      'https://e-shoppingapi.runasp.net/api/products',
    );
    return Productmodel.fromJson(response.data);
  }
}
