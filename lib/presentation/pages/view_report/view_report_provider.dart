import 'package:calderys_warehouse_mobile/core/network/dio_client.dart';
import 'package:calderys_warehouse_mobile/data/models/good_receipt/good_receipt_response.dart';
import 'package:calderys_warehouse_mobile/data/repositories/report_repository.dart';
import 'package:calderys_warehouse_mobile/data/services/endpoint_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Repository Provider
final reportRepositoryProvider = Provider<ReportRepository>((ref) {
  return ReportRepository(EndpointApiService(DioClient.instance));
});

/// Query State (pagination + search)
class GoodsReceiptState {
  final int page;
  final int perPage;
  final String search;

  const GoodsReceiptState({this.page = 1, this.perPage = 10, this.search = ''});

  GoodsReceiptState copyWith({int? page, int? perPage, String? search}) {
    return GoodsReceiptState(page: page ?? this.page, perPage: perPage ?? this.perPage, search: search ?? this.search);
  }
}

/// Async Notifier
final goodsReceiptProvider = AsyncNotifierProvider<GoodsReceiptNotifier, GoodsReceiptResponse>(GoodsReceiptNotifier.new);

class GoodsReceiptNotifier extends AsyncNotifier<GoodsReceiptResponse> {
  GoodsReceiptState params = const GoodsReceiptState();

  @override
  Future<GoodsReceiptResponse> build() async {
    return _fetch();
  }

  Future<GoodsReceiptResponse> _fetch() {
    return ref.read(reportRepositoryProvider).fetchGoodsReceipts(page: params.page, perPage: params.perPage, search: params.search);
  }

  void search(String value) {
    params = params.copyWith(page: 1, search: value);
    _reload();
  }

  void changePage(int page) {
    params = params.copyWith(page: page);
    _reload();
  }

  void changePerPage(int perPage) {
    params = params.copyWith(page: 1, perPage: perPage);
    _reload();
  }

  Future<void> _reload() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_fetch);
  }
}
