import 'package:beginner_v1dot1/E-commerce/Models/AuthModel%20(1).dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Authservices {
  static Dio dio = Dio();

  static Future<Authmodel> Register({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    Response response = await dio.post(
      'https://e-shoppingapi.runasp.net/api/auth/register',
      data: {
        'name': name,
        'phone': phone,
        'email': email,
        'password': password,
      },
    );

    return Authmodel.fromJson(response.data);
  }

  static Future<Authmodel> Login({
    required String email,
    required String password,
  }) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    Response response = await dio.post(
      'https://e-shoppingapi.runasp.net/api/auth/login',
      data: {'email': email, 'password': password},
    );
    if (response.data['status'] == true) {
      await sharedPreferences.setString(
        'token',
        response.data['data']['token'],
      );
    }
    return Authmodel.fromJson(response.data);
  }
}
