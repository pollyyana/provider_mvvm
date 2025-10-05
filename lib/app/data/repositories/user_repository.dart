import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:simple_example_provider/app/core/app_exception.dart';
import 'package:simple_example_provider/app/core/error_message.dart';
import 'package:simple_example_provider/app/data/models/user_model.dart';

class UserRepository {
  final Dio _dio;
  final String baseUrl = 'http://192.168.15.6:8080';

  UserRepository({required Dio dio}) : _dio = dio;

  Future<List<UserModel>> getUser() async {
    // final response = await _dio.get(baseUrl);
    try {
      final response = await _dio.get('$baseUrl/users');

      final data = response.data as List;
      return data.map<UserModel>((users) => UserModel.fromMap(users)).toList();
    } on DioException catch (e, s) {
      log('Erro ao carregar usuarios $e', stackTrace: s);
      throw _mapSimple(e);
    } catch (e) {
      throw AppException(ErrorMessage.unknown);
    }
  }

  Future<void> addUser(UserModel user) async {
    final data = user.toMap();
    print('Enviando dados: $data');
    try {
      await _dio.post('$baseUrl/users', data: data);
    } on DioException catch (e) {
      print('Erro ao adicionar usuário: $e');
      throw _mapSimple(e);
    } catch (e) {
      throw AppException(ErrorMessage.unknown);
    }
  }

  Future<void> updateUser(UserModel user) async {
    try {
      await _dio.put('$baseUrl/users/${user.id}', data: user.toMap());
    } on DioException catch (e) {
      print('Erro ao atualizar usuário: $e');
      throw _mapSimple(e);
    } catch (e) {
      throw AppException(ErrorMessage.unknown);
    }
  }

  Future<void> deleteUser(int id) async {
    try {
      await _dio.delete('$baseUrl/users/$id');
    } on DioException catch (e) {
      print('Erro ao deletar usuário: $e');
      throw _mapSimple(e);
    } catch (e) {
      throw AppException(ErrorMessage.unknown);
    }
  }

  AppException _mapSimple(DioException e) {
    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return AppException(ErrorMessage.network);
    }
    return AppException(ErrorMessage.unknown);
  }
}
