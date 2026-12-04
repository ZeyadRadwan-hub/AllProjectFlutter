import 'package:beginner_v1dot1/NewsApp_Filtration/Model/NewsModel.dart';
import 'package:beginner_v1dot1/NewsApp_Filtration/Services/NewsAppService.dart';
import 'package:flutter/material.dart';

class Newsappprovider extends ChangeNotifier {
  Newsmodel? newsmodel;

  Future fetchdata({required String category}) async {
    newsmodel = await Newsappservice.getData(category: category);
  }
}
