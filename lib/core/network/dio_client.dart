import 'package:calderys_warehouse_mobile/core/constant/api_constant.dart';
import 'package:dio/dio.dart';
import 'dio_interceptor.dart';

class DioClient {
  static Dio? _dio;

  static Dio get instance {
    _dio ??=
        Dio(
            BaseOptions(
              baseUrl: ApiConstants.baseUrl,
              headers: {'Accept': 'application/json', 'Content-Type': 'application/json'},
              connectTimeout: ApiConstants.connectTimeout,
              receiveTimeout: ApiConstants.receiveTimeout,
            ),
          )
          ..interceptors.add(
            LogInterceptor(request: true, requestHeader: true, requestBody: true, responseHeader: true, responseBody: true, error: true),
          )
          ..interceptors.add(DioInterceptor());

    return _dio!;
  }
}
