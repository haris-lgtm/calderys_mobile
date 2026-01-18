import 'package:calderys_warehouse_mobile/presentation/pages/dashboard/dashboard_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import '../../core/storage/auth_local.dart';
import 'auth/login_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    await Future.delayed(const Duration(seconds: 3));

    final token = await AuthLocal.getToken();

    if (!mounted) return;

    _goTo(LoginPage());
    token != null ? _goTo(DashboardPage()) : _goTo(LoginPage());
  }

  void _goTo(Widget page) {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(image: AssetImage('assets/images/ic_logo.png')),
            SizedBox(height: 40),
            SpinKitThreeBounce(color: Colors.deepOrange, size: 30.0),
          ],
        ),
      ),
    );
  }
}
