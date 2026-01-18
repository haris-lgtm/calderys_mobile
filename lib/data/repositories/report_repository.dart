import 'dart:convert';
import 'package:calderys_warehouse_mobile/data/models/good_receipt/good_receipt_response.dart';
import 'package:calderys_warehouse_mobile/data/services/endpoint_service.dart';

class ReportRepository {
  final EndpointApiService service;

  ReportRepository(this.service);

  Future<GoodsReceiptResponse> fetchGoodsReceipts({required int page, required int perPage, String search = ''}) async {
    try {
      final response = await service.getGoodsReceipts(page: page, perPage: perPage, search: search);

      final dynamic rawData = response.data;

      final Map<String, dynamic> jsonMap = rawData is String ? jsonDecode(rawData) : rawData;

      return GoodsReceiptResponse.fromJson(jsonMap);
    } catch (e) {
      return Future.error(e);
    }
  }
}
