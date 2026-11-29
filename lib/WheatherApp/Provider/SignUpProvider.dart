import 'package:beginner_v1dot1/WheatherApp/Model/AuthModel.dart';
import 'package:beginner_v1dot1/WheatherApp/Services/SignUpServices.dart';
import 'package:flutter/material.dart';

class Signupprovider extends ChangeNotifier {
  Authmodel? authmodel;
  Future<void> RequsetSign({
    required String name,
    required String Email,
    required String Phone,
    required String Password,
  }) async {
    authmodel = await Signupservices.SignUp(
      name: name,
      Email: Email,
      Phone: Phone,
      Password: Password,
    );
    notifyListeners();
  }
}
