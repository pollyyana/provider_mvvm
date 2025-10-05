import 'package:dio/dio.dart';
import 'package:simple_example_provider/app/data/models/user_model.dart';

class UserRepository {
  final Dio _dio;
  final String baseUrl = 'http://192.168.15.6:8080';

  UserRepository({required Dio dio}) : _dio = dio;

  Future<List<UserModel>> getUser() async {
    // final response = await _dio.get(baseUrl);
    final response = await _dio.get('$baseUrl/users'); // adicionei /users

    final data = response.data as List;
    return data.map((e) => UserModel.fromJson(e)).toList();
  }

  Future<void> addUser(UserModel user) async =>
      await _dio.post(baseUrl, data: user.toJson());

  Future<void> updateUser(UserModel user) async =>
      await _dio.put('$baseUrl/${user.id}', data: user.toJson());

  Future<void> deleteUser(int id) async => await _dio.delete('$baseUrl/$id');
}
