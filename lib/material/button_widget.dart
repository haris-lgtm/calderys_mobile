import 'package:calderys_warehouse_mobile/material/app_color.dart';
import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String tittle;
  final Function() onTap;
  const PrimaryButton({super.key, required this.tittle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(48),
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: onTap,
      child: Text(tittle),
    );
  }
}

class SecondaryButton extends StatelessWidget {
  final String tittle;
  final Function() onTap;
  const SecondaryButton({super.key, required this.tittle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey.shade300,
        foregroundColor: AppColors.primaryColor,
        minimumSize: const Size.fromHeight(48),
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
      ),
      onPressed: onTap,
      child: Text(tittle),
    );
  }
}
