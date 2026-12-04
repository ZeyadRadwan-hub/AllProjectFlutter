import 'package:beginner_v1dot1/librarySystem/Model/AuthModel.dart';
import 'package:beginner_v1dot1/librarySystem/Services/AuthServices.dart';
import 'package:flutter/material.dart';

class Authproviderlibr extends ChangeNotifier {
  Authmodel? registerModel;
  Authmodel? loginModel;

  Future registerReq({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    registerModel = await Authservices.Register(
      name: name,
      email: email,
      phoneNumber: phoneNumber,
      password: password,
    );
    notifyListeners();
  }

  Future loginReq({required String email, required String password}) async {
    loginModel = await Authservices.Login(email: email, password: password);
    notifyListeners();
  }
}
