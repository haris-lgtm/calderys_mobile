import 'package:calderys_warehouse_mobile/core/storage/auth_local.dart';
import 'package:calderys_warehouse_mobile/data/models/user_model.dart';
import 'package:calderys_warehouse_mobile/data/services/auth_service.dart';

class AuthRepository {
  final AuthService _service;

  AuthRepository(this._service);

  Future<UserModel> login(String identifier, String password) async {
    final response = await _service.login(identifier: identifier, password: password);

    final token = response.data['token'];
    final user = UserModel.fromJson(response.data['user']);

    await AuthLocal.saveAuth(token: token, userId: user.id, role: user.role, warehouseId: user.warehouseId);

    return user;
  }
}
