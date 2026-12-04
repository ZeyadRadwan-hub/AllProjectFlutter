import 'package:beginner_v1dot1/librarySystem/Model/AuthModel.dart';
import 'package:dio/dio.dart';

class Authservices {
  static Dio dio = Dio();

  static Future<Authmodel> Register({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    Response response = await dio.post(
      'https://librarysystemflutterteam.runasp.net/api/Registration/SignUp',
      data: {
        'name': name,
        'email': email,
        'phoneNumber': phoneNumber,
        'password': password,
      },
    );
    return Authmodel.fromJson(response.data);
  }

  static Future<Authmodel> Login({
    required String email,
    required String password,
  }) async {
    Response response = await dio.post(
      'https://librarysystemflutterteam.runasp.net/api/Registration/SignIn',
      data: {'email': email, 'password': password},
    );
    return Authmodel.fromJson(response.data);
  }
}
