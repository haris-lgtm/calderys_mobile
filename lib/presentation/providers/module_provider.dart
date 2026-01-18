import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedModuleProvider = StateProvider<String?>((ref) => null);
final modules = ["Goods Receipt", "Inbound", "Outbound", "Stock Taking"];
