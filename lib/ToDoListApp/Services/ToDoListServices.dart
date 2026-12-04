import 'package:beginner_v1dot1/ToDoListApp/Model/ToDoListModel.dart';
import 'package:dio/dio.dart';

class Todolistservices {
  static Dio dio = Dio();
  static Future<Todolistmodel> getTasks() async {
    Response response = await dio.get(
      'https://mytodoapi.runasp.net/api/TodoItems',
    );
    return Todolistmodel.fromJson(response.data);
  }

  static Future<Todolistmodel> createTask({required String title}) async {
    Response response = await dio.post(
      'https://mytodoapi.runasp.net/api/TodoItems',
      data: {'title': title},
    );
    return Todolistmodel.fromJson(response.data);
  }

  static Future<Todolistmodel> updateTask({
    required int id,
    required String title,
  }) async {
    Response response = await dio.put(
      'https://mytodoapi.runasp.net/api/TodoItems/${id}',
      data: {'title': title},
    );
    return Todolistmodel.fromJson(response.data);
  }

  static Future<Todolistmodel> deleteTask({required int id}) async {
    Response response = await dio.delete(
      'https://mytodoapi.runasp.net/api/TodoItems/${id}',
    );
    return Todolistmodel.fromJson(response.data);
  }
}
