import 'package:beginner_v1dot1/WheatherApp/Model/AuthModel.dart';
import 'package:beginner_v1dot1/WheatherApp/Services/LoginServices.dart';
import 'package:flutter/material.dart';

class Loginprovider extends ChangeNotifier {
  Authmodel? authmodel;

  Future<void> RequsetLogin({
    required String Email,
    required String Password,
  }) async {
    authmodel = await Loginservices.Login(Email: Email, Password: Password);
    notifyListeners();
  }
}
