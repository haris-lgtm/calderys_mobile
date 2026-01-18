import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';

class AuthService {
  final Dio _dio = DioClient.instance;

  Future<Response> login({required String identifier, required String password}) {
    final isEmail = identifier.contains('@');

    return _dio.post('/login', data: {if (isEmail) 'login': identifier, if (!isEmail) 'login': identifier, 'password': password});
  }
}
