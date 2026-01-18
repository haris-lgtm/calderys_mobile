import 'package:dio/dio.dart';

class EndpointApiService {
  final Dio dio;

  EndpointApiService(this.dio);

  Future<Response> getGoodsReceipts({required int page, required int perPage, String search = ''}) async {
    return dio.get('/goods-receipts', queryParameters: {'page': page, 'per_page': perPage, 'search': search});
  }

  Future<Response> getWarehouse() async {
    return dio.get('/warehouses');
  }
}
