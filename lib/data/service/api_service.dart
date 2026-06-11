import 'package:dio/dio.dart';
import 'package:flutter_test_02/data/model/todo_list_model.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

class ApiService {
  final Dio _dio = Dio();

  ApiService() {
    _dio.interceptors.add(TalkerDioLogger());
  }

  Future<TodoListModel> getTodo() async {
    final Response response = await _dio.get(
      'https://dog.ceo/api/breeds/image/random',
    );

    return TodoListModel.fromJson(response.data);
  }
}
