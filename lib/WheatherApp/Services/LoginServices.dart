import 'package:beginner_v1dot1/WheatherApp/Model/AuthModel.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class Loginservices {
  static Dio dio = Dio();

  static Future<Authmodel> Login({
    required String Email,
    required String Password,
  }) async {
    Response response = await dio.post(
      'https://elsewedyteam.runasp.net/api/Login/CheckUser',
      data: {'Email': Email, 'Password': Password},
    );

    return Authmodel.fromJson(response.data);
  }
}
