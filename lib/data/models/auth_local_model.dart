import 'package:isar/isar.dart';

part 'auth_local_model.g.dart';

@collection
class AuthLocalModel {
  Id id = 1; // single row only

  String? token;
  String? role;
  int? userId;
  int? warehouseId;
}
