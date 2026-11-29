import 'package:beginner_v1dot1/WheatherApp/Model/AuthModel.dart';
import 'package:dio/dio.dart';

class Signupservices {
  static Dio dio = Dio();

  static Future<Authmodel> SignUp({
    required String name,
    required String Email,
    required String Phone,
    required String Password,
  }) async {
    Response response = await dio.post(
      'https://elsewedyteam.runasp.net/api/Register/AddUser',
      data: {
        'Name': name,
        'Email': Email,
        'Phone': Phone,
        'Password': Password,
      },
    );
    return Authmodel.fromJson(response.data);
  }
}
