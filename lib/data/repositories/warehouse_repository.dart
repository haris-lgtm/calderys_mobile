import 'dart:convert';
import 'package:calderys_warehouse_mobile/data/models/warehouse/warehouse_response.dart';
import 'package:calderys_warehouse_mobile/data/services/endpoint_service.dart';

class WarehouseRepository {
  final EndpointApiService service;

  WarehouseRepository(this.service);

  Future<WarehouseResponse> fetchWarehouses() async {
    try {
      final response = await service.getWarehouse();

      final dynamic rawData = response.data;

      final Map<String, dynamic> jsonMap = rawData is String ? jsonDecode(rawData) : rawData;

      return WarehouseResponse.fromJson(jsonMap);
    } catch (e) {
      return Future.error(e);
    }
  }
}
