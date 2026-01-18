import 'package:flutter/material.dart';
import '../storage/auth_local.dart';
import '../../presentation/pages/auth/login_page.dart';

class AuthManager {
  static Future<void> logout(BuildContext context) async {
    await AuthLocal.clear();

    if (!context.mounted) return;

    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => LoginPage()), (route) => false);
  }
}
