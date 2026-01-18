import 'package:calderys_warehouse_mobile/data/models/user_model.dart';
import 'package:calderys_warehouse_mobile/data/repositories/auth_repository.dart';
import 'package:calderys_warehouse_mobile/data/services/auth_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Repository Provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(AuthService());
});

/// Auth State Provider
final authProvider = AsyncNotifierProvider<AuthNotifier, UserModel?>(AuthNotifier.new);

class AuthNotifier extends AsyncNotifier<UserModel?> {
  @override
  Future<UserModel?> build() async {
    // nanti bisa dipakai auto-login
    return null;
  }

  Future<void> login(String identifier, String password) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final user = await ref.read(authRepositoryProvider).login(identifier, password);

      return user;
    });
  }
}
