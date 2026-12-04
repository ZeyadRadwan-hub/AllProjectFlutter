import 'package:beginner_v1dot1/librarySystem/Model/BookModels.dart';
import 'package:beginner_v1dot1/librarySystem/Services/BookServices.dart';
import 'package:flutter/material.dart';

class Bookproviderslibr extends ChangeNotifier {
  List<Bookmodels>? bookmodels;
  List<Bookmodels>? bookmodelsSearch;

  Future fetchBooks() async {
    bookmodels = await Bookservices.getBooks();
    notifyListeners();
  }

  Future getNamedBook({required String Bookname}) async {
    if (Bookname.trim().isEmpty) {
      bookmodelsSearch = null;
      notifyListeners();
      return;
    }
    bookmodelsSearch = await Bookservices.searchBook(Bookname: Bookname.trim());
    notifyListeners();
  }
}
