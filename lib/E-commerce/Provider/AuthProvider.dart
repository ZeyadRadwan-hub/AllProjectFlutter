import 'package:beginner_v1dot1/E-commerce/Models/AuthModel%20(1).dart';
import 'package:beginner_v1dot1/E-commerce/Services/AuthServices%20(1).dart';
import 'package:flutter/material.dart';

class Authprovider extends ChangeNotifier {
  Authmodel? signup;
  Authmodel? login;

  Future RigsterReq({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    signup = await Authservices.Register(
      name: name,
      phone: phone,
      email: email,
      password: password,
    );
    notifyListeners();
  }

  Future LoginReq({required String email, required String password}) async {
    login = await Authservices.Login(email: email, password: password);
    notifyListeners();
  }
}
