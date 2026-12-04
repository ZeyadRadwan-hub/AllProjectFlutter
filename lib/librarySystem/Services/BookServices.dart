import 'package:beginner_v1dot1/librarySystem/Model/BookModels.dart';
import 'package:dio/dio.dart';

class Bookservices {
  static Dio dio = Dio();

  static Future<List<Bookmodels>> getBooks() async {
    Response response = await dio.get(
      'https://librarysystemflutterteam.runasp.net/api/Book/GetBooks',
    );
    List<Bookmodels> books = [];

    for (var book in response.data) {
      books.add(Bookmodels.fromJson(book));
    }
    return books;
  }

  static Future<List<Bookmodels>> searchBook({required String Bookname}) async {
    Response response = await dio.get(
      'https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName',
      queryParameters: {'Bookname': Bookname},
    );
    List<Bookmodels> res = [];

    for (var books in response.data) {
      res.add(Bookmodels.fromJson(books));
    }
    return res;
  }
}
