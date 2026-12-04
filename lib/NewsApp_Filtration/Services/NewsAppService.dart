import 'package:beginner_v1dot1/NewsApp_Filtration/Model/NewsModel.dart';
import 'package:dio/dio.dart';

class Newsappservice {
  static Dio dio = Dio();

  static Future<Newsmodel> getData({required String category}) async {
    Response response = await dio.get(
      'https://newsapi.org/v2/top-headlines',
      queryParameters: {
        'country': 'us',
        'apiKey': 'e4af8ed42148403d9fd810d24a15b23c',
        'category': category,
      },
    );
    return Newsmodel.fromJson(response.data);
  }
}
