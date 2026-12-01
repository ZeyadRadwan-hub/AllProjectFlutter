import 'package:beginner_v1dot1/E-commerce/Models/CartModel%20(1).dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Cartservices {
  static Dio dio = Dio();

  static Future<Cartmodel> getData() async {
    SharedPreferences pres = await SharedPreferences.getInstance();

    String? token = pres.getString('token');

    Response response = await dio.get(
      'https://e-shoppingapi.runasp.net/api/Cart',
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );

    return Cartmodel.fromJson(response.data);
  }

  static Future<Cartmodel> AddProduct({
    required int ProductId,
    required int Quantity,
  }) async {
    SharedPreferences pres = await SharedPreferences.getInstance();
    String? token = pres.getString('token');
    Response response = await dio.post(
      'https://e-shoppingapi.runasp.net/api/Cart',
      data: {'ProductId': ProductId, 'Quantity': Quantity},
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    return Cartmodel.fromJson(response.data);
  }

  static Future<Cartmodel> UpdateProduct({
    required int ProductId,
    required int Quantity,
  }) async {
    SharedPreferences pres = await SharedPreferences.getInstance();
    String? token = pres.getString('token');
    Response response = await dio.put(
      'https://e-shoppingapi.runasp.net/api/Cart/${ProductId}',
      data: {'ProductId': ProductId, 'Quantity': Quantity},
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    return Cartmodel.fromJson(response.data);
  }

  static Future<Cartmodel> DeleteProduct({required int ProductId}) async {
    SharedPreferences pres = await SharedPreferences.getInstance();
    String? token = pres.getString('token');
    Response response = await dio.delete(
      'https://e-shoppingapi.runasp.net/api/Cart/${ProductId}',
      data: {'ProductId': ProductId},
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    return Cartmodel.fromJson(response.data);
  }
}
