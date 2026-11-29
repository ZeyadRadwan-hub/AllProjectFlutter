import 'package:beginner_v1dot1/RadomUserScreens_API/Models/UserModel.dart';
import 'package:beginner_v1dot1/RadomUserScreens_API/Services/RandomUserServices.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RandomusersProvider extends ChangeNotifier {
  List<UserModel> users = [];
  bool isloding = false;

  static RandomusersProvider getObject(context) =>
      Provider.of<RandomusersProvider>(context, listen: false);

  Future<void> fetchUsers() async {
    isloding = true;
    notifyListeners();

    try {
      users = await Randomuserservices().GetUsers();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isloding = false;
      notifyListeners();
    }
  }
}
