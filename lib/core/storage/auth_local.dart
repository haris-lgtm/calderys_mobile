import 'package:calderys_warehouse_mobile/data/models/auth_local_model.dart';

import 'isar_service.dart';

class AuthLocal {
  static Future<void> saveAuth({required String token, required int userId, required String role, required int warehouseId}) async {
    final isar = await IsarService.instance;

    final auth = AuthLocalModel()
      ..id = 1
      ..token = token
      ..userId = userId
      ..role = role
      ..warehouseId = warehouseId;

    await isar.writeTxn(() async {
      await isar.authLocalModels.put(auth);
    });
  }

  static Future<String?> getToken() async {
    final isar = await IsarService.instance;
    return isar.authLocalModels.getSync(1)?.token;
  }

  static Future<void> clear() async {
    final isar = await IsarService.instance;
    await isar.writeTxn(() async {
      await isar.authLocalModels.delete(1);
    });
  }
}
