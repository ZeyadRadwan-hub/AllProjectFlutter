import 'package:beginner_v1dot1/RadomUserScreens_API/Models/UserModel.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

class Randomuserservices {
  static Dio dio = Dio();

  Future<List<UserModel>> GetUsers() async {
    try {
      Response response = await dio.get(
        'https://randomuser.me/api/?results=20',
      );

      List res = response.data['results'];

      return res.map((user) => UserModel.fromJson(user)).toList();
    } catch (error) {
      debugPrint(error.toString());
      rethrow;
    }
  }
}
