import 'package:beginner_v1dot1/ToDoListApp/Model/ActionTaskModel.dart';
import 'package:beginner_v1dot1/ToDoListApp/Model/TaskModel.dart';
import 'package:dio/dio.dart';

class Todolistservices {
  static Dio dio = Dio(
    BaseOptions(baseUrl: 'https://mytodoapi.runasp.net/api/TodoItems/'),
  );

  static Future<TaskModel> getdata() async {
    try {
      Response respone = await dio.get('');
      return TaskModel.fromJson(respone.data);
    } on DioException catch (error) {
      throw Exception(error);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<ActionTaskModel> createData({
    required String title,
    String? description,
  }) async {
    try {
      Response response = await dio.post(
        '',
        data: {"title": title, "description": description},
      );
      return ActionTaskModel.fromJson(response.data);
    } on DioException catch (error) {
      throw Exception(error);
    } catch (error) {
      throw Exception(error);
    }
  }

  static Future<ActionTaskModel> updateData({
    required int id,
    required String title,
    String? description,
  }) async {
    try {
      Response response = await dio.put(
        '/$id',
        data: {"id": id, "title": title, "description": description},
      );
      return ActionTaskModel.fromJson(response.data);
    } on DioException catch (error) {
      throw Exception(error);
    } catch (error) {
      throw Exception(error);
    }
  }

  static Future<ActionTaskModel> deleteData({required int id}) async {
    try {
      Response response = await dio.delete('/$id', data: {"id": id});
      return ActionTaskModel.fromJson(response.data);
    } on DioException catch (error) {
      throw Exception(error);
    } catch (error) {
      throw Exception(error);
    }
  }
}
