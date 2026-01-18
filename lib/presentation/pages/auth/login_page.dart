import 'package:calderys_warehouse_mobile/material/app_color.dart';
import 'package:calderys_warehouse_mobile/material/app_textfield.dart';
import 'package:calderys_warehouse_mobile/presentation/pages/auth/auth_provider.dart';
import 'package:calderys_warehouse_mobile/presentation/pages/dashboard/dashboard_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginPage extends ConsumerWidget {
  LoginPage({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final height = MediaQuery.of(context).size.height;

    ref.listen(authProvider, (prev, next) {
      next.whenOrNull(
        data: (user) {
          if (user != null) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => DashboardPage()));
          }
        },
      );
    });

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.2),
              Center(child: Image.asset('assets/images/ic_logo.png')),
              SizedBox(height: height * 0.1),

              const Text('Email / Username'),
              const SizedBox(height: 8),
              AppTextField(controller: emailController, hintText: "Email / Username"),

              const SizedBox(height: 14),
              const Text('Password'),
              const SizedBox(height: 8),
              AppTextField(controller: passController, hintText: 'Password', obscureText: true),

              authState.whenOrNull(
                    error: (e, _) => Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: Text('Login gagal. Periksa email / password', style: const TextStyle(color: Colors.red)),
                    ),
                  ) ??
                  const SizedBox(),

              SizedBox(height: height * 0.05),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(48),
                  textStyle: const TextStyle(fontWeight: FontWeight.bold),
                ),
                onPressed: authState.isLoading
                    ? null
                    : () {
                        if (emailController.text.isEmpty || passController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Email / Username dan password wajib diisi')));
                          return;
                        }

                        ref.read(authProvider.notifier).login(emailController.text.trim(), passController.text);
                      },
                child: authState.isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text('MASUK'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
